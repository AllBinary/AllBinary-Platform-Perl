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
package org::allbinary::logic::io::path::AbPathData;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::logic::io::path::AbPathData'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{EXTENSION_SEP} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{PERIOD};
    $self->{SEPARATORCHAR} = "/";
    $self->{SEPARATOR} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{FORWARD_SLASH};
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::logic::io::path::AbPathData::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getExtensionIndex {
    my ($self, $filePath) = @_;
        my $indexOfFileExtensionDelmiter = rindex($filePath, $self->{EXTENSION_SEP});
        my $indexOfLatDelimiter = rindex($filePath, $self->{SEPARATORCHAR});
        if ($indexOfFileExtensionDelmiter < 0) {
            return -1;
        }
        if ($indexOfFileExtensionDelmiter < $indexOfLatDelimiter) {
            return -1;
        }
        return $indexOfFileExtensionDelmiter;
}


sub getExtensionWithDot {
    my ($self, $filePath) = @_;
        my $indexOfFileExtensionDelmiter = $self->getExtensionIndex($filePath);
        my $extension = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
        if ($indexOfFileExtensionDelmiter >= 0) {
            $extension = (($indexOfFileExtensionDelmiter) >= 0 && ($indexOfFileExtensionDelmiter) <= length($filePath) ? substr($filePath, ($indexOfFileExtensionDelmiter)) : java::lang::Object::jsubstring($filePath, ($indexOfFileExtensionDelmiter)));
        }
        return $extension;
}


sub getExtension {
    my ($self, $filePath) = @_;
        my $indexOfFileExtensionDelmiter = $self->getExtensionIndex($filePath);
        my $extension = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
        if ($indexOfFileExtensionDelmiter >= 0) {
            $extension = (($indexOfFileExtensionDelmiter + 1) >= 0 && ($indexOfFileExtensionDelmiter + 1) <= length($filePath) ? substr($filePath, ($indexOfFileExtensionDelmiter + 1)) : java::lang::Object::jsubstring($filePath, ($indexOfFileExtensionDelmiter + 1)));
        }
        return $extension;
}


sub getNameFromPath {
    my ($self, $path) = @_;
        my $endIndex = rindex($path, $self->{SEPARATORCHAR});
        if ($endIndex < 0) {
            $endIndex = rindex($path, ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::FilePathData'} // java::lang::Object::jload('org::allbinary::logic::io::file::FilePathData'))->getInstance()->{SEPARATORCHAR});
        }
        if ($endIndex < 0) {
            return $path;
        }
        if (length($path) == (((($endIndex + 1) & 4294967295) ^ 2147483648) - 2147483648)) {
            my $categoryName = (($endIndex) <= length($path) && ($endIndex) >= 0 ? substr($path, 0, ($endIndex)) : java::lang::Object::jsubstring($path, 0, ($endIndex)));
            return $self->getNameFromPath($categoryName);
        } else {
            my $categoryName = (($endIndex + 1) >= 0 && ($endIndex + 1) <= length($path) ? substr($path, ($endIndex + 1)) : java::lang::Object::jsubstring($path, ($endIndex + 1)));
            return $categoryName;
        }
}


sub removeNameFromPath {
    my ($self, $path) = @_;
        my $endIndex = rindex($path, $self->{SEPARATORCHAR});
        if ($endIndex < 0) {
            $endIndex = rindex($path, ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::FilePathData'} // java::lang::Object::jload('org::allbinary::logic::io::file::FilePathData'))->getInstance()->{SEPARATORCHAR});
        }
        if ($endIndex < 0) {
            return ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
        }
        if (length($path) == (((($endIndex + 1) & 4294967295) ^ 2147483648) - 2147483648)) {
            return $self->removeNameFromPath((($endIndex - 1) <= length($path) && ($endIndex - 1) >= 0 ? substr($path, 0, ($endIndex - 1)) : java::lang::Object::jsubstring($path, 0, ($endIndex - 1))));
        } else {
            my $pathWithoutName = (($endIndex) <= length($path) && ($endIndex) >= 0 ? substr($path, 0, ($endIndex)) : java::lang::Object::jsubstring($path, 0, ($endIndex)));
            return $pathWithoutName;
        }
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# use jsinterop::annotations::JsType ();
# lazy: use org::allbinary::logic::io::file::FilePathData ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::string::CommonSeps ();

1;

