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

package org::allbinary::game::input::event::DownKeyEventHandlerBase;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::util::event::handler::BasicEventHandler';

our $TOTAL_LISTENERS = " Total PlayerGameInput Listeners: ";
our $LISTENER_LABEL = " PlayerGameInput Listener: ";

sub _init_fields {
    my ($self) = @_;
    $self->{list} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
    return $self;
}


sub addListener {
    my ($self, $playerGameInput) = @_;
    return $self->SUPER::addListener(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::input::PlayerGameInput'))) && __PACKAGE__->can('SUPER::addListener');
        if (!($self->{list}->contains($playerGameInput))) {
            $self->{list}->add($playerGameInput);
        }
}


sub removeAllListeners {
    my ($self) = @_;
    return $self->SUPER::removeAllListeners(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::removeAllListeners');
        $self->{list}->clear();
        $self->SUPER::removeAllListeners();
}


sub removeListenerSingleThreaded {
    my ($self, $eventListenerInterface) = @_;
    return $self->SUPER::removeListenerSingleThreaded(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::util::event::EventListenerInterface'))) && __PACKAGE__->can('SUPER::removeListenerSingleThreaded');
        $self->{list}->remove($eventListenerInterface);
        $self->SUPER::removeListenerSingleThreaded($eventListenerInterface);
}


sub removeListener {
    my ($self, $eventListenerInterface) = @_;
    return $self->SUPER::removeListener(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::util::event::EventListenerInterface'))) && __PACKAGE__->can('SUPER::removeListener');
        $self->{list}->remove($eventListenerInterface);
        $self->SUPER::removeListener($eventListenerInterface);
}


# throws Exception
sub fireEventI {
    my ($self, $eventObject) = @_;
    return $self->SUPER::fireEventI(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::fireEventI');
        for (my $index = $self->{list}->size(); (--$index < -2147483648 ? ($index = 2147483647) : $index) >= 0; ) {
            try {
                my $playerGameInput = $self->{list}->{objectArray}->[$index];
                $playerGameInput->onDownKey($eventObject);
            } catch ($jexception) {
                $jexception = java::lang::Throwable::jwrap($jexception);
                if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, ($java::lang::Object::jloaded{'org::allbinary::logic::util::event::EventStrings'} // java::lang::Object::jload('org::allbinary::logic::util::event::EventStrings'))->getInstance()->{FIRE_EVENT}, $e);
                } else { die $jexception; }
        }
        }
        my $index = 0;
        my $eventListenerInterface = undef;
        while ($index < $self->{eventListenerInterfaceList}->size()) {
            try {
                $eventListenerInterface = $self->{eventListenerInterfaceList}->get($index);
                $self->processI($eventObject, $eventListenerInterface);
            } catch ($jexception) {
                $jexception = java::lang::Throwable::jwrap($jexception);
                if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, ($java::lang::Object::jloaded{'org::allbinary::logic::util::event::EventStrings'} // java::lang::Object::jload('org::allbinary::logic::util::event::EventStrings'))->getInstance()->{FIRE_EVENT}, $e);
                } else { die $jexception; }
        }
            (++$index > 2147483647 && ($index = -2147483648));
        }
}


# throws Exception
sub fireEventForGameKeyEvent {
    my ($self, $eventObject) = @_;
    return $self->SUPER::fireEventForGameKeyEvent(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::fireEventForGameKeyEvent');
        my $size = $self->{list}->size();
        for (my $index = $size; (--$index < -2147483648 ? ($index = 2147483647) : $index) >= 0; ) {
            try {
                my $playerGameInput = $self->{list}->{objectArray}->[$index];
                $playerGameInput->onDownKeyEvent($eventObject);
            } catch ($jexception) {
                $jexception = java::lang::Throwable::jwrap($jexception);
                if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, ($java::lang::Object::jloaded{'org::allbinary::logic::util::event::EventStrings'} // java::lang::Object::jload('org::allbinary::logic::util::event::EventStrings'))->getInstance()->{FIRE_EVENT}, $e);
                } else { die $jexception; }
        }
        }
        my $index = 0;
        my $eventListenerInterface = undef;
        while ($index < $self->{eventListenerInterfaceList}->size()) {
            try {
                $eventListenerInterface = $self->{eventListenerInterfaceList}->get($index);
                $self->processEvent($eventObject, $eventListenerInterface);
            } catch ($jexception) {
                $jexception = java::lang::Throwable::jwrap($jexception);
                if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, ($java::lang::Object::jloaded{'org::allbinary::logic::util::event::EventStrings'} // java::lang::Object::jload('org::allbinary::logic::util::event::EventStrings'))->getInstance()->{FIRE_EVENT}, $e);
                } else { die $jexception; }
        }
            (++$index > 2147483647 && ($index = -2147483648));
        }
}


# throws Exception
sub processI {
    my ($self, $eventObject, $eventListenerInterface) = @_;
    return $self->SUPER::processI(@_[1..$#_]) if (@_ != 3 || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::logic::util::event::EventListenerInterface'))) && __PACKAGE__->can('SUPER::processI');
        my $downKeyEventListenerInterface = $eventListenerInterface;
        $downKeyEventListenerInterface->onDownKey($eventObject);
}


# throws Exception
sub processEvent {
    my ($self, $eventObject, $eventListenerInterface) = @_;
    return $self->SUPER::processEvent(@_[1..$#_]) if (@_ != 3 || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::logic::util::event::EventListenerInterface'))) && __PACKAGE__->can('SUPER::processEvent');
        my $downKeyEventListenerInterface = $eventListenerInterface;
        $downKeyEventListenerInterface->onDownKeyEvent($eventObject);
}


sub toString {
    my ($self) = @_;
    return $self->SUPER::toString(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toString');
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append($self->SUPER::toString());
        $stringBuffer->append($org::allbinary::game::input::event::DownKeyEventHandlerBase::TOTAL_LISTENERS);
        $stringBuffer->appendint($self->{list}->size());
        my $eventListenerInterface = undef;
        for (my $index = 0; $index < $self->{list}->size(); $index++) {
            try {
                $eventListenerInterface = $self->{list}->get($index);
                $stringBuffer->append($org::allbinary::game::input::event::DownKeyEventHandlerBase::LISTENER_LABEL);
                $stringBuffer->append(java::lang::Object::jstring($eventListenerInterface));
            } catch ($jexception) {
                $jexception = java::lang::Throwable::jwrap($jexception);
                if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{TOSTRING}, $e);
                } else { die $jexception; }
        }
        }
        return java::lang::Object::jstring($stringBuffer);
}

use java::lang::Object ();
# lazy: use org::allbinary::game::input::PlayerGameInput ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::util::event::EventListenerInterface ();
# lazy: use org::allbinary::logic::util::event::EventStrings ();
use org::allbinary::logic::util::event::handler::BasicEventHandler ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();

1;

