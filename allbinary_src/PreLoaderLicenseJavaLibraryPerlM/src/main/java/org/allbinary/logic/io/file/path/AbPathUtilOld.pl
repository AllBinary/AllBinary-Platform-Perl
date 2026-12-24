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
package org::allbinary::logic::io::file::path::AbPathUtilOld;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::logic::io::file::path::AbPathUtilOld'->new() };
our $MIN = 4;

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{abPathData} = ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPathData'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPathData'))->getInstance();
    $self->{filePathData} = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::FilePathData'} // java::lang::Object::jload('org::allbinary::logic::io::file::FilePathData'))->getInstance();
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::logic::io::file::path::AbPathUtilOld::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


# throws Exception
sub getExtension_j1_1 {
    my ($self, $abFilePath) = @_;
        return $self->getExtension_jsig_String(java::lang::Object::jstring($abFilePath));
}
BEGIN { *getExtension_jsig_AbFilePath = \&getExtension_j1_1; }


# throws Exception
sub getExtension_j1_2 {
    my ($self, $abPath) = @_;
        return $self->getExtension_jsig_String(java::lang::Object::jstring($abPath));
}
BEGIN { *getExtension_jsig_AbPath = \&getExtension_j1_2; }


# throws Exception
sub getExtension_j1_3 {
    my ($self, $filePath) = @_;
        if (length($filePath) < $org::allbinary::logic::io::file::path::AbPathUtilOld::MIN) {
            die java::lang::Throwable::jnew('java::lang::Exception', "Could not be a file path since its less that 4 characters");
        }
        my $beginIndex = length($filePath) - $org::allbinary::logic::io::file::path::AbPathUtilOld::MIN;
        my $extension = (($beginIndex + 1) >= 0 && ($beginIndex + 1) <= length($filePath) ? substr($filePath, ($beginIndex + 1)) : java::lang::Object::jsubstring($filePath, ($beginIndex + 1)));
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
            $self->{logUtil}->putF("FileExtension: " . ($extension // 'null'), $self, "getExtension()");
        }
        return $extension;
}
BEGIN { *getExtension_jsig_String = \&getExtension_j1_3; }

sub getExtension {
    my ($invocant, @arguments) = @_;
    return getExtension_j1($invocant, @arguments) if scalar(@arguments) == 1;
    die "No method getExtension takes " . scalar(@arguments) . " arguments";
}

sub getExtension_j1 {
    my ($invocant, @arguments) = @_;
    return getExtension_j1_1($invocant, @arguments) if 1 && (!defined($arguments[0]) || UNIVERSAL::isa($arguments[0], 'org::allbinary::logic::io::path::AbFilePath'));
    return getExtension_j1_2($invocant, @arguments) if 1 && (!defined($arguments[0]) || UNIVERSAL::isa($arguments[0], 'org::allbinary::logic::io::path::AbPath'));
    return getExtension_j1_3($invocant, @arguments);
}


# throws Exception
sub getWithoutExtension_j1_1 {
    my ($self, $abFilePath) = @_;
        return $self->getWithoutExtension_jsig_String(java::lang::Object::jstring($abFilePath));
}
BEGIN { *getWithoutExtension_jsig_AbFilePath = \&getWithoutExtension_j1_1; }


# throws Exception
sub getWithoutExtension_j1_2 {
    my ($self, $abPath) = @_;
        return $self->getWithoutExtension_jsig_String(java::lang::Object::jstring($abPath));
}
BEGIN { *getWithoutExtension_jsig_AbPath = \&getWithoutExtension_j1_2; }


# throws Exception
sub getWithoutExtension_j1_3 {
    my ($self, $filePath) = @_;
        if (length($filePath) < $org::allbinary::logic::io::file::path::AbPathUtilOld::MIN) {
            die java::lang::Throwable::jnew('java::lang::Exception', "Could not be a file path since its less that 4 characters");
        }
        my $endIndex = length($filePath) - $org::allbinary::logic::io::file::path::AbPathUtilOld::MIN;
        my $pathWithoutExtension = (($endIndex) <= length($filePath) && ($endIndex) >= 0 ? substr($filePath, 0, ($endIndex)) : java::lang::Object::jsubstring($filePath, 0, ($endIndex)));
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
            $self->{logUtil}->putF("FileWithoutExtension: " . ($pathWithoutExtension // 'null'), $self, "getWithoutExtension()");
        }
        return $pathWithoutExtension;
}
BEGIN { *getWithoutExtension_jsig_String = \&getWithoutExtension_j1_3; }

sub getWithoutExtension {
    my ($invocant, @arguments) = @_;
    return getWithoutExtension_j1($invocant, @arguments) if scalar(@arguments) == 1;
    die "No method getWithoutExtension takes " . scalar(@arguments) . " arguments";
}

sub getWithoutExtension_j1 {
    my ($invocant, @arguments) = @_;
    return getWithoutExtension_j1_1($invocant, @arguments) if 1 && (!defined($arguments[0]) || UNIVERSAL::isa($arguments[0], 'org::allbinary::logic::io::path::AbFilePath'));
    return getWithoutExtension_j1_2($invocant, @arguments) if 1 && (!defined($arguments[0]) || UNIVERSAL::isa($arguments[0], 'org::allbinary::logic::io::path::AbPath'));
    return getWithoutExtension_j1_3($invocant, @arguments);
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
        if ((0 < length($path) ? substr($path, 0, 1) : java::lang::Object::jsioobe(0, $path)) eq $self->{abPathData}->{SEPARATORCHAR}) {
            return 1;
        } else {
            return 0;
        }
}


sub isValidEnd {
    my ($self, $path) = @_;
        if (($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance()->isEmpty($path)) {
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
        if (($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance()->isEmpty($path)) {
            return $self->{abPathData}->{SEPARATOR};
        }
        if (index($path, "\\") >= 0) {
            $path = join($self->{abPathData}->{SEPARATORCHAR}, split(quotemeta("\\"), $path, -1));
        }
        return $path;
}


sub getNameFromPath {
    my ($self, $categoryPath) = @_;
        my $endIndex = rindex($categoryPath, $self->{abPathData}->{SEPARATOR});
        if ($endIndex < 0) {
            $endIndex = rindex($categoryPath, $self->{filePathData}->{SEPARATORCHAR});
        }
        if ($endIndex < 0) {
            return $categoryPath;
        }
        if (length($categoryPath) == (((($endIndex + 1) & 4294967295) ^ 2147483648) - 2147483648)) {
            my $categoryName = (($endIndex) <= length($categoryPath) && ($endIndex) >= 0 ? substr($categoryPath, 0, ($endIndex)) : java::lang::Object::jsubstring($categoryPath, 0, ($endIndex)));
            return $self->getNameFromPath($categoryName);
        } else {
            my $categoryName = (($endIndex + 1) >= 0 && ($endIndex + 1) <= length($categoryPath) ? substr($categoryPath, ($endIndex + 1)) : java::lang::Object::jsubstring($categoryPath, ($endIndex + 1)));
            return $categoryName;
        }
}


# throws Exception
sub removeNameFromPath {
    my ($self, $categoryPath) = @_;
        my $endIndex = rindex($categoryPath, $self->{abPathData}->{SEPARATOR});
        if ($endIndex < 0) {
            $endIndex = rindex($categoryPath, $self->{filePathData}->{SEPARATORCHAR});
        }
        if ($endIndex < 0) {
            return ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPath'))->createAbPath();
        }
        if (length($categoryPath) == (((($endIndex + 1) & 4294967295) ^ 2147483648) - 2147483648)) {
            return $self->removeNameFromPath((($endIndex - 1) <= length($categoryPath) && ($endIndex - 1) >= 0 ? substr($categoryPath, 0, ($endIndex - 1)) : java::lang::Object::jsubstring($categoryPath, 0, ($endIndex - 1))));
        } else {
            my $categoryName = (($endIndex) <= length($categoryPath) && ($endIndex) >= 0 ? substr($categoryPath, 0, ($endIndex)) : java::lang::Object::jsubstring($categoryPath, 0, ($endIndex)));
            return ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPath'))->new($categoryName, ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING});
        }
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::io::file::FilePathData ();
# lazy: use org::allbinary::logic::io::path::AbFilePath ();
# lazy: use org::allbinary::logic::io::path::AbPath ();
# lazy: use org::allbinary::logic::io::path::AbPathData ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::string::StringValidationUtil ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();

1;

