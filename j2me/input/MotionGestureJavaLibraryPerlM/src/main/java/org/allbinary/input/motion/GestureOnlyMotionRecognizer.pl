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

package org::allbinary::input::motion::GestureOnlyMotionRecognizer;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::input::motion::MotionRecognizer';

our $index = 0;
tie our $pointCircularPool, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::graphics::GPointCircularPool'} // java::lang::Object::jload('org::allbinary::graphics::GPointCircularPool'))->new(40) };

sub _init_fields {
    my ($self) = @_;
    $self->{motionGestureRecognizer} = undef unless exists $self->{motionGestureRecognizer};
    $self->{id} = 0 unless exists $self->{id};
}


sub new {
    my ($class) = @_;
    @{$java::lang::Object::jpre{$class}}{'id'} = (0); my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{id} = $org::allbinary::input::motion::GestureOnlyMotionRecognizer::index++;
        $self->{motionGestureRecognizer} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::MotionGestureRecognizer'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::MotionGestureRecognizer'))->new($self->{id});
    return $self;
}


# throws Exception
sub processStartMotionEvent {
    my ($self, $x, $y, $deviceId, $modifiers) = @_;
    return $self->SUPER::processStartMotionEvent(@_[1..$#_]) if (@_ != 5) && __PACKAGE__->can('SUPER::processStartMotionEvent');
        my $point = $org::allbinary::input::motion::GestureOnlyMotionRecognizer::pointCircularPool->getNextInstance();
        $point->setX($x);
        $point->setY($y);
        $self->{motionGestureRecognizer}->processPressedMotionEvent($point, $deviceId, $modifiers);
}


# throws Exception
sub processEndMotionEvent {
    my ($self, $x, $y, $deviceId, $modifiers) = @_;
    return $self->SUPER::processEndMotionEvent(@_[1..$#_]) if (@_ != 5) && __PACKAGE__->can('SUPER::processEndMotionEvent');
        my $point = $org::allbinary::input::motion::GestureOnlyMotionRecognizer::pointCircularPool->getNextInstance();
        $point->setX($x);
        $point->setY($y);
        $self->{motionGestureRecognizer}->processReleasedMotionEvent($point, $deviceId, $modifiers);
}


# throws Exception
sub processDraggedMotionEvent {
    my ($self, $x, $y, $deviceId, $modifiers) = @_;
    return $self->SUPER::processDraggedMotionEvent(@_[1..$#_]) if (@_ != 5) && __PACKAGE__->can('SUPER::processDraggedMotionEvent');
        my $point = $org::allbinary::input::motion::GestureOnlyMotionRecognizer::pointCircularPool->getNextInstance();
        $point->setX($x);
        $point->setY($y);
        $self->{motionGestureRecognizer}->processDraggedMotionEvent($point, $deviceId, $modifiers);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::graphics::CustomGPoint ();
# lazy: use org::allbinary::graphics::GPointCircularPool ();
# lazy: use org::allbinary::input::motion::gesture::MotionGestureRecognizer ();
use org::allbinary::input::motion::MotionRecognizer ();

1;

