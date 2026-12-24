# 
# AllBinary Open License Version 1 
# Copyright (c) 2026 AllBinary 
#  
# By agreeing to this license you and any business entity you represent are 
# legally bound to the AllBinary Open License Version 1 legal agreement. 
#  
# You may obtain the AllBinary Open License Version 1 legal agreement from 
# AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
#  
# Created By: Travis Berthelot 
#   
# Generated Code Do Not Modify

#Do not use this instead just skip target, build, Application paths.
package org::allbinary::java::runtime::process::git::GitProcessHelper;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::java::runtime::process::git::GitProcessHelper'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{trackedStrings} = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::directory::TrackedStrings'} // java::lang::Object::jload('org::allbinary::logic::io::file::directory::TrackedStrings'))->getInstance();
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::java::runtime::process::git::GitProcessHelper::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        my $logUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
        my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
        my $THIS_IS_SLOW = "This is slow consider path exclusion instead";
        $logUtil->putF($THIS_IS_SLOW, $self, $commonStrings->{CONSTRUCTOR});
    return $self;
}


# throws IOException, InterruptedException
sub trackedFiles_j2 {
    my ($self, $rootAsString, $pathspec) = @_;
        return $self->trackedFiles($rootAsString, $pathspec, ".java");
}


# throws IOException, InterruptedException
sub trackedFiles_j3 {
    my ($self, $rootAsString, $pathspec, $suffix) = @_;
        my $process = 'org::allbinary::java::runtime::process::git::ProcessBuilder'->new($self->{trackedStrings}->{GIT_COMMAND}, $self->{trackedStrings}->{CHANGE_DIRECTORY_OPTION}, $rootAsString, $self->{trackedStrings}->{LIST_FILES_COMMAND}, $self->{trackedStrings}->{SEP_BY_NULL_CHAR_INSTEAD_OF_NEW_LINE}, $self->{trackedStrings}->{PATHSPEC_SEPARATOR}, $pathspec)->redirectError(java::lang::Object::jstatic('org::allbinary::java::runtime::process::git::GitProcessHelper', 'ProcessBuilder')->{Redirect}->{INHERIT})->start();
        my $output = $process->getInputStream()->readAllBytes();
        my $exitCode = $process->waitFor();
        if ($exitCode != 0) {
            die java::lang::Throwable::jnew('java::lang::IllegalStateException', java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append("git ls-files failed for ")->append($rootAsString)->append(" with exit code ")->appendint($exitCode)));
        }
        my $files = 'java::util::ArrayList'->new();
        my $start = 0;
        my $relativePath = undef;
        for (my $index = 0; $index < scalar(@{$output}); $index++) {
            if ($output->[$index] == 0) {
                $relativePath = 'String'->new($output, $start, (((($index - $start) & 4294967295) ^ 2147483648) - 2147483648), ($java::nio::charset::StandardCharsets::UTF_8 // java::lang::Object::jstatic('java::nio::charset::StandardCharsets', 'UTF_8')));
                if ((substr($relativePath, -length($suffix)) eq $suffix)) {
                    $files->add($relativePath);
                }
                $start = (((($index + 1) & 4294967295) ^ 2147483648) - 2147483648);
            }
        }
        return $files;
}

sub trackedFiles {
    my ($invocant, @arguments) = @_;
    return trackedFiles_j2($invocant, @arguments) if scalar(@arguments) == 2;
    return trackedFiles_j3($invocant, @arguments) if scalar(@arguments) == 3;
    die "No method trackedFiles takes " . scalar(@arguments) . " arguments";
}


sub isTracked {
    my ($self, $file) = @_;
        try {
            my $nativeFile = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::AbFileNativeUtil'} // java::lang::Object::jload('org::allbinary::logic::io::file::AbFileNativeUtil'))->get($file);
            my $parentFile = $nativeFile->getParentFile();
            my $process = 'org::allbinary::java::runtime::process::git::ProcessBuilder'->new($self->{trackedStrings}->{GIT_COMMAND}, $self->{trackedStrings}->{CHANGE_DIRECTORY_OPTION}, $parentFile->getPath(), $self->{trackedStrings}->{LIST_FILES_COMMAND}, $self->{trackedStrings}->{ERROR_UNMATCH_OPTION}, $self->{trackedStrings}->{PATHSPEC_SEPARATOR}, $nativeFile->getName())->redirectErrorStream(1)->start();
            $process->getInputStream()->readAllBytes();
            return $process->waitFor() == 0;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            return 0;
            } else { die $jexception; }}
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use java::io::File ();
# use java::io::IOException ();
# use java::nio::charset::StandardCharsets ();
use java::util::ArrayList ();
# use java::util::List ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::io::file::AbFile ();
# lazy: use org::allbinary::logic::io::file::AbFileNativeUtil ();
# lazy: use org::allbinary::logic::io::file::directory::TrackedStrings ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::string::CommonStrings ();

1;

