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

#TouchJ2ME
package org::allbinary::input::TouchJ2ME;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{DEVICE_ID} = 0;
    $self->{motionRecognizer} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::AllMotionRecognizer'} // java::lang::Object::jload('org::allbinary::input::motion::AllMotionRecognizer'))->new();
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        my $motionGesturesHandler = $self->{motionRecognizer}->getMotionGestureRecognizer()->getMotionGesturesHandler();
        $motionGesturesHandler->addListenerInterface(($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::observer::GameMotionGestureListener'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::observer::GameMotionGestureListener'))->new(($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::observer::MotionGestureReceiveInterfaceFactory'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::observer::MotionGestureReceiveInterfaceFactory'))->getInstance()));
    return $self;
}


sub pointerDragged {
    my ($self, $x, $y) = @_;
        try {
            $self->{motionRecognizer}->processDraggedMotionEvent($x, $y, $self->{DEVICE_ID}, 0);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            $self->{logUtil}->put($commonStrings->{EXCEPTION}, $self, "pointerDragged", $e);
            } else { die $jexception; }}
}


sub pointerPressed {
    my ($self, $x, $y) = @_;
        try {
            $self->{motionRecognizer}->processStartMotionEvent($x, $y, $self->{DEVICE_ID}, 0);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            $self->{logUtil}->put($commonStrings->{EXCEPTION}, $self, "pointerPressed", $e);
            } else { die $jexception; }}
}


sub pointerReleased {
    my ($self, $x, $y) = @_;
        try {
            $self->{motionRecognizer}->processEndMotionEvent($x, $y, $self->{DEVICE_ID}, 0);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            $self->{logUtil}->put($commonStrings->{EXCEPTION}, $self, "pointerReleased", $e);
            } else { die $jexception; }}
}

use java::lang::Object ();
# lazy: use org::allbinary::input::motion::AllMotionRecognizer ();
# lazy: use org::allbinary::input::motion::gesture::observer::BasicMotionGesturesHandler ();
# lazy: use org::allbinary::input::motion::gesture::observer::GameMotionGestureListener ();
# lazy: use org::allbinary::input::motion::gesture::observer::MotionGestureReceiveInterfaceFactory ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::string::CommonStrings ();

1;

