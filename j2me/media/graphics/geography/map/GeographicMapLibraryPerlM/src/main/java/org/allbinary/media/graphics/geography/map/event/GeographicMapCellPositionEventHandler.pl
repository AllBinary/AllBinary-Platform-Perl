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

package org::allbinary::media::graphics::geography::map::event::GeographicMapCellPositionEventHandler;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::util::event::handler::BasicEventHandler';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::media::graphics::geography::map::event::GeographicMapCellPositionEventHandler'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{list} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::media::graphics::geography::map::event::GeographicMapCellPositionEventHandler::instance;
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
    return $self;
}


sub addListener {
    my ($self, $miniMapLayer) = @_;
    return $self->SUPER::addListener(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::geographic::map::MiniMapLayer'))) && __PACKAGE__->can('SUPER::addListener');
        if (!($self->{list}->contains($miniMapLayer))) {
            $self->{list}->add($miniMapLayer);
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
                my $miniMapLayer = $self->{list}->get($index);
                $miniMapLayer->onGeographicMapCellPositionEvent($eventObject);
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
sub fireRemoveEvent {
    my ($self, $eventObject) = @_;
    return $self->SUPER::fireRemoveEvent(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::util::event::AllBinaryEventObject'))) && __PACKAGE__->can('SUPER::fireRemoveEvent');
        my $list = $self->{eventListenerInterfaceList};
        for (my $index = $self->{list}->size(); (--$index < -2147483648 ? ($index = 2147483647) : $index) >= 0; ) {
            try {
                my $miniMapLayer = $self->{list}->get($index);
                $miniMapLayer->onRemoveGeographicMapCellPositionEvent($eventObject);
            } catch ($jexception) {
                $jexception = java::lang::Throwable::jwrap($jexception);
                if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, ($java::lang::Object::jloaded{'org::allbinary::logic::util::event::EventStrings'} // java::lang::Object::jload('org::allbinary::logic::util::event::EventStrings'))->getInstance()->{FIRE_EVENT}, $e);
                } else { die $jexception; }
        }
        }
        my $eventListenerInterface = undef;
        my $geographicMapCellPositionEventListenerInterface = undef;
        my $size = $list->size();
        for (my $index = 0; $index < $size; $index++) {
            try {
                $eventListenerInterface = $list->get($index);
                $geographicMapCellPositionEventListenerInterface = ($eventListenerInterface);
                $geographicMapCellPositionEventListenerInterface->onRemoveGeographicMapCellPositionEvent($eventObject);
            } catch ($jexception) {
                $jexception = java::lang::Throwable::jwrap($jexception);
                if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, ($java::lang::Object::jloaded{'org::allbinary::logic::util::event::EventStrings'} // java::lang::Object::jload('org::allbinary::logic::util::event::EventStrings'))->getInstance()->{FIRE_EVENT}, $e);
                } else { die $jexception; }
        }
        }
}


# throws Exception
sub process {
    my ($self, $eventObject, $eventListenerInterface) = @_;
    return $self->SUPER::process(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::util::event::AllBinaryEventObject')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::logic::util::event::EventListenerInterface'))) && __PACKAGE__->can('SUPER::process');
        my $geographicMapCellPositionEventListenerInterface = ($eventListenerInterface);
        $geographicMapCellPositionEventListenerInterface->onGeographicMapCellPositionEvent($eventObject);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::game::layer::geographic::map::MiniMapLayer ();
# lazy: use org::allbinary::logic::util::event::AllBinaryEventObject ();
# lazy: use org::allbinary::logic::util::event::EventListenerInterface ();
# lazy: use org::allbinary::logic::util::event::EventStrings ();
use org::allbinary::logic::util::event::handler::BasicEventHandler ();

1;

