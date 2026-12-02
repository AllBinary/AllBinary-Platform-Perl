#!/usr/bin/env bash

# Builds a Perl module tree from the generated Perl sources and checks each module compiles with perl -c.
# The generated code loads classes with use org::allbinary::string::CommonSeps which Perl finds as org/allbinary/string/CommonSeps.pm on @INC.
# The converter writes .pl files so they are copied as .pm files. Dependency jars already contain .pm files.

set -uo pipefail

export PATH="/usr/local/bin:/usr/bin:/bin:$PATH"

source_dir="$(cygpath -u "$1")"
lib_dir="$(cygpath -u "$2")"
dependency_lib_dir="$(cygpath -u "$3")"
# Perl can be a Windows install such as Strawberry Perl so it is given G:/ style paths
perl="$(cygpath -u "$4")"
fail_on_error="$5"
shift 5

rm -rf "$lib_dir" "$dependency_lib_dir"
mkdir -p "$lib_dir" "$dependency_lib_dir"

copy_modules() {
    local input_dir="$1"
    local output_dir="$2"
    # Stream the tree once. Forking mkdir and cp for each module takes minutes on Windows.
    (cd "$input_dir" && find . -type f \( -name '*.pl' -o -name '*.pm' \) -print0 |
        tar --null -T - --transform='s/\.pl$/.pm/' -cf -) | tar -xf - -C "$output_dir"
}

# Dependencies such as the jsinterop annotations are only used for checking the library modules. They are the source directories or the META-INF/perl/lib directories unpacked from dependency jars.
# One cygpath for all the directories (a fork per directory is slow on Windows); the order is kept.
dependency_dirs=()
[ "$#" -gt 0 ] && mapfile -t dependency_dirs < <(cygpath -u "$@")
for dependency_dir in "${dependency_dirs[@]}"; do
    if [ -d "$dependency_dir" ]; then
        copy_modules "$dependency_dir" "$dependency_lib_dir"
    else
        echo "Warning: Perl dependency source directory does not exist: $dependency_dir" >&2
    fi
done

copy_modules "$source_dir" "$lib_dir"

# Windows Perl can reject a valid module when its full path reaches MAX_PATH.
# Mirror only those files, preserving both the package hierarchy and @INC order.
include_dirs=()
check_dir=
cleanup_check_dir() {
    if [[ -n "$check_dir" && "$check_dir" == "$check_parent"/perl-check.* ]]; then
        rm -rf -- "$check_dir"
    fi
}

add_include_dir() {
    local root="$1" label="$2" win_root relative short_root=
    win_root="$(cygpath -am "$root")" || return 1
    if [[ "$perl_os" == MSWin32 ]]; then
        while IFS= read -r -d '' relative; do
            relative="${relative#./}"
            (( ${#win_root} + 1 + ${#relative} < 260 )) && continue
            if [[ -z "$check_dir" ]]; then
                check_dir="$(mktemp -d "$check_parent/perl-check.XXXXXXXX")" || return 1
                trap cleanup_check_dir EXIT
            fi
            short_root="$check_dir/$label"
            mkdir -p "$(dirname "$short_root/$relative")" || return 1
            cp -- "$root/$relative" "$short_root/$relative" || return 1
        done < <(cd "$root" && find . -type f -name '*.pm' -print0)
    fi
    if [[ -n "$short_root" ]]; then
        include_dirs+=(-I "$(cygpath -am "$short_root")")
    fi
    include_dirs+=(-I "$win_root")
}

perl_os="$("$perl" -e 'print $^O')" || exit 1
check_parent="${TMPDIR:-/tmp}"
if [[ -d /cygdrive/g/c/Users/User/AppData/Local/Temp ]]; then
    check_parent=/cygdrive/g/c/Users/User/AppData/Local/Temp
fi
check_parent="$(realpath -e "$check_parent")" || exit 1
add_include_dir "$lib_dir" modules || exit 1
add_include_dir "$dependency_lib_dir" dependencies || exit 1

perl_options=()
if [[ -f "$dependency_lib_dir/java/lang/LongModulePath.pm" || -f "$lib_dir/java/lang/LongModulePath.pm" ]]; then
    perl_options+=(-Mjava::lang::LongModulePath)
fi
compiled=0
failures=()

# Each module is loaded with require by its @INC path like use does. perl -c on the file would compile it a 2nd time when a module it uses uses it back and warn that every sub is redefined.
# Like use, require also runs the module's top level code such as our $instance = ...->new().
# The modules are independent checks (each is its own perl process), so up to PERL_COMPILE_JOBS of them (default the
# processor count up to 8; 1 = one at a time as before) run at once. Each module's output is kept and printed afterwards
# in the module order, and the result is counted the same way.
check_jobs="${PERL_COMPILE_JOBS:-$(nproc 2> /dev/null || echo 1)}"
[ "$check_jobs" -gt 8 ] 2> /dev/null && check_jobs=8
[ "$check_jobs" -ge 1 ] 2> /dev/null || check_jobs=1
lib_dir_windows="$(cygpath -m "$lib_dir")"
modules=()
while IFS= read -r -d '' module; do
    modules+=("$module")
done < <(find "$lib_dir" -type f -name '*.pm' -print0 | sort -z)

check_module() {
    local module="$1"
    "$perl" "${include_dirs[@]}" "${perl_options[@]}" -e 'require $ARGV[0]; print STDERR "$ARGV[1] syntax OK\n";' "${module#"$lib_dir"/}" "$lib_dir_windows/${module#"$lib_dir"/}"
}

if [ "$check_jobs" -eq 1 ]; then
    for module in "${modules[@]}"; do
        if check_module "$module"; then
            compiled=$((compiled + 1))
        else
            failures+=("$module")
        fi
    done
else
    result_dir="$(dirname "$dependency_lib_dir")/perl-check-results"
    rm -rf "$result_dir"
    mkdir -p "$result_dir"
    running=0
    for index in "${!modules[@]}"; do
        (check_module "${modules[$index]}" > "$result_dir/$index.out" 2> "$result_dir/$index.err"; echo $? > "$result_dir/$index.status") &
        running=$((running + 1))
        if [ "$running" -ge "$check_jobs" ]; then
            wait -n 2> /dev/null || wait
            running=$((running - 1))
        fi
    done
    wait
    for index in "${!modules[@]}"; do
        cat "$result_dir/$index.out" 2> /dev/null
        cat "$result_dir/$index.err" >&2 2> /dev/null
        if [ "$(cat "$result_dir/$index.status" 2> /dev/null || echo 1)" = "0" ]; then
            compiled=$((compiled + 1))
        else
            failures+=("${modules[$index]}")
        fi
    done
fi


echo "Perl modules compiled: $compiled"
if [ "${#failures[@]}" -gt 0 ]; then
    echo "Perl build failures: ${#failures[@]}" >&2
    printf '  %s\n' "${failures[@]}" >&2
    if [ "$fail_on_error" = "true" ]; then
        exit 1
    fi
fi
exit 0
