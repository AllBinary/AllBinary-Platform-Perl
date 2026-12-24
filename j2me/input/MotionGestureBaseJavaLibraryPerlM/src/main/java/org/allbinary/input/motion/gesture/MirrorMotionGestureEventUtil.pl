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

package org::allbinary::input::motion::gesture::MirrorMotionGestureEventUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::input::motion::gesture::MirrorMotionGestureEventUtil'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{motionEventCircularPool} = undef unless exists $self->{motionEventCircularPool};
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{motionEventCircularPool} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::observer::MotionEventCircularPool'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::observer::MotionEventCircularPool'))->createPool(2147483647);
    return $self;
}


# throws Exception
sub mirrorVerticle {
    my ($self, $motionGestureEvent, $halfWidth) = @_;
        my $event = $self->{motionEventCircularPool}->getInstance($motionGestureEvent->getMotionGesture());
        my $previousNewX = $self->getNewX($motionGestureEvent->getPreviousPoint()->getX(), $halfWidth);
        my $currentNewX = $self->getNewX($motionGestureEvent->getCurrentPoint()->getX(), $halfWidth);
        my $pointFactory = ($java::lang::Object::jloaded{'org::allbinary::graphics::PointFactory'} // java::lang::Object::jload('org::allbinary::graphics::PointFactory'))->getInstance();
        my $mirroredPreviousPoint = $pointFactory->createXY($previousNewX, $motionGestureEvent->getPreviousPoint()->getY());
        my $mirroredCurrentPoint = $pointFactory->createXY($currentNewX, $motionGestureEvent->getCurrentPoint()->getY());
        $event->setPreviousPoint($mirroredPreviousPoint);
        $event->setCurrentPoint($mirroredCurrentPoint);
        return $event;
}


sub getNewX {
    my ($self, $x, $halfWidth) = @_;
        my $newX = 0;
        if ($x > $halfWidth) {
            $newX = (((($halfWidth - ($x - $halfWidth)) & 4294967295) ^ 2147483648) - 2147483648);
        } else {
            $newX = (((($halfWidth + ($halfWidth - $x)) & 4294967295) ^ 2147483648) - 2147483648);
        }
        return $newX;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::input::motion::gesture::MirrorMotionGestureEventUtil::instance;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::graphics::GPoint ();
# lazy: use org::allbinary::graphics::PointFactory ();
# lazy: use org::allbinary::input::motion::gesture::observer::MotionEventCircularPool ();
# lazy: use org::allbinary::input::motion::gesture::observer::MotionGestureEvent ();

1;

