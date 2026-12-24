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

package org::allbinary::game::input::mapping::MotionInputMappingEventListener;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::game::input::mapping::event::InputMappingEventListenerInterface';


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


sub onEvent {
    my ($self, $eventObject) = @_;
        ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::ForcedLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::ForcedLogUtil'))->log(($java::lang::Object::jloaded{'org::allbinary::logic::util::event::EventStrings'} // java::lang::Object::jload('org::allbinary::logic::util::event::EventStrings'))->getInstance()->{PERFORMANCE_MESSAGE}, $self);
}


# throws Exception
sub onInputMappingEvent {
    my ($self, $inputMappingEvent) = @_;
        ($java::lang::Object::jloaded{'org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEventFactory'} // java::lang::Object::jload('org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEventFactory'))->getInstance()->updateAll();
        ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::BasicTouchInputFactory'} // java::lang::Object::jload('org::allbinary::input::motion::button::BasicTouchInputFactory'))->getInstance()->updateAll($inputMappingEvent->getInputToGameKeyMapping());
}

use java::lang::Object ();
# lazy: use org::allbinary::game::input::mapping::event::InputMappingEvent ();
use org::allbinary::game::input::mapping::event::InputMappingEventListenerInterface ();
# lazy: use org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEventFactory ();
# lazy: use org::allbinary::input::motion::button::BasicTouchInputFactory ();
# lazy: use org::allbinary::logic::communication::log::ForcedLogUtil ();
# lazy: use org::allbinary::logic::util::event::AllBinaryEventObject ();
# lazy: use org::allbinary::logic::util::event::EventStrings ();

1;

