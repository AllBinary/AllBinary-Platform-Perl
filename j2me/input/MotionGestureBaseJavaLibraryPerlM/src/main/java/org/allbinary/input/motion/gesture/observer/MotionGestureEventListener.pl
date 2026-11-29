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
package org::allbinary::input::motion::gesture::observer::MotionGestureEventListener;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::input::motion::gesture::observer::BaseMotionGestureEventListener';



sub onPressedMotionGestureEvent {
    my ($self, $ev) = @_;
    return $self->SUPER::onPressedMotionGestureEvent(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::onPressedMotionGestureEvent');
    die "abstract method onPressedMotionGestureEvent";
}


sub onUpMotionGestureEvent {
    my ($self, $ev) = @_;
    return $self->SUPER::onUpMotionGestureEvent(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::onUpMotionGestureEvent');
    die "abstract method onUpMotionGestureEvent";
}


sub onDownMotionGestureEvent {
    my ($self, $ev) = @_;
    return $self->SUPER::onDownMotionGestureEvent(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::onDownMotionGestureEvent');
    die "abstract method onDownMotionGestureEvent";
}


sub onLeftMotionGestureEvent {
    my ($self, $ev) = @_;
    return $self->SUPER::onLeftMotionGestureEvent(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::onLeftMotionGestureEvent');
    die "abstract method onLeftMotionGestureEvent";
}


sub onRightMotionGestureEvent {
    my ($self, $ev) = @_;
    return $self->SUPER::onRightMotionGestureEvent(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::onRightMotionGestureEvent');
    die "abstract method onRightMotionGestureEvent";
}


sub onDiagonalDownRightMotionGestureEvent {
    my ($self, $ev) = @_;
    return $self->SUPER::onDiagonalDownRightMotionGestureEvent(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::onDiagonalDownRightMotionGestureEvent');
    die "abstract method onDiagonalDownRightMotionGestureEvent";
}


sub onDiagonalDownLeftMotionGestureEvent {
    my ($self, $ev) = @_;
    return $self->SUPER::onDiagonalDownLeftMotionGestureEvent(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::onDiagonalDownLeftMotionGestureEvent');
    die "abstract method onDiagonalDownLeftMotionGestureEvent";
}


sub onDiagonalUpRightMotionGestureEvent {
    my ($self, $ev) = @_;
    return $self->SUPER::onDiagonalUpRightMotionGestureEvent(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::onDiagonalUpRightMotionGestureEvent');
    die "abstract method onDiagonalUpRightMotionGestureEvent";
}


sub onDiagonalUpLeftMotionGestureEvent {
    my ($self, $ev) = @_;
    return $self->SUPER::onDiagonalUpLeftMotionGestureEvent(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::onDiagonalUpLeftMotionGestureEvent');
    die "abstract method onDiagonalUpLeftMotionGestureEvent";
}


# throws Exception
sub released {
    my ($self, $ev) = @_;
    return $self->SUPER::released(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::released');
    die "abstract method released";
}

use org::allbinary::input::motion::gesture::observer::BaseMotionGestureEventListener ();

1;

