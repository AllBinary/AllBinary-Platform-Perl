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

package org::allbinary::android::input::motion::api1::GameInputMotionEventProcessorAPI1;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::android::input::motion::BaseGameInputMotionEventProcessor';

tie our $instance, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT} };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{motionRecognizer} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::AllMotionRecognizer'} // java::lang::Object::jload('org::allbinary::input::motion::AllMotionRecognizer'))->new();
}


sub getInstance {
    my ($class) = @_;
        if (java::lang::Object::jsame(do { my $jc = $org::allbinary::android::input::motion::api1::GameInputMotionEventProcessorAPI1::instance; $jc }, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT})
            ) {
            $org::allbinary::android::input::motion::api1::GameInputMotionEventProcessorAPI1::instance = 'org::allbinary::android::input::motion::api1::GameInputMotionEventProcessorAPI1'->new();
        }
        return $org::allbinary::android::input::motion::api1::GameInputMotionEventProcessorAPI1::instance;
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
    return $self;
}


sub process {
    my ($self, $motionEvent) = @_;
    return $self->SUPER::process(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::process');
        try {
            my $x = int($motionEvent->getX());
            my $y = int($motionEvent->getY());
            my $action = $motionEvent->getAction();
            if ($action == ($android::view::MotionEvent::ACTION_DOWN // java::lang::Object::jstatic('android::view::MotionEvent', 'ACTION_DOWN'))) {
                $self->{motionRecognizer}->processStartMotionEvent($x, $y, $motionEvent->getDeviceId(), 0);
            } elsif ($action == ($android::view::MotionEvent::ACTION_UP // java::lang::Object::jstatic('android::view::MotionEvent', 'ACTION_UP')) || $action == ($android::view::MotionEvent::ACTION_CANCEL // java::lang::Object::jstatic('android::view::MotionEvent', 'ACTION_CANCEL'))) {
                $self->{motionRecognizer}->processEndMotionEvent($x, $y, $motionEvent->getDeviceId(), 0);
            } elsif ($action == ($android::view::MotionEvent::ACTION_MOVE // java::lang::Object::jstatic('android::view::MotionEvent', 'ACTION_MOVE'))) {
                $self->{motionRecognizer}->processDraggedMotionEvent($x, $y, $motionEvent->getDeviceId(), 0);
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
# lazy: use org::allbinary::input::motion::AllMotionRecognizer ();
# lazy: use org::allbinary::input::motion::MotionRecognizer ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();

1;

