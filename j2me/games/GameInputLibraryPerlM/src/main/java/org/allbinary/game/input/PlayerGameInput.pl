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

package org::allbinary::game::input::PlayerGameInput;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::input::GameInput','org::allbinary::game::input::event::GameKeyEventListenerInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{gameInputStrings} = ($java::lang::Object::jloaded{'org::allbinary::game::input::GameInputStrings'} // java::lang::Object::jload('org::allbinary::game::input::GameInputStrings'))->getInstance();
    $self->{playerInputId} = 0 unless exists $self->{playerInputId};
}


sub new {
    my ($class, $gameKeyEventList, $removalGameKeyEventList, $playerInputId) = @_;
    @{$java::lang::Object::jpre{$class}}{'playerInputId'} = (0); my $self = $class->SUPER::new($gameKeyEventList, $removalGameKeyEventList);
    _init_fields($self);
        # super(...) made $self above
        $self->{playerInputId} = $playerInputId;
    return $self;
}


sub onPressGameKeyEvent {
    my ($self, $gameKeyEvent) = @_;
    return $self->SUPER::onPressGameKeyEvent(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::input::event::GameKeyEvent'))) && __PACKAGE__->can('SUPER::onPressGameKeyEvent');
        $self->add($gameKeyEvent);
        $self->addForRemoval($gameKeyEvent);
}


sub onDownGameKeyEvent {
    my ($self, $gameKeyEvent) = @_;
    return $self->SUPER::onDownGameKeyEvent(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::input::event::GameKeyEvent'))) && __PACKAGE__->can('SUPER::onDownGameKeyEvent');
        $self->add($gameKeyEvent);
}


sub onDownKeyEvent {
    my ($self, $gameKeyEvent) = @_;
    return $self->SUPER::onDownKeyEvent(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::input::event::GameKeyEvent'))) && __PACKAGE__->can('SUPER::onDownKeyEvent');
        $self->add($gameKeyEvent);
        $self->addForRemoval($gameKeyEvent);
}


sub onDownKey {
    my ($self, $gameKeyEvent) = @_;
    return $self->SUPER::onDownKey(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::onDownKey');
        ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonLabels'} // java::lang::Object::jload('org::allbinary::string::CommonLabels'))->getInstance()->{START_LABEL})->append(("" . ($gameKeyEvent)))), $self, $self->{gameInputStrings}->{ON_DOWN_GAME_KEY});
}


sub onUpGameKeyEvent {
    my ($self, $gameKeyEvent) = @_;
    return $self->SUPER::onUpGameKeyEvent(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::input::event::GameKeyEvent'))) && __PACKAGE__->can('SUPER::onUpGameKeyEvent');
        $self->addForRemoval($gameKeyEvent);
}


sub onUpKeyEvent {
    my ($self, $gameKeyEvent) = @_;
    return $self->SUPER::onUpKeyEvent(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::onUpKeyEvent');
}


sub onEvent {
    my ($self, $eventObject) = @_;
    return $self->SUPER::onEvent(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::util::event::AllBinaryEventObject'))) && __PACKAGE__->can('SUPER::onEvent');
        ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::ForcedLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::ForcedLogUtil'))->log(($java::lang::Object::jloaded{'org::allbinary::logic::util::event::EventStrings'} // java::lang::Object::jload('org::allbinary::logic::util::event::EventStrings'))->getInstance()->{PERFORMANCE_MESSAGE}, $self);
}


sub getPlayerInputId {
    my ($self) = @_;
    return $self->SUPER::getPlayerInputId(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getPlayerInputId');
        return $self->{playerInputId};
}

use java::lang::Object ();
# lazy: use org::allbinary::game::input::event::GameKeyEvent ();
use org::allbinary::game::input::event::GameKeyEventListenerInterface ();
# lazy: use org::allbinary::logic::communication::log::ForcedLogUtil ();
# lazy: use org::allbinary::logic::communication::log::PreLogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::util::event::AllBinaryEventObject ();
# lazy: use org::allbinary::logic::util::event::EventStrings ();
# lazy: use org::allbinary::string::CommonLabels ();
# lazy: use org::allbinary::util::BasicArrayList ();
use org::allbinary::game::input::GameInput ();
# lazy: use org::allbinary::game::input::GameInputStrings ();

1;

