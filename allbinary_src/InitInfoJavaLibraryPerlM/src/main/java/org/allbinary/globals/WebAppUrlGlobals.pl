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

package org::allbinary::globals::WebAppUrlGlobals;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::globals::UrlGlobalsInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{path} = undef unless exists $self->{path};
    $self->{isWebappPathSet} = 0;
}

sub new {
    my ($class) = @_;
    @{$java::lang::Object::jpre{$class}}{'isWebappPathSet'} = (0); my $self = $class->SUPER::new();
    _init_fields($self);
    return $self;
}


sub isTestingMode {
    my ($self) = @_;
    return $self->SUPER::isTestingMode(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isTestingMode');
        return ($java::lang::Object::jloaded{'org::allbinary::business::init::InitInfo'} // java::lang::Object::jload('org::allbinary::business::init::InitInfo'))->getInstance()->isTesting();
}


sub getWebappPath {
    my ($self) = @_;
    return $self->SUPER::getWebappPath(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getWebappPath');
        return $self->{path};
}


sub setWebappPath {
    my ($self, $path) = @_;
    return $self->SUPER::setWebappPath(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setWebappPath');
        $path = $path;
        $self->{isWebappPathSet} = 1;
}


sub getTestHtmlPath {
    my ($self) = @_;
    return $self->SUPER::getTestHtmlPath(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTestHtmlPath');
        return ($java::lang::Object::jloaded{'org::allbinary::business::init::InitInfo'} // java::lang::Object::jload('org::allbinary::business::init::InitInfo'))->getInstance()->getTestHtmlPath();
}


# throws Exception
sub getMainPath {
    my ($self) = @_;
    return $self->SUPER::getMainPath(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getMainPath');
        my $mainPath = ($java::lang::Object::jloaded{'org::allbinary::business::init::InitInfo'} // java::lang::Object::jload('org::allbinary::business::init::InitInfo'))->getInstance()->getMainPath();
        if (!(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance()->isEmpty($mainPath))) {
            return $mainPath;
        } elsif ($self->{isWebappPathSet}) {
            return $self->getWebappPath();
        } else {
            die java::lang::Throwable::jnew('java::lang::Exception', "Webapp Path is not set");
        }
}

use java::lang::Object ();
# lazy: use org::allbinary::business::init::InitInfo ();
# lazy: use org::allbinary::logic::string::StringValidationUtil ();
use org::allbinary::globals::UrlGlobalsInterface ();

1;

