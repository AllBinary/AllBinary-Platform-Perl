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
    $self->{gameKey} = ($org::allbinary::game::input::GameKey::NULL_GAME_KEY // java::lang::Object::jstatic('org::allbinary::game::input::GameKey', 'NULL_GAME_KEY'));
    $self->{gameKeyEvent} = ($org::allbinary::game::input::event::GameKeyEvent::NONE // java::lang::Object::jstatic('org::allbinary::game::input::event::GameKeyEvent', 'NONE'));
}


sub new {
    my ($class, $name, $motionGestureInput, $inputToGameKeyMapping) = @_;
    my $self = $class->SUPER::new($name, $motionGestureInput);
    _init_fields($self);
        # super(...) made $self above
    return $self;
}


sub getSourceId {
    my ($self) = @_;
    return $self->SUPER::getSourceId(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getSourceId');
        return 0;
}


sub update {
    my ($self) = @_;
    return $self->SUPER::update(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::update');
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
# lazy: use org::allbinary::game::input::mapping::InputToGameKeyMapping ();
# lazy: use org::allbinary::input::motion::gesture::MotionGestureInput ();

1;

