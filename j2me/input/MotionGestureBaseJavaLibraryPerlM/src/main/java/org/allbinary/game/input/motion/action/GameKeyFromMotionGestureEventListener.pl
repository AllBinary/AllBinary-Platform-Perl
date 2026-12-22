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

package org::allbinary::game::input::motion::action::GameKeyFromMotionGestureEventListener;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::input::CompleteMotionGestureInputEventListener';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{previousGameKeyEvent} = ($org::allbinary::game::input::event::GameKeyEvent::NONE // java::lang::Object::jstatic('org::allbinary::game::input::event::GameKeyEvent', 'NONE'));
}

sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
    return $self;
}


sub onEvent {
    my ($self, $eventObject) = @_;
    return $self->SUPER::onEvent(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::util::event::AllBinaryEventObject'))) && __PACKAGE__->can('SUPER::onEvent');
        ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::ForcedLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::ForcedLogUtil'))->log(($java::lang::Object::jloaded{'org::allbinary::logic::util::event::EventStrings'} // java::lang::Object::jload('org::allbinary::logic::util::event::EventStrings'))->getInstance()->{PERFORMANCE_MESSAGE}, $self);
}


sub onCompleteMotionGestureInputEvent {
    my ($self, $completeMotionGestureInputEvent) = @_;
    return $self->SUPER::onCompleteMotionGestureInputEvent(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::input::CompleteMotionGestureInputEvent'))) && __PACKAGE__->can('SUPER::onCompleteMotionGestureInputEvent');
        try {
            my $gameKeyCompleteMotionGestureInputEvent = $completeMotionGestureInputEvent;
            my $gameKeyEvent = $gameKeyCompleteMotionGestureInputEvent->getGameKeyEvent();
            if (!java::lang::Object::jsame($gameKeyEvent, $self->{previousGameKeyEvent})
            ) {
                if (!java::lang::Object::jsame($self->{previousGameKeyEvent}, ($org::allbinary::game::input::event::GameKeyEvent::NONE // java::lang::Object::jstatic('org::allbinary::game::input::event::GameKeyEvent', 'NONE')))
            ) {
                    ($java::lang::Object::jloaded{'org::allbinary::game::input::event::UpGameKeyEventHandler'} // java::lang::Object::jload('org::allbinary::game::input::event::UpGameKeyEventHandler'))->getInstance()->fireEvent($self->{previousGameKeyEvent});
                }
                $self->{previousGameKeyEvent} = $gameKeyEvent;
                if (defined($gameKeyEvent) && !java::lang::Object::jsame($gameKeyEvent, ($org::allbinary::game::input::event::GameKeyEvent::NONE // java::lang::Object::jstatic('org::allbinary::game::input::event::GameKeyEvent', 'NONE')))
            ) {
                    ($java::lang::Object::jloaded{'org::allbinary::game::input::event::DownGameKeyEventHandler'} // java::lang::Object::jload('org::allbinary::game::input::event::DownGameKeyEventHandler'))->getInstance()->fireEvent($gameKeyEvent);
                }
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            $self->{logUtil}->put($commonStrings->{EXCEPTION}, $self, "onCompleteMotionGestureInputEvent", $e);
            } else { die $jexception; }}
}

use java::lang::Object ();
# lazy: use org::allbinary::game::input::CompleteMotionGestureInputEvent ();
use org::allbinary::game::input::CompleteMotionGestureInputEventListener ();
# lazy: use org::allbinary::game::input::event::DownGameKeyEventHandler ();
use org::allbinary::game::input::event::GameKeyEvent ();
# lazy: use org::allbinary::game::input::event::UpGameKeyEventHandler ();
# lazy: use org::allbinary::logic::communication::log::ForcedLogUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::util::event::AllBinaryEventObject ();
# lazy: use org::allbinary::logic::util::event::EventStrings ();
# lazy: use org::allbinary::string::CommonStrings ();

1;

