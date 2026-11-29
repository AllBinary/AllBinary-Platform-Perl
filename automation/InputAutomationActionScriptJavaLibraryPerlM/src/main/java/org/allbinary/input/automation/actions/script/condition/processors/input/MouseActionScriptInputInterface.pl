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
package org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInputInterface;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::input::automation::actions::script::condition::processors::input::ProfileActionScriptInputInterface';



sub setPoint {
    my ($self, $point) = @_;
    return $self->SUPER::setPoint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setPoint');
    die "abstract method setPoint";
}


sub getPoint {
    my ($self) = @_;
    return $self->SUPER::getPoint(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getPoint');
    die "abstract method getPoint";
}


sub getButtonClicks {
    my ($self) = @_;
    return $self->SUPER::getButtonClicks(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getButtonClicks');
    die "abstract method getButtonClicks";
}


sub setButtonClicks {
    my ($self, $buttons) = @_;
    return $self->SUPER::setButtonClicks(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setButtonClicks');
    die "abstract method setButtonClicks";
}


sub log {
    my ($self) = @_;
    return $self->SUPER::log(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::log');
    die "abstract method log";
}

# use java::awt::Point ();
use org::allbinary::input::automation::actions::script::condition::processors::input::ProfileActionScriptInputInterface ();

1;

