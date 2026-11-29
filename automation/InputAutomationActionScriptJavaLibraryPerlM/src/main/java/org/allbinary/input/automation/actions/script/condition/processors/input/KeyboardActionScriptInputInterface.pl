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

# Java interface
package org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputInterface;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::input::automation::actions::script::condition::processors::input::ProfileActionScriptInputInterface';



sub getDelayBetweenKeys {
    my ($self) = @_;
    return $self->SUPER::getDelayBetweenKeys(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getDelayBetweenKeys');
    die "abstract method getDelayBetweenKeys";
}


sub getKeyArray {
    my ($self) = @_;
    return $self->SUPER::getKeyArray(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getKeyArray');
    die "abstract method getKeyArray";
}


sub isPress {
    my ($self) = @_;
    return $self->SUPER::isPress(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isPress');
    die "abstract method isPress";
}


sub isRelease {
    my ($self) = @_;
    return $self->SUPER::isRelease(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isRelease');
    die "abstract method isRelease";
}


sub isNormal {
    my ($self) = @_;
    return $self->SUPER::isNormal(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isNormal');
    die "abstract method isNormal";
}


sub setPress {
    my ($self, $press) = @_;
    return $self->SUPER::setPress(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setPress');
    die "abstract method setPress";
}


sub setRelease {
    my ($self, $release) = @_;
    return $self->SUPER::setRelease(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setRelease');
    die "abstract method setRelease";
}


sub setNormal {
    my ($self) = @_;
    return $self->SUPER::setNormal(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::setNormal');
    die "abstract method setNormal";
}


sub getText {
    my ($self) = @_;
    return $self->SUPER::getText(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getText');
    die "abstract method getText";
}


sub setText {
    my ($self, $text) = @_;
    return $self->SUPER::setText(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setText');
    die "abstract method setText";
}


sub log {
    my ($self) = @_;
    return $self->SUPER::log(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::log');
    die "abstract method log";
}

use org::allbinary::input::automation::actions::script::condition::processors::input::ProfileActionScriptInputInterface ();

1;

