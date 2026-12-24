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

package org::allbinary::input::motion::AllMotionRecognizer;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::input::motion::MotionRecognizer';

our $index = 0;
tie our $pointCircularPool, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::graphics::GPointCircularPool'} // java::lang::Object::jload('org::allbinary::graphics::GPointCircularPool'))->new(40) };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{motionGestureRecognizer} = undef unless exists $self->{motionGestureRecognizer};
    $self->{touchButtonProcessing} = 0;
    $self->{touchButtonRecognizer} = undef unless exists $self->{touchButtonRecognizer};
    $self->{id} = 0 unless exists $self->{id};
    $self->{lastX} = 0 unless exists $self->{lastX};
    $self->{lastY} = 0 unless exists $self->{lastY};
}


sub new {
    my ($class) = @_;
    @{$java::lang::Object::jpre{$class}}{'touchButtonProcessing', 'id', 'lastX', 'lastY'} = (0, 0, 0, 0); my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{id} = $org::allbinary::input::motion::AllMotionRecognizer::index++;
        $self->{motionGestureRecognizer} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::MotionGestureRecognizer'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::MotionGestureRecognizer'))->new($self->{id});
        $self->{touchButtonRecognizer} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButtonRecognizer'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButtonRecognizer'))->new();
    return $self;
}


# throws Exception
sub processStartMotionEvent {
    my ($self, $x, $y, $deviceId, $modifiers) = @_;
    return $self->SUPER::processStartMotionEvent(@_[1..$#_]) if (@_ != 5) && __PACKAGE__->can('SUPER::processStartMotionEvent');
        if ($self->{touchButtonRecognizer}->pressTouchButtonInput($x, $y, $deviceId)) {
            $self->{touchButtonProcessing} = 1;
        }
        if (!($self->{touchButtonProcessing})) {
            my $point = $org::allbinary::input::motion::AllMotionRecognizer::pointCircularPool->getNextInstance();
            $point->setX($x);
            $point->setY($y);
            $self->{motionGestureRecognizer}->processPressedMotionEvent($point, $deviceId, $modifiers);
        }
}


# throws Exception
sub processEndMotionEvent {
    my ($self, $x, $y, $deviceId, $modifiers) = @_;
    return $self->SUPER::processEndMotionEvent(@_[1..$#_]) if (@_ != 5) && __PACKAGE__->can('SUPER::processEndMotionEvent');
        if ($self->{touchButtonRecognizer}->releaseTouchButtonInput($x, $y, $deviceId)) {
        }
        if (!($self->{touchButtonProcessing})) {
            my $point = $org::allbinary::input::motion::AllMotionRecognizer::pointCircularPool->getNextInstance();
            $point->setX($x);
            $point->setY($y);
            $self->{motionGestureRecognizer}->processReleasedMotionEvent($point, $deviceId, $modifiers);
        }
        if ($self->{touchButtonProcessing}) {
            $self->{touchButtonProcessing} = 0;
        }
}


# throws Exception
sub processDraggedMotionEvent {
    my ($self, $x, $y, $deviceId, $modifiers) = @_;
    return $self->SUPER::processDraggedMotionEvent(@_[1..$#_]) if (@_ != 5) && __PACKAGE__->can('SUPER::processDraggedMotionEvent');
        if ($self->{touchButtonProcessing}) {
            $self->{touchButtonRecognizer}->pressTouchButtonInput($x, $y, $deviceId);
        }
        if (!($self->{touchButtonProcessing})) {
            my $point = $org::allbinary::input::motion::AllMotionRecognizer::pointCircularPool->getNextInstance();
            $point->setX($x);
            $point->setY($y);
            $self->{motionGestureRecognizer}->processDraggedMotionEvent($point, $deviceId, $modifiers);
        }
}


# throws Exception
sub processMovedMotionEvent {
    my ($self, $x, $y, $deviceId, $modifiers) = @_;
    return $self->SUPER::processMovedMotionEvent(@_[1..$#_]) if (@_ != 5) && __PACKAGE__->can('SUPER::processMovedMotionEvent');
        if ($x != $self->{lastX} || $y != $self->{lastY}) {
            $self->{lastX} = $x;
            $self->{lastY} = $y;
            my $point = $org::allbinary::input::motion::AllMotionRecognizer::pointCircularPool->getNextInstance();
            $point->setX($x);
            $point->setY($y);
            $self->{motionGestureRecognizer}->processMovedMotionEvent($point, $deviceId, $modifiers);
        }
}


# throws Exception
sub processScrolledMotionEvent {
    my ($self, $x, $y, $deviceId, $modifiers) = @_;
    return $self->SUPER::processScrolledMotionEvent(@_[1..$#_]) if (@_ != 5) && __PACKAGE__->can('SUPER::processScrolledMotionEvent');
        my $point = $org::allbinary::input::motion::AllMotionRecognizer::pointCircularPool->getNextInstance();
        $point->setX($x);
        $point->setY($y);
        $self->{motionGestureRecognizer}->processScrolledMotionEvent($point, $deviceId, $modifiers);
}


sub getMotionGestureRecognizer {
    my ($self) = @_;
    return $self->SUPER::getMotionGestureRecognizer(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getMotionGestureRecognizer');
        return $self->{motionGestureRecognizer};
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::graphics::CustomGPoint ();
# lazy: use org::allbinary::graphics::GPointCircularPool ();
# lazy: use org::allbinary::input::motion::button::TouchButtonRecognizer ();
# lazy: use org::allbinary::input::motion::gesture::MotionGestureRecognizer ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::input::motion::MotionRecognizer ();

1;

