#
# AllBinary Open License Version 1
# Copyright (c) 2009 AllBinary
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

package org::allbinary::android::input::motion::api5::GameInputMotionEventProcessorAPI5;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::android::input::motion::BaseGameInputMotionEventProcessor';

tie our $instance, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT} };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{displayInfo} = ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::DisplayInfoSingleton'} // java::lang::Object::jload('org::allbinary::graphics::displayable::DisplayInfoSingleton'))->getInstance();
    $self->{motionRecognizerArray} = undef unless exists $self->{motionRecognizerArray};
    $self->{TOTAL_MINUS_ONE} = 0 unless exists $self->{TOTAL_MINUS_ONE};
}


sub getInstance {
    my ($class) = @_;
        if (java::lang::Object::jsame(do { my $jc = $org::allbinary::android::input::motion::api5::GameInputMotionEventProcessorAPI5::instance; $jc }, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT})
            ) {
            $org::allbinary::android::input::motion::api5::GameInputMotionEventProcessorAPI5::instance = 'org::allbinary::android::input::motion::api5::GameInputMotionEventProcessorAPI5'->new();
        }
        return $org::allbinary::android::input::motion::api5::GameInputMotionEventProcessorAPI5::instance;
}


sub new {
    my ($class) = @_;
    @{$java::lang::Object::jpre{$class}}{'TOTAL_MINUS_ONE'} = (0); my $self = $class->SUPER::new();
    _init_fields($self);
        my $size = ($java::lang::Object::jloaded{'org::allbinary::android::input::motion::api5::GameInputMotionInfoAPI5'} // java::lang::Object::jload('org::allbinary::android::input::motion::api5::GameInputMotionInfoAPI5'))->getInstance()->{MAX_POINTERS};
        $self->{motionRecognizerArray} = [(undef) x ($size)];
        $self->{TOTAL_MINUS_ONE} = $size;
        for (my $index = 0; $index < $size; $index++) {
            do { my $ja = $self->{motionRecognizerArray}; my $ji = $index; $ja->[$ji] = ($java::lang::Object::jloaded{'org::allbinary::input::motion::AllMotionRecognizer'} // java::lang::Object::jload('org::allbinary::input::motion::AllMotionRecognizer'))->new() };
        }
    return $self;
}


sub isValid {
    my ($self, $pointerId) = @_;
    return $self->SUPER::isValid(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::isValid');
        if ($pointerId > $self->{TOTAL_MINUS_ONE}) {
            my $message = "Log that the pointer Ids are not what would be expected or Android has more than what I set my stuff to support pointerId: ";
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::ForcedLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::ForcedLogUtil'))->log(($message // 'null') . $pointerId, $self);
            return 0;
        } else {
            return 1;
        }
}


sub process {
    my ($self, $motionEvent) = @_;
    return $self->SUPER::process(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::process');
        try {
            my $action = $motionEvent->getAction();
            my $total = scalar(@{$self->{motionRecognizerArray}});
            if ($total > $motionEvent->getPointerCount()) {
                $total = $motionEvent->getPointerCount();
            } else {
                my $message = "Log that Android has more pointers than I have expected so increase it motionEvent.getPointerCount(): ";
                ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::ForcedLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::ForcedLogUtil'))->log(($message // 'null') . ($motionEvent->getPointerCount() // 'null'), $self);
            }
            my $totalMinusOne = (((($total - 1) & 4294967295) ^ 2147483648) - 2147483648);
            if ($action == ($android::view::MotionEvent::ACTION_DOWN // java::lang::Object::jstatic('android::view::MotionEvent', 'ACTION_DOWN'))) {
                for (my $pointerIndex = $totalMinusOne; $pointerIndex >= 0; $pointerIndex--) {
                    my $pointerId = $motionEvent->getPointerId($pointerIndex);
                    if ($self->isValid($pointerId)) {
                        my $scalableListener = $self->{displayInfo}->getScalableListener();
                        my $x = int((($motionEvent->getX($pointerIndex) - $self->{displayInfo}->getLeft()) / $scalableListener->getRatio($self->{displayInfo}->getRatio())));
                        my $y = int((($motionEvent->getY($pointerIndex) - $self->{displayInfo}->getTop()) / $scalableListener->getRatio($self->{displayInfo}->getRatio())));
                        $self->{motionRecognizerArray}->[$pointerId]->processStartMotionEvent($x, $y, $motionEvent->getDeviceId(), 0);
                    }
                }
            } elsif ($action == ($android::view::MotionEvent::ACTION_UP // java::lang::Object::jstatic('android::view::MotionEvent', 'ACTION_UP')) || $action == ($android::view::MotionEvent::ACTION_CANCEL // java::lang::Object::jstatic('android::view::MotionEvent', 'ACTION_CANCEL'))) {
                for (my $pointerIndex = $totalMinusOne; $pointerIndex >= 0; $pointerIndex--) {
                    my $pointerId = $motionEvent->getPointerId($pointerIndex);
                    if ($self->isValid($pointerId)) {
                        my $scalableListener = $self->{displayInfo}->getScalableListener();
                        my $x = int((($motionEvent->getX($pointerIndex) - $self->{displayInfo}->getLeft()) / $scalableListener->getRatio($self->{displayInfo}->getRatio())));
                        my $y = int((($motionEvent->getY($pointerIndex) - $self->{displayInfo}->getTop()) / $scalableListener->getRatio($self->{displayInfo}->getRatio())));
                        $self->{motionRecognizerArray}->[$pointerId]->processEndMotionEvent($x, $y, $motionEvent->getDeviceId(), 0);
                    }
                }
            } elsif ($action == ($android::view::MotionEvent::ACTION_MOVE // java::lang::Object::jstatic('android::view::MotionEvent', 'ACTION_MOVE'))) {
                for (my $pointerIndex = $totalMinusOne; $pointerIndex >= 0; $pointerIndex--) {
                    my $pointerId = $motionEvent->getPointerId($pointerIndex);
                    if ($self->isValid($pointerId)) {
                        my $scalableListener = $self->{displayInfo}->getScalableListener();
                        my $x = int((($motionEvent->getX($pointerIndex) - $self->{displayInfo}->getLeft()) / $scalableListener->getRatio($self->{displayInfo}->getRatio())));
                        my $y = int((($motionEvent->getY($pointerIndex) - $self->{displayInfo}->getTop()) / $scalableListener->getRatio($self->{displayInfo}->getRatio())));
                        $self->{motionRecognizerArray}->[$pointerId]->processDraggedMotionEvent($x, $y, $motionEvent->getDeviceId(), 0);
                    }
                }
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{PROCESS}, $e);
            } else { die $jexception; }}
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# use android::view::MotionEvent ();
use org::allbinary::android::input::motion::BaseGameInputMotionEventProcessor ();
# lazy: use org::allbinary::graphics::displayable::DisplayInfoSingleton ();
# lazy: use org::allbinary::graphics::displayable::ScalableListener ();
# lazy: use org::allbinary::input::motion::AllMotionRecognizer ();
# lazy: use org::allbinary::input::motion::MotionRecognizer ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::logic::communication::log::ForcedLogUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::android::input::motion::api5::GameInputMotionInfoAPI5 ();

1;

