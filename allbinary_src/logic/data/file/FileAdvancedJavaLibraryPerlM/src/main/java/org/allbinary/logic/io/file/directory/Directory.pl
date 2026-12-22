#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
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

package org::allbinary::logic::io::file::directory::Directory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::logic::io::file::directory::Directory'->new() };


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::logic::io::file::directory::Directory::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless({}, $class);
    return $self;
}


sub create_j1_1 {
    my ($self, $directoryAbPath) = @_;
        return $self->create($directoryAbPath->toFileSystemString());
}


# throws Exception
sub remove_j1_1 {
    my ($self, $existingDirectoryAbPath) = @_;
        $self->remove($existingDirectoryAbPath->toFileSystemString());
}


sub create_j1_2 {
    my ($self, $directory) = @_;
        try {
            my $directoryFile = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::FileFactory'} // java::lang::Object::jload('org::allbinary::logic::io::file::FileFactory'))->getInstance()->getInstance($directory);
            if (!($directoryFile->isDirectory())) {
                ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put("Creating Directories: " . ($directory // 'null'), $self, "create");
                if (!($directoryFile->mkdirs())) {
                    return 0;
                }
            }
            return 1;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->putOE("Error Creating Directories: " . ($directory // 'null'), $self, "create", $e);
            return 0;
            } else { die $jexception; }}
}

sub create {
    my ($invocant, @arguments) = @_;
    return create_j1($invocant, @arguments) if scalar(@arguments) == 1;
    die "No method create takes " . scalar(@arguments) . " arguments";
}

sub create_j1 {
    my ($invocant, @arguments) = @_;
    return create_j1_1($invocant, @arguments) if 1 && (!defined($arguments[0]) || UNIVERSAL::isa($arguments[0], 'org::allbinary::logic::io::path::AbPath'));
    return create_j1_2($invocant, @arguments);
}


# throws Exception
sub remove_j1_2 {
    my ($self, $existingDirectory) = @_;
        my $existingDirectoryFile = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::FileFactory'} // java::lang::Object::jload('org::allbinary::logic::io::file::FileFactory'))->getInstance()->getInstance($existingDirectory);
        if ($existingDirectoryFile->isDirectory()) {
            if (scalar(@{$existingDirectoryFile->list()}) > 0) {
                die java::lang::Throwable::jnew('java::lang::Exception', "Did not remove category: " . ($existingDirectory // 'null') . " because files exist");
            } elsif ($existingDirectoryFile->delete()) {
                ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put("Successfully Removed: " . ($existingDirectory // 'null'), "Directory", "remove");
            }
        } else {
            die java::lang::Throwable::jnew('java::lang::Exception', "Category Directory Is Missing:" . ($existingDirectory // 'null'));
        }
}

sub remove {
    my ($invocant, @arguments) = @_;
    return remove_j1($invocant, @arguments) if scalar(@arguments) == 1;
    die "No method remove takes " . scalar(@arguments) . " arguments";
}

sub remove_j1 {
    my ($invocant, @arguments) = @_;
    return remove_j1_1($invocant, @arguments) if 1 && (!defined($arguments[0]) || UNIVERSAL::isa($arguments[0], 'org::allbinary::logic::io::path::AbPath'));
    return remove_j1_2($invocant, @arguments);
}


sub search_j2_1 {
    my ($self, $fileFilter, $file) = @_;
        return $self->search($fileFilter, $file, 0);
}


sub search_j3_1 {
    my ($self, $fileFilter, $file, $isRecursiveSearch) = @_;
        my $fileList = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        my $recursiveFileList = undef;
        if ($file->isDirectory()) {
            my $fileArray = $file->listFilesFileFilter($fileFilter);
            if (!defined($fileArray)) {
                return $fileList;
            }
            my $files = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::FileWrapperUtil'} // java::lang::Object::jload('org::allbinary::logic::io::file::FileWrapperUtil'))->wrapFiles($fileArray);
            if (!defined($files)) {
                return $fileList;
            }
            my $size = scalar(@{$files});
            for (my $index = 0; $index < $size; $index++) {
                $fileList->add($files->[$index]);
                if ($isRecursiveSearch) {
                    $recursiveFileList = $self->search($fileFilter, $files->[$index], $isRecursiveSearch);
                    $fileList->addAllList($recursiveFileList);
                }
            }
        }
        return $fileList;
}


sub search_j1 {
    my ($self, $file) = @_;
        return $self->search($file, 0);
}


sub search_j2_2 {
    my ($self, $file, $isRecursiveSearch) = @_;
        my $fileList = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        my $recursiveFileList = undef;
        if ($file->isDirectory()) {
            my $fileArray = $file->listFiles();
            if (!defined($fileArray)) {
                return $fileList;
            }
            my $files = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::FileWrapperUtil'} // java::lang::Object::jload('org::allbinary::logic::io::file::FileWrapperUtil'))->wrapFiles($fileArray);
            if (!defined($files)) {
                return $fileList;
            }
            for (my $index = 0; $index < scalar(@{$files}); $index++) {
                $fileList->add($files->[$index]);
                if ($isRecursiveSearch) {
                    $recursiveFileList = $self->search($files->[$index], $isRecursiveSearch);
                    $fileList->addAllList($recursiveFileList);
                }
            }
        }
        return $fileList;
}


sub search_j2_3 {
    my ($self, $searchValue, $file) = @_;
        return $self->search($searchValue, $file, 0);
}


sub search_j3_2 {
    my ($self, $searchValue, $file, $isRecursiveSearch) = @_;
        my $fileList = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        my $recursiveFileList = undef;
        if ($file->isDirectory()) {
            my $fileArray = $file->listFiles();
            if (!defined($fileArray)) {
                return $fileList;
            }
            my $files = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::FileWrapperUtil'} // java::lang::Object::jload('org::allbinary::logic::io::file::FileWrapperUtil'))->wrapFiles($fileArray);
            if (!defined($files)) {
                return $fileList;
            }
            for (my $index = 0; $index < scalar(@{$files}); $index++) {
                if ($files->[$index]->getPath()->indexOf($searchValue) >= 0) {
                    $fileList->add($files->[$index]);
                }
                if ($isRecursiveSearch) {
                    $recursiveFileList = $self->search($searchValue, $files->[$index], $isRecursiveSearch);
                    $fileList->addAllList($recursiveFileList);
                }
            }
        }
        return $fileList;
}


sub search_j2_4 {
    my ($self, $level, $file) = @_;
        return $self->search($level, $file, 0);
}


sub search_j3_3 {
    my ($self, $level, $file, $isRecursiveSearch) = @_;
        my $fileList = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        my $recursiveFileList = undef;
        if ($file->isDirectory()) {
            my $fileArray = $file->listFiles();
            if (!defined($fileArray)) {
                return $fileList;
            }
            my $files = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::FileWrapperUtil'} // java::lang::Object::jload('org::allbinary::logic::io::file::FileWrapperUtil'))->wrapFiles($fileArray);
            if (!defined($files)) {
                return $fileList;
            }
            for (my $index = 0; $index < scalar(@{$files}); $index++) {
                $fileList->add($files->[$index]);
                if ($level <= 0) {
                    return $fileList;
                }
                $recursiveFileList = $self->search((((($level - 1) & 4294967295) ^ 2147483648) - 2147483648), $files->[$index], $isRecursiveSearch);
                $fileList->addAllList($recursiveFileList);
            }
        }
        return $fileList;
}

sub search {
    my ($invocant, @arguments) = @_;
    return search_j2($invocant, @arguments) if scalar(@arguments) == 2;
    return search_j3($invocant, @arguments) if scalar(@arguments) == 3;
    return search_j1($invocant, @arguments) if scalar(@arguments) == 1;
    die "No method search takes " . scalar(@arguments) . " arguments";
}

sub search_j2 {
    my ($invocant, @arguments) = @_;
    return search_j2_1($invocant, @arguments) if 1 && (!defined($arguments[0]) || (ref($arguments[0]) && ref($arguments[0]) ne 'ARRAY')) && (!defined($arguments[1]) || UNIVERSAL::isa($arguments[1], 'org::allbinary::logic::io::file::AbFile'));
    return search_j2_2($invocant, @arguments) if 1 && (!defined($arguments[0]) || UNIVERSAL::isa($arguments[0], 'org::allbinary::logic::io::file::AbFile')) && !ref($arguments[1]);
    return search_j2_3($invocant, @arguments) if 1 && !ref($arguments[0]) && (!defined($arguments[1]) || UNIVERSAL::isa($arguments[1], 'org::allbinary::logic::io::file::AbFile'));
    return search_j2_4($invocant, @arguments);
}

sub search_j3 {
    my ($invocant, @arguments) = @_;
    return search_j3_1($invocant, @arguments) if 1 && (!defined($arguments[0]) || (ref($arguments[0]) && ref($arguments[0]) ne 'ARRAY')) && (!defined($arguments[1]) || UNIVERSAL::isa($arguments[1], 'org::allbinary::logic::io::file::AbFile')) && !ref($arguments[2]);
    return search_j3_2($invocant, @arguments) if 1 && !ref($arguments[0]) && (!defined($arguments[1]) || UNIVERSAL::isa($arguments[1], 'org::allbinary::logic::io::file::AbFile')) && !ref($arguments[2]);
    return search_j3_3($invocant, @arguments);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# use java::io::FileFilter ();
# lazy: use org::allbinary::logic::communication::log::PreLogUtil ();
# lazy: use org::allbinary::logic::io::file::AbFile ();
# lazy: use org::allbinary::logic::io::file::FileFactory ();
# lazy: use org::allbinary::logic::io::file::FileWrapperUtil ();
# lazy: use org::allbinary::logic::io::path::AbPath ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();

1;

