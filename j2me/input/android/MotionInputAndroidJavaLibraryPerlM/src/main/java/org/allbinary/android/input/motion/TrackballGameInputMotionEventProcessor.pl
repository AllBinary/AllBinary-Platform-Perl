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

package org::allbinary::android::input::motion::TrackballGameInputMotionEventProcessor;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::android::input::motion::MotionEventProcessor';

tie our $PROCESSOR, 'java::lang::LazyStatic', sub { 'org::allbinary::android::input::motion::TrackballGameInputMotionEventProcessor'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{listener} = ($java::lang::Object::jloaded{'org::allbinary::game::input::motion::action::SingleKeyPressGameKeyFromMotionGestureEventListener'} // java::lang::Object::jload('org::allbinary::game::input::motion::action::SingleKeyPressGameKeyFromMotionGestureEventListener'))->new();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::android::input::motion::TrackballGameInputMotionEventProcessor::PROCESSOR;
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
            my $x = $motionEvent->getX();
            my $y = $motionEvent->getY();
            if ($x < 0.0) {
                $self->{listener}->onCompleteMotionGestureInputEvent(($java::lang::Object::jloaded{'org::allbinary::input::motion::trackball::action::LeftTrackballInputToGameKeyEventAction'} // java::lang::Object::jload('org::allbinary::input::motion::trackball::action::LeftTrackballInputToGameKeyEventAction'))->getInstance());
            } elsif ($x > 0.0) {
                $self->{listener}->onCompleteMotionGestureInputEvent(($java::lang::Object::jloaded{'org::allbinary::input::motion::trackball::action::RightTrackballInputToGameKeyEventAction'} // java::lang::Object::jload('org::allbinary::input::motion::trackball::action::RightTrackballInputToGameKeyEventAction'))->getInstance());
            }
            if ($y < 0.0) {
                $self->{listener}->onCompleteMotionGestureInputEvent(($java::lang::Object::jloaded{'org::allbinary::input::motion::trackball::action::UpTrackballInputToGameKeyEventAction'} // java::lang::Object::jload('org::allbinary::input::motion::trackball::action::UpTrackballInputToGameKeyEventAction'))->getInstance());
            } elsif ($y > 0.0) {
                $self->{listener}->onCompleteMotionGestureInputEvent(($java::lang::Object::jloaded{'org::allbinary::input::motion::trackball::action::DownTrackballInputToGameKeyEventAction'} // java::lang::Object::jload('org::allbinary::input::motion::trackball::action::DownTrackballInputToGameKeyEventAction'))->getInstance());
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
# lazy: use org::allbinary::game::input::motion::action::SingleKeyPressGameKeyFromMotionGestureEventListener ();
# lazy: use org::allbinary::input::motion::trackball::action::DownTrackballInputToGameKeyEventAction ();
# lazy: use org::allbinary::input::motion::trackball::action::LeftTrackballInputToGameKeyEventAction ();
# lazy: use org::allbinary::input::motion::trackball::action::RightTrackballInputToGameKeyEventAction ();
# lazy: use org::allbinary::input::motion::trackball::action::UpTrackballInputToGameKeyEventAction ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
use org::allbinary::android::input::motion::MotionEventProcessor ();

1;

