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

package org::allbinary::layer::event::LayerManagerEventHandler;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::util::event::handler::BasicEventHandler';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::layer::event::LayerManagerEventHandler'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{list} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    $self->{CREATE} = "Create";
    $self->{DELETE} = "Delete";
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::layer::event::LayerManagerEventHandler::instance;
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
    return $self;
}


sub addListener {
    my ($self, $layerManagerEventListener) = @_;
    return $self->SUPER::addListener(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::addListener');
        if (!($self->{list}->contains($layerManagerEventListener))) {
            $self->{list}->add($layerManagerEventListener);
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
                my $layerManagerEventListener = $self->{list}->{objectArray}->[$index];
                $layerManagerEventListener->onCreateLayerManagerEvent($eventObject);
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
sub fireDeleteEvent {
    my ($self, $eventObject) = @_;
    return $self->SUPER::fireDeleteEvent(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::util::event::AllBinaryEventObject'))) && __PACKAGE__->can('SUPER::fireDeleteEvent');
        for (my $index = $self->{list}->size(); (--$index < -2147483648 ? ($index = 2147483647) : $index) >= 0; ) {
            try {
                my $layerManagerEventListener = $self->{list}->{objectArray}->[$index];
                $layerManagerEventListener->onDeleteLayerManagerEvent($eventObject);
            } catch ($jexception) {
                $jexception = java::lang::Throwable::jwrap($jexception);
                if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, ($java::lang::Object::jloaded{'org::allbinary::logic::util::event::EventStrings'} // java::lang::Object::jload('org::allbinary::logic::util::event::EventStrings'))->getInstance()->{FIRE_EVENT}, $e);
                } else { die $jexception; }
        }
        }
        my $eventListenerInterfaceList = $self->{eventListenerInterfaceList};
        my $eventListenerInterface = undef;
        my $layerManagerEventListenerInterface = undef;
        my $listenerIndex = 0;
        while ($listenerIndex < $eventListenerInterfaceList->size()) {
            try {
                $eventListenerInterface = $eventListenerInterfaceList->{objectArray}->[$listenerIndex];
                $layerManagerEventListenerInterface = ($eventListenerInterface);
                $layerManagerEventListenerInterface->onDeleteLayerManagerEvent($eventObject);
            } catch ($jexception) {
                $jexception = java::lang::Throwable::jwrap($jexception);
                if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, ($java::lang::Object::jloaded{'org::allbinary::logic::util::event::EventStrings'} // java::lang::Object::jload('org::allbinary::logic::util::event::EventStrings'))->getInstance()->{FIRE_EVENT}, $e);
                } else { die $jexception; }
        }
            (++$listenerIndex > 2147483647 && ($listenerIndex = -2147483648));
        }
}


# throws Exception
sub process {
    my ($self, $eventObject, $eventListenerInterface) = @_;
    return $self->SUPER::process(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::util::event::AllBinaryEventObject')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::logic::util::event::EventListenerInterface'))) && __PACKAGE__->can('SUPER::process');
        my $layerManagerEventListenerInterface = ($eventListenerInterface);
        $layerManagerEventListenerInterface->onCreateLayerManagerEvent($eventObject);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::logic::util::event::AllBinaryEventObject ();
# lazy: use org::allbinary::logic::util::event::EventListenerInterface ();
# lazy: use org::allbinary::logic::util::event::EventStrings ();
use org::allbinary::logic::util::event::handler::BasicEventHandler ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();

1;

