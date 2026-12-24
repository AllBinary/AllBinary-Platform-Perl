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

package org::allbinary::input::motion::gesture::observer::ReleaseControlledMotionGestureListener;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::input::motion::gesture::observer::MotionGestureEventListener';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{currentMotionGesture} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::TouchMotionGestureFactory'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::TouchMotionGestureFactory'))->getInstance()->{NO_MOTION};
    $self->{isMouseGestureOccurring} = 0;
    $self->{motionGestureCollection} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    $self->{signed} = undef unless exists $self->{signed};
}


sub new {
    my ($class, $signed) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, $self->{commonStrings}->{CONSTRUCTOR});
        $self->{signed} = $signed;
    return $self;
}


sub onEvent {
    my ($self, $eventObject) = @_;
        ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::ForcedLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::ForcedLogUtil'))->log($self->{commonStrings}->{NOT_IMPLEMENTED}, $self);
}


sub onUpMotionGestureEvent {
    my ($self, $ev) = @_;
        $self->onMotionGestureEvent($ev);
}


sub onDownMotionGestureEvent {
    my ($self, $ev) = @_;
        $self->onMotionGestureEvent($ev);
}


sub onLeftMotionGestureEvent {
    my ($self, $ev) = @_;
        $self->onMotionGestureEvent($ev);
}


sub onRightMotionGestureEvent {
    my ($self, $ev) = @_;
        $self->onMotionGestureEvent($ev);
}


sub onDiagonalDownRightMotionGestureEvent {
    my ($self, $ev) = @_;
        $self->onMotionGestureEvent($ev);
}


sub onDiagonalDownLeftMotionGestureEvent {
    my ($self, $ev) = @_;
        $self->onMotionGestureEvent($ev);
}


sub onDiagonalUpRightMotionGestureEvent {
    my ($self, $ev) = @_;
        $self->onMotionGestureEvent($ev);
}


sub onDiagonalUpLeftMotionGestureEvent {
    my ($self, $ev) = @_;
        $self->onMotionGestureEvent($ev);
}


sub onPressedMotionGestureEvent {
    my ($self, $ev) = @_;
        $self->{isMouseGestureOccurring} = 1;
        $self->{currentMotionGesture} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::TouchMotionGestureFactory'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::TouchMotionGestureFactory'))->getInstance()->{NO_MOTION};
        $self->onMotionGestureEvent($ev);
}


sub onScrolledMotionGestureEvent {
    my ($self, $motionGestureEvent) = @_;
}


sub released {
    my ($self, $ev) = @_;
        try {
            if ($self->{isMouseGestureOccurring} == 0) {
                return;
            }
            $self->{isMouseGestureOccurring} = 0;
            $self->{signed}->onMotionGestureCompleted($self->{motionGestureCollection});
            $self->{motionGestureCollection}->clear();
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($self->{commonStrings}->{EXCEPTION_LABEL})->append(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->toString($ev->getMotionGesture()))), $self, "release", $e);
            } else { die $jexception; }}
}


sub onMotionGestureEvent {
    my ($self, $ev) = @_;
        if ($self->{isMouseGestureOccurring} == 0) {
            return;
        }
        my $motionGestureInput = $ev->getMotionGesture();
        if (java::lang::Object::jsame($motionGestureInput, ($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::TouchMotionGestureFactory'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::TouchMotionGestureFactory'))->getInstance()->{PRESSED})
            ) {
            $self->onPressedMotionGestureEvent($ev);
        } elsif (java::lang::Object::jsame($motionGestureInput, ($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::TouchMotionGestureFactory'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::TouchMotionGestureFactory'))->getInstance()->{RELEASED})
            ) {
            $self->released($ev);
        } else {
            if (!java::lang::Object::jsame($self->{currentMotionGesture}, $motionGestureInput)
            ) {
                $self->{currentMotionGesture} = $motionGestureInput;
                $self->{motionGestureCollection}->add($ev->getMotionGesture());
            }
        }
}

use java::lang::Object ();
# lazy: use org::allbinary::input::motion::gesture::MotionGestureInput ();
# lazy: use org::allbinary::input::motion::gesture::TouchMotionGestureFactory ();
# lazy: use org::allbinary::logic::communication::log::ForcedLogUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::util::event::AllBinaryEventObject ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
use org::allbinary::input::motion::gesture::observer::MotionGestureEventListener ();

1;

