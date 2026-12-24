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

package org::allbinary::input::motion::gesture::MotionGestureRecognizer;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{j2seMath} = ($java::lang::Object::jloaded{'org::allbinary::logic::math::J2SEMath'} // java::lang::Object::jload('org::allbinary::logic::math::J2SEMath'))->getInstance();
    $self->{origin} = ($java::lang::Object::jloaded{'org::allbinary::graphics::PointFactory'} // java::lang::Object::jload('org::allbinary::graphics::PointFactory'))->getInstance()->{ZERO_ZERO};
    $self->{previous} = $self->{origin};
    $self->{intermediate} = $self->{origin};
    $self->{line} = ($java::lang::Object::jloaded{'org::allbinary::graphics::Line'} // java::lang::Object::jload('org::allbinary::graphics::Line'))->new($self->{origin}, $self->{origin});
    $self->{motionGesturesHandler} = undef unless exists $self->{motionGesturesHandler};
    $self->{movedMotionGesturesHandler} = undef unless exists $self->{movedMotionGesturesHandler};
    $self->{scrolledMotionGesturesHandler} = undef unless exists $self->{scrolledMotionGesturesHandler};
    $self->{motionEventCircularPool} = undef unless exists $self->{motionEventCircularPool};
}


sub new {
    my ($class, $id) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{motionEventCircularPool} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::observer::MotionEventCircularPool'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::observer::MotionEventCircularPool'))->createPool($id);
        my $motionGesturesHandler = ($java::lang::Object::jloaded{'org::allbinary::logic::util::event::handler::BasicEventHandler'} // java::lang::Object::jload('org::allbinary::logic::util::event::handler::BasicEventHandler'))->new();
        my $movedMotionGesturesHandler = $motionGesturesHandler;
        my $scrolledMotionGesturesHandler = $motionGesturesHandler;
        try {
            $motionGesturesHandler = ($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::observer::BasicMotionGesturesHandler'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::observer::BasicMotionGesturesHandler'))->getInstance();
            $movedMotionGesturesHandler = ($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::observer::MovedMotionGesturesHandler'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::observer::MovedMotionGesturesHandler'))->getInstance();
            $scrolledMotionGesturesHandler = ($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::observer::ScrolledMotionGesturesHandler'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::observer::ScrolledMotionGesturesHandler'))->getInstance();
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            $self->{logUtil}->put($commonStrings->{EXCEPTION}, $self, $commonStrings->{CONSTRUCTOR}, $e);
            } else { die $jexception; }}
        $self->{motionGesturesHandler} = $motionGesturesHandler;
        $self->{movedMotionGesturesHandler} = $movedMotionGesturesHandler;
        $self->{scrolledMotionGesturesHandler} = $scrolledMotionGesturesHandler;
    return $self;
}


# throws Exception
sub processPressedMotionEvent {
    my ($self, $current, $deviceId, $button) = @_;
        $self->{intermediate} = $self->{origin};
        $self->{previous} = $self->{origin};
        my $event = $self->{motionEventCircularPool}->getInstance(($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::TouchMotionGestureFactory'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::TouchMotionGestureFactory'))->getInstance()->{PRESSED});
        $event->setPreviousPoint($self->{previous});
        $event->setCurrentPoint($current);
        $self->{motionGesturesHandler}->fireEvent($event);
        return 1;
}


# throws Exception
sub processReleasedMotionEvent {
    my ($self, $current, $deviceId, $button) = @_;
        my $event = $self->{motionEventCircularPool}->getInstance(($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::TouchMotionGestureFactory'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::TouchMotionGestureFactory'))->getInstance()->{RELEASED});
        $event->setPreviousPoint($self->{previous});
        $event->setCurrentPoint($current);
        $self->{motionGesturesHandler}->fireEvent($event);
        return 1;
}


# throws Exception
sub processDraggedMotionEvent {
    my ($self, $current, $deviceId, $buttonMask) = @_;
        if (java::lang::Object::jsame($self->{previous}, $self->{origin})
             || java::lang::Object::jsame($self->{intermediate}, $self->{origin})
            ) {
            $self->{previous} = $current;
            $self->{intermediate} = $current;
            return;
        }
        $self->{line}->setP1($self->{previous});
        $self->{line}->setP2($current);
        my $minimumMotionGesture = ($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::configuration::MotionGestureConfigurationFactory'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::configuration::MotionGestureConfigurationFactory'))->getInstance()->getMinimumMotionGesture();
        if ($self->{j2seMath}->abs($self->{line}->getDeltaX()) < $minimumMotionGesture && $self->{j2seMath}->abs($self->{line}->getDeltaY()) < $minimumMotionGesture) {
            $self->{intermediate} = $current;
            return;
        }
        my $gradient = $self->{line}->getGradient();
        my $absGradient = $self->{j2seMath}->abs($gradient);
        my $conf = ($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::configuration::MotionGestureConfigurationFactory'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::configuration::MotionGestureConfigurationFactory'))->getInstance();
        my $touchMotionGestureFactory = ($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::TouchMotionGestureFactory'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::TouchMotionGestureFactory'))->getInstance();
        my $newMotionGesture = $touchMotionGestureFactory->{NO_MOTION};
        my $diagonalToleranceHigher = 12.0;
        my $diagonalToleranceLower = 12.0;
        if ($conf->isDiagonalMotionGestureAllowed()) {
            $diagonalToleranceHigher = (((((90 - $conf->getDiagonalTolerance()) & 4294967295) ^ 2147483648) - 2147483648));
            $diagonalToleranceLower = $conf->getDiagonalTolerance();
        }
        if ($absGradient > POSIX::tan((($diagonalToleranceHigher) * 3.14159265358979 / 180))) {
            if ($self->{line}->getDeltaY() > 0.0) {
                $newMotionGesture = $touchMotionGestureFactory->{UP};
            } else {
                $newMotionGesture = $touchMotionGestureFactory->{DOWN};
            }
        } else {
            if ($absGradient < POSIX::tan((($diagonalToleranceLower) * 3.14159265358979 / 180))) {
                if ($self->{line}->getDeltaX() > 0.0) {
                    $newMotionGesture = $touchMotionGestureFactory->{LEFT};
                } else {
                    $newMotionGesture = $touchMotionGestureFactory->{RIGHT};
                }
            } else {
                if ($gradient > 0.0) {
                    if ($self->{line}->getDeltaX() > 0.0) {
                        $newMotionGesture = $touchMotionGestureFactory->{DIAGONAL_UP_LEFT};
                    } else {
                        $newMotionGesture = $touchMotionGestureFactory->{DIAGONAL_DOWN_RIGHT};
                    }
                } else {
                    if ($self->{line}->getDeltaX() > 0.0) {
                        $newMotionGesture = $touchMotionGestureFactory->{DIAGONAL_DOWN_LEFT};
                    } else {
                        $newMotionGesture = $touchMotionGestureFactory->{DIAGONAL_UP_RIGHT};
                    }
                }
            }
        }
        $self->{previous} = $current;
        $self->{intermediate} = $current;
        my $event = $self->{motionEventCircularPool}->getInstance($newMotionGesture);
        $event->setPreviousPoint($self->{previous});
        $event->setCurrentPoint($current);
        $self->{motionGesturesHandler}->fireEvent($event);
        return;
}


# throws Exception
sub processMovedMotionEvent {
    my ($self, $current, $deviceId, $button) = @_;
        my $event = $self->{motionEventCircularPool}->getInstance(($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::TouchMotionGestureFactory'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::TouchMotionGestureFactory'))->getInstance()->{NO_MOTION});
        $event->setPreviousPoint($self->{previous});
        $event->setCurrentPoint($current);
        $self->{movedMotionGesturesHandler}->fireEvent($event);
        return 1;
}


# throws Exception
sub processScrolledMotionEvent {
    my ($self, $current, $deviceId, $button) = @_;
        my $touchMotionGestureFactory = ($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::TouchMotionGestureFactory'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::TouchMotionGestureFactory'))->getInstance();
        my $newMotionGesture = $touchMotionGestureFactory->{NO_MOTION};
        if ($button > 0) {
            $newMotionGesture = $touchMotionGestureFactory->{SCROLL_UP};
        } elsif ($button < 0) {
            $newMotionGesture = $touchMotionGestureFactory->{SCROLL_DOWN};
        }
        my $event = $self->{motionEventCircularPool}->getInstance($newMotionGesture);
        $event->setPreviousPoint($self->{previous});
        $event->setCurrentPoint($current);
        $self->{scrolledMotionGesturesHandler}->fireEvent($event);
        return 1;
}


sub getMotionGesturesHandler {
    my ($self) = @_;
        return $self->{motionGesturesHandler};
}

use java::lang::Object ();
# lazy: use org::allbinary::graphics::GPoint ();
# lazy: use org::allbinary::graphics::Line ();
# lazy: use org::allbinary::graphics::PointFactory ();
# lazy: use org::allbinary::input::motion::gesture::configuration::MotionGestureConfiguration ();
# lazy: use org::allbinary::input::motion::gesture::configuration::MotionGestureConfigurationFactory ();
# lazy: use org::allbinary::input::motion::gesture::observer::BasicMotionGesturesHandler ();
# lazy: use org::allbinary::input::motion::gesture::observer::MotionEventCircularPool ();
# lazy: use org::allbinary::input::motion::gesture::observer::MotionGestureEvent ();
# lazy: use org::allbinary::input::motion::gesture::observer::MovedMotionGesturesHandler ();
# lazy: use org::allbinary::input::motion::gesture::observer::ScrolledMotionGesturesHandler ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::math::J2SEMath ();
# lazy: use org::allbinary::logic::util::event::handler::BasicEventHandler ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::input::motion::gesture::TouchMotionGestureFactory ();

1;

