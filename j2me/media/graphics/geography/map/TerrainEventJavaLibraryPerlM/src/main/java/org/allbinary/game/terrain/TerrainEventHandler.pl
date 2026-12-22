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

package org::allbinary::game::terrain::TerrainEventHandler;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::util::event::handler::BasicEventHandler';

tie our $hashtable, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->{NULL_TABLE} };

sub _init_fields {
    my ($self) = @_;
    $self->{list} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
}


sub init {
    my ($class) = @_;
        $org::allbinary::game::terrain::TerrainEventHandler::hashtable = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashtable();
}


sub getInstance {
    my ($class, $anyType) = @_;
        my $eventHandlerCanBeNull = $org::allbinary::game::terrain::TerrainEventHandler::hashtable->get($anyType);
        if (!defined($eventHandlerCanBeNull)) {
            $eventHandlerCanBeNull = 'org::allbinary::game::terrain::TerrainEventHandler'->new();
            $org::allbinary::game::terrain::TerrainEventHandler::hashtable->put($anyType, $eventHandlerCanBeNull);
        }
        return $eventHandlerCanBeNull;
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
    return $self;
}


sub addListener {
    my ($self, $terrainEventListener) = @_;
    return $self->SUPER::addListener(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::addListener');
        if (!($self->{list}->contains($terrainEventListener))) {
            $self->{list}->add($terrainEventListener);
        }
}


sub removeAllListeners {
    my ($self) = @_;
    return $self->SUPER::removeAllListeners(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::removeAllListeners');
        $self->{list}->clear();
        $self->SUPER::removeAllListeners();
}


sub removeListener {
    my ($self, $eventListenerInterface) = @_;
    return $self->SUPER::removeListener(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::util::event::EventListenerInterface'))) && __PACKAGE__->can('SUPER::removeListener');
        $self->{list}->remove($eventListenerInterface);
        $self->SUPER::removeListener($eventListenerInterface);
}


# throws Exception
sub fireEvent {
    my ($self, $eventObject) = @_;
    return $self->SUPER::fireEvent(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::util::event::AllBinaryEventObject'))) && __PACKAGE__->can('SUPER::fireEvent');
        for (my $index = $self->{list}->size(); (--$index < -2147483648 ? ($index = 2147483647) : $index) >= 0; ) {
            try {
                my $terrainEventListener = $self->{list}->get($index);
                $terrainEventListener->onTerrainEvent($eventObject);
            } catch ($jexception) {
                $jexception = java::lang::Throwable::jwrap($jexception);
                if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, ($java::lang::Object::jloaded{'org::allbinary::logic::util::event::EventStrings'} // java::lang::Object::jload('org::allbinary::logic::util::event::EventStrings'))->getInstance()->{FIRE_EVENT}, $e);
                } else { die $jexception; }
        }
        }
        $self->SUPER::fireEvent($eventObject);
}


# throws Exception
sub process {
    my ($self, $eventObject, $eventListenerInterface) = @_;
    return $self->SUPER::process(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::util::event::AllBinaryEventObject')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::logic::util::event::EventListenerInterface'))) && __PACKAGE__->can('SUPER::process');
        my $terrainEventListenerInterface = $eventListenerInterface;
        $terrainEventListenerInterface->onTerrainEvent($eventObject);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::util::event::AllBinaryEventObject ();
# lazy: use org::allbinary::logic::util::event::EventListenerInterface ();
# lazy: use org::allbinary::logic::util::event::EventStrings ();
use org::allbinary::logic::util::event::handler::BasicEventHandler ();
# lazy: use org::allbinary::util::ABHashtable ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();

1;

