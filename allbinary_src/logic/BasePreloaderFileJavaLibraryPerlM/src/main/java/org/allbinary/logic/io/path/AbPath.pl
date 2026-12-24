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

package org::allbinary::logic::io::path::AbPath;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

our $NETWORK_SEP = ":/";

sub _init_fields {
    my ($self) = @_;
    $self->{commonSeps} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance();
    $self->{abPathData} = ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPathData'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPathData'))->getInstance();
    $self->{abPathUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::PathUtil'} // java::lang::Object::jload('org::allbinary::logic::io::path::PathUtil'))->getInstance();
    $self->{EMPTY_STRING} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
    $self->{schema} = $self->{EMPTY_STRING};
    $self->{path} = $self->{EMPTY_STRING};
    $self->{nameP} = $self->{EMPTY_STRING};
    $self->{hasSchemaP} = 0;
    $self->{numberOfSeps} = 0;
}


sub createAbPath {
    my ($class) = @_;
        try {
            my $EMPTY_STRING = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
            return 'org::allbinary::logic::io::path::AbPath'->new($EMPTY_STRING, $EMPTY_STRING);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $ex = $jexception;
            die java::lang::Throwable::jnew('java::lang::RuntimeException');
            } else { die $jexception; }}
}


sub new {
    my ($class, $aPath, $name) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        my $stringValidationUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance();
        if (!($stringValidationUtil->isEmpty($aPath))) {
            $self->{schema} = $self->getSchema($aPath);
            $self->{nameP} = $name;
            $self->{path} = $self->{abPathUtil}->adjustEnd($self->{abPathUtil}->adjust($self->getPathFromPath($aPath)));
        } else {
            $self->init();
            if (!($stringValidationUtil->isEmpty($name))) {
                $self->{nameP} = $name;
            }
        }
    return $self;
}


sub init {
    my ($self) = @_;
        $self->{schema} = $self->{EMPTY_STRING};
        $self->setPath($self->{abPathData}->{SEPARATOR});
        $self->{nameP} = $self->{EMPTY_STRING};
}


sub getSchema {
    my ($self, $aPath) = @_;
        my $beginIndex = index($aPath, $self->{commonSeps}->{COLON});
        if ($beginIndex >= 0) {
            $self->{hasSchemaP} = 1;
            return (($beginIndex) <= length($aPath) && ($beginIndex) >= 0 ? substr($aPath, 0, ($beginIndex)) : java::lang::Object::jsubstring($aPath, 0, ($beginIndex)));
        }
        $self->{hasSchemaP} = 0;
        return $self->{EMPTY_STRING};
}


sub hasSchema {
    my ($self) = @_;
        return $self->{hasSchemaP};
}


# throws Exception
sub getPathFromPath {
    my ($self, $aPath) = @_;
        my $filePathData = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::FilePathData'} // java::lang::Object::jload('org::allbinary::logic::io::file::FilePathData'))->getInstance();
        my $tempPath = $aPath;
        if (!($self->hasSchema())) {
            $tempPath = $self->{abPathUtil}->adjustStart($tempPath);
        } else {
            my $beginIndex = index($tempPath, $self->{commonSeps}->{COLON});
            if ($beginIndex >= 0) {
                (++$beginIndex > 2147483647 && ($beginIndex = -2147483648));
                while ((($beginIndex) >= 0 && ($beginIndex) < length($tempPath) ? substr($tempPath, $beginIndex, 1) : java::lang::Object::jsioobe($beginIndex, $tempPath)) eq $self->{abPathData}->{SEPARATORCHAR} || (($beginIndex) >= 0 && ($beginIndex) < length($tempPath) ? substr($tempPath, $beginIndex, 1) : java::lang::Object::jsioobe($beginIndex, $tempPath)) eq $filePathData->{SEPARATORCHAR}) {
                    (++$beginIndex > 2147483647 && ($beginIndex = -2147483648));
                    (++$self->{numberOfSeps} > 2147483647 && ($self->{numberOfSeps} = -2147483648));
                    if ($self->{numberOfSeps} > 2) {
                        die java::lang::Throwable::jnew('java::lang::Exception', "Should Not Have More Than Two Seps");
                    }
                }
                $tempPath = (($beginIndex) >= 0 && (length($tempPath)) <= length($tempPath) && ($beginIndex) <= (length($tempPath)) ? substr($tempPath, ($beginIndex), (length($tempPath)) - ($beginIndex)) : java::lang::Object::jsubstring($tempPath, ($beginIndex), (length($tempPath))));
            }
        }
        return $tempPath;
}


sub setName {
    my ($self, $name) = @_;
        $self->{nameP} = $name;
}


sub getName {
    my ($self) = @_;
        return $self->{nameP};
}


sub toString {
    my ($self) = @_;
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        if ($self->hasSchema()) {
            $stringBuffer->append($self->{schema});
            $stringBuffer->append($org::allbinary::logic::io::path::AbPath::NETWORK_SEP);
        }
        $stringBuffer->append($self->getPath());
        $stringBuffer->append($self->{nameP});
        return java::lang::Object::jstring($stringBuffer);
}


sub toFileSystemString {
    my ($self) = @_;
        if ($self->hasSchema()) {
            my $filePathData = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::FilePathData'} // java::lang::Object::jload('org::allbinary::logic::io::file::FilePathData'))->getInstance();
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            $stringBuffer->append($self->{schema});
            $stringBuffer->append($self->{commonSeps}->{COLON});
            $stringBuffer->append($filePathData->{PATH_START});
            $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::logic::io::file::FilePathUtil'} // java::lang::Object::jload('org::allbinary::logic::io::file::FilePathUtil'))->adjust($self->getPath()));
            $stringBuffer->append($self->{nameP});
            return java::lang::Object::jstring($stringBuffer);
        } else {
            return (($java::lang::Object::jloaded{'org::allbinary::logic::io::file::FilePathUtil'} // java::lang::Object::jload('org::allbinary::logic::io::file::FilePathUtil'))->adjust($self->getPath()) // 'null') . ($self->{nameP} // 'null');
        }
}


sub getPath {
    my ($self) = @_;
        return $self->{path};
}


sub setPath {
    my ($self, $path) = @_;
        $self->{path} = $path;
}

use java::lang::Object ();
# lazy: use org::allbinary::logic::io::file::FilePathData ();
# lazy: use org::allbinary::logic::io::file::FilePathUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::string::StringValidationUtil ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::logic::io::path::AbPathData ();
# lazy: use org::allbinary::logic::io::path::PathUtil ();

1;

