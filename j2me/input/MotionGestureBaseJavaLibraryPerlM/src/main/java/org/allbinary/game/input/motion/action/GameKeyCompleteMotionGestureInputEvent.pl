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

package org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEvent;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::input::CompleteMotionGestureInputEvent','org::allbinary::game::input::GameKeyEventSourceInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{gameKeyEventFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::input::event::GameKeyEventFactory'} // java::lang::Object::jload('org::allbinary::game::input::event::GameKeyEventFactory'))->getInstance();
    $self->{SOURCE_ID} = $self->{gameKeyEventFactory}->{MOTION_GESTURE_SOURCE_ID};
    $self->{gameKey} = ($org::allbinary::game::input::GameKey::NULL_GAME_KEY // java::lang::Object::jstatic('org::allbinary::game::input::GameKey', 'NULL_GAME_KEY'));
    $self->{gameKeyEvent} = ($org::allbinary::game::input::event::GameKeyEvent::NONE // java::lang::Object::jstatic('org::allbinary::game::input::event::GameKeyEvent', 'NONE'));
    $self->{inputToGameKeyMapping} = undef unless exists $self->{inputToGameKeyMapping};
}


sub new {
    my ($class, $name, $motionGestureInput, $inputToGameKeyMapping) = @_;
    @{$java::lang::Object::jpre{$class}}{'SOURCE_ID'} = (0); my $self = $class->SUPER::new($name, $motionGestureInput);
    _init_fields($self);
        # super(...) made $self above
        $self->{inputToGameKeyMapping} = $inputToGameKeyMapping;
        ($java::lang::Object::jloaded{'org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEventFactory'} // java::lang::Object::jload('org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEventFactory'))->getInstance()->add($self);
        $self->update();
    return $self;
}


sub getSourceId {
    my ($self) = @_;
    return $self->SUPER::getSourceId(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getSourceId');
        return $self->{SOURCE_ID};
}


sub update {
    my ($self) = @_;
    return $self->SUPER::update(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::update');
        try {
            $self->setGameKey($self->{inputToGameKeyMapping}->getInstance($self->getMotionGestureInput()->getId()));
            $self->setGameKeyEvent($self->{gameKeyEventFactory}->getInstanceForInput($self, $self->getGameKey()));
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            $self->{logUtil}->put($commonStrings->{EXCEPTION}, $self, $commonStrings->{UPDATE}, $e);
            } else { die $jexception; }}
}


sub setGameKeyEvent {
    my ($self, $gameKeyEvent) = @_;
    return $self->SUPER::setGameKeyEvent(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::input::event::GameKeyEvent'))) && __PACKAGE__->can('SUPER::setGameKeyEvent');
        $self->{gameKeyEvent} = $gameKeyEvent;
}


sub getGameKeyEvent {
    my ($self) = @_;
    return $self->SUPER::getGameKeyEvent(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getGameKeyEvent');
        return $self->{gameKeyEvent};
}


sub setGameKey {
    my ($self, $gameKey) = @_;
    return $self->SUPER::setGameKey(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::input::GameKey'))) && __PACKAGE__->can('SUPER::setGameKey');
        $self->{gameKey} = $gameKey;
}


sub getGameKey {
    my ($self) = @_;
    return $self->SUPER::getGameKey(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getGameKey');
        return $self->{gameKey};
}

use java::lang::Object ();
use org::allbinary::game::input::CompleteMotionGestureInputEvent ();
use org::allbinary::game::input::GameKey ();
use org::allbinary::game::input::GameKeyEventSourceInterface ();
use org::allbinary::game::input::event::GameKeyEvent ();
# lazy: use org::allbinary::game::input::event::GameKeyEventFactory ();
# lazy: use org::allbinary::game::input::mapping::InputToGameKeyMapping ();
# lazy: use org::allbinary::input::motion::gesture::MotionGestureInput ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::game::input::motion::action::GameKeyCompleteMotionGestureInputEventFactory ();

1;

