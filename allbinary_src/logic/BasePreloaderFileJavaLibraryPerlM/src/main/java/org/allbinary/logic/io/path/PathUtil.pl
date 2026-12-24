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

#Used to correct user input for paths
package org::allbinary::logic::io::path::PathUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::logic::io::path::PathUtil'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{abPathData} = ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPathData'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPathData'))->getInstance();
    $self->{filePathData} = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::FilePathData'} // java::lang::Object::jload('org::allbinary::logic::io::file::FilePathData'))->getInstance();
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::logic::io::path::PathUtil::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getExtensionWithAbFilePath {
    my ($self, $abFilePath) = @_;
        return $self->{abPathData}->getExtension(java::lang::Object::jstring($abFilePath));
}


sub getExtensionWithAbPath {
    my ($self, $abPath) = @_;
        return $self->{abPathData}->getExtension(java::lang::Object::jstring($abPath));
}


# throws Exception
sub getWithoutExtensionWithAbFilePath {
    my ($self, $abFilePath) = @_;
        return $self->getWithoutExtension(java::lang::Object::jstring($abFilePath));
}


# throws Exception
sub getWithoutExtensionWithAbPath {
    my ($self, $abPath) = @_;
        return $self->getWithoutExtension(java::lang::Object::jstring($abPath));
}


# throws Exception
sub getWithoutExtension {
    my ($self, $filePath) = @_;
        my $indexOfFileExtensionDelmiter = $self->{abPathData}->getExtensionIndex($filePath);
        my $pathWithoutExtension = $filePath;
        if ($indexOfFileExtensionDelmiter >= 0) {
            $pathWithoutExtension = (($indexOfFileExtensionDelmiter) <= length($filePath) && ($indexOfFileExtensionDelmiter) >= 0 ? substr($filePath, 0, ($indexOfFileExtensionDelmiter)) : java::lang::Object::jsubstring($filePath, 0, ($indexOfFileExtensionDelmiter)));
        }
        return $pathWithoutExtension;
}


sub isValid {
    my ($self, $path) = @_;
        if ($self->isValidStart($path)) {
            if ($self->isValidEnd($path)) {
                return 1;
            }
        }
        return 0;
}


sub isValidStart {
    my ($self, $path) = @_;
        if ((0 < length($path) ? substr($path, 0, 1) : java::lang::Object::jsioobe(0, $path)) eq $self->{abPathData}->{SEPARATORCHAR} || (0 < length($path) ? substr($path, 0, 1) : java::lang::Object::jsioobe(0, $path)) eq ".") {
            return 1;
        } else {
            return 0;
        }
}


sub isValidEnd {
    my ($self, $path) = @_;
        my $stringValidationUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance();
        if ($stringValidationUtil->isEmpty($path)) {
            return 0;
        }
        if (((length($path) - 1) >= 0 && (length($path) - 1) < length($path) ? substr($path, length($path) - 1, 1) : java::lang::Object::jsioobe(length($path) - 1, $path)) eq $self->{abPathData}->{SEPARATORCHAR}) {
            return 1;
        } else {
            return 0;
        }
}


sub adjustStart {
    my ($self, $path) = @_;
        if (!($self->isValidStart($path))) {
            $path = ($self->{abPathData}->{SEPARATOR} // 'null') . ($path // 'null');
        }
        return $path;
}


sub adjustEnd {
    my ($self, $path) = @_;
        if (!($self->isValidEnd($path))) {
            $path = ($path // 'null') . ($self->{abPathData}->{SEPARATOR} // 'null');
        }
        return $path;
}


sub adjust {
    my ($self, $path) = @_;
        my $stringValidationUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance();
        if ($stringValidationUtil->isEmpty($path)) {
            return $self->{abPathData}->{SEPARATOR};
        }
        if (index($path, "\\") >= 0) {
            $path = join($self->{abPathData}->{SEPARATORCHAR}, split(quotemeta("\\"), $path, -1));
        }
        return $path;
}


# throws Exception
sub removeNameFromPath {
    my ($self, $path) = @_;
        my $endIndex = rindex($path, $self->{abPathData}->{SEPARATOR});
        if ($endIndex < 0) {
            $endIndex = rindex($path, $self->{filePathData}->{SEPARATORCHAR});
        }
        if ($endIndex < 0) {
            return ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPath'))->createAbPath();
        }
        if (length($path) == (((($endIndex + 1) & 4294967295) ^ 2147483648) - 2147483648)) {
            return $self->removeNameFromPath((($endIndex - 1) <= length($path) && ($endIndex - 1) >= 0 ? substr($path, 0, ($endIndex - 1)) : java::lang::Object::jsubstring($path, 0, ($endIndex - 1))));
        } else {
            my $pathWithoutName = (($endIndex) <= length($path) && ($endIndex) >= 0 ? substr($path, 0, ($endIndex)) : java::lang::Object::jsubstring($path, 0, ($endIndex)));
            return ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPath'))->new($pathWithoutName, ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING});
        }
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::logic::io::file::FilePathData ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::string::StringValidationUtil ();
# lazy: use org::allbinary::logic::io::path::AbPathData ();
# lazy: use org::allbinary::logic::io::path::AbPath ();

1;

