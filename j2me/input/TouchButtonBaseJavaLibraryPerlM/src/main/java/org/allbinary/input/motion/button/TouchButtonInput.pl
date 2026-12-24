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

package org::allbinary::input::motion::button::TouchButtonInput;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::input::Input','org::allbinary::game::input::GameKeyEventSourceInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{gameKeyEventFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::input::event::GameKeyEventFactory'} // java::lang::Object::jload('org::allbinary::game::input::event::GameKeyEventFactory'))->getInstance();
    $self->{TOUCH_BUTTON_SOURCE_ID} = $self->{gameKeyEventFactory}->{TOUCH_BUTTON_SOURCE_ID};
    $self->{gameKeyEvent} = ($org::allbinary::game::input::event::GameKeyEvent::NONE // java::lang::Object::jstatic('org::allbinary::game::input::event::GameKeyEvent', 'NONE'));
}


sub new {
    my ($class, $id, $name) = @_;
    @{$java::lang::Object::jpre{$class}}{'TOUCH_BUTTON_SOURCE_ID'} = (0); my $self = $class->SUPER::new($id, $name);
    _init_fields($self);
        # super(...) made $self above
        my $inputFactory = ($java::lang::Object::jloaded{'org::allbinary::game::input::InputFactory'} // java::lang::Object::jload('org::allbinary::game::input::InputFactory'))->getInstance();
        $inputFactory->add($self->getId(), $self);
    return $self;
}


sub update {
    my ($self, $inputToGameKeyMapping) = @_;
    return $self->SUPER::update(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::input::mapping::InputToGameKeyMapping'))) && __PACKAGE__->can('SUPER::update');
        try {
            my $gameKey = $inputToGameKeyMapping->getInstance($self->getId());
            $self->{gameKeyEvent} = $self->{gameKeyEventFactory}->getInstanceForInput($self, $gameKey);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            $self->{logUtil}->put($commonStrings->{EXCEPTION}, $self, $commonStrings->{UPDATE}, $e);
            } else { die $jexception; }}
}


sub getSourceId {
    my ($self) = @_;
    return $self->SUPER::getSourceId(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getSourceId');
        return $self->{TOUCH_BUTTON_SOURCE_ID};
}


sub getGameKeyEvent {
    my ($self) = @_;
    return $self->SUPER::getGameKeyEvent(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getGameKeyEvent');
        return $self->{gameKeyEvent};
}

use java::lang::Object ();
# lazy: use org::allbinary::game::input::GameKey ();
use org::allbinary::game::input::GameKeyEventSourceInterface ();
use org::allbinary::game::input::Input ();
# lazy: use org::allbinary::game::input::InputFactory ();
use org::allbinary::game::input::event::GameKeyEvent ();
# lazy: use org::allbinary::game::input::event::GameKeyEventFactory ();
# lazy: use org::allbinary::game::input::mapping::InputToGameKeyMapping ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::string::CommonStrings ();

1;

