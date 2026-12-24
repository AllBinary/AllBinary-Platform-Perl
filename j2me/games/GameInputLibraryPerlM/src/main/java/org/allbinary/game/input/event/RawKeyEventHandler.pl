# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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

package org::allbinary::game::input::event::RawKeyEventHandler;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::game::input::event::RawKeyEventHandler'->new() };
our $TOTAL_LISTENERS = "Total Listeners: ";
our $LISTENER_LABEL = " Listener: ";

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{eventListenerInterfaceList} = undef unless exists $self->{eventListenerInterfaceList};
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::input::event::RawKeyEventHandler::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{eventListenerInterfaceList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    return $self;
}


sub removeAllListeners {
    my ($self) = @_;
        $self->{eventListenerInterfaceList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
}


sub addListeners {
    my ($self, $vector) = @_;
        my $eventListenerInterface = undef;
        my $size = $vector->size();
        for (my $index = 0; $index < $size; $index++) {
            $eventListenerInterface = $vector->get($index);
            $self->addListener($eventListenerInterface);
        }
}


sub addListenerSingleThreaded {
    my ($self, $eventListenerInterface) = @_;
        if (!($self->{eventListenerInterfaceList}->contains($eventListenerInterface))) {
            $self->{eventListenerInterfaceList}->add($eventListenerInterface);
        }
}


sub addListener {
    my ($self, $eventListenerInterface) = @_;
        if (!($self->{eventListenerInterfaceList}->contains($eventListenerInterface))) {
            $self->{eventListenerInterfaceList}->add($eventListenerInterface);
        }
}


sub removeListenerSingleThreaded {
    my ($self, $eventListenerInterface) = @_;
        $self->{eventListenerInterfaceList}->remove($eventListenerInterface);
}


sub removeListener {
    my ($self, $eventListenerInterface) = @_;
        $self->{eventListenerInterfaceList}->remove($eventListenerInterface);
}


# throws Exception
sub fireEvent {
    my ($self, $keyCode, $deviceId, $repeated) = @_;
        my $eventListenerInterface = undef;
        my $index = 0;
        while ($index < $self->{eventListenerInterfaceList}->size()) {
            try {
                $eventListenerInterface = $self->{eventListenerInterfaceList}->get($index);
                $self->process($keyCode, $deviceId, $repeated, $eventListenerInterface);
            } catch ($jexception) {
                $jexception = java::lang::Throwable::jwrap($jexception);
                if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
                my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
                $self->{logUtil}->put($commonStrings->{EXCEPTION}, $self, ($java::lang::Object::jloaded{'org::allbinary::logic::util::event::EventStrings'} // java::lang::Object::jload('org::allbinary::logic::util::event::EventStrings'))->getInstance()->{FIRE_EVENT}, $e);
                } else { die $jexception; }
        }
            (++$index > 2147483647 && ($index = -2147483648));
        }
}


# throws Exception
sub process {
    my ($self, $keyCode, $deviceId, $repeated, $eventListenerInterface) = @_;
        $eventListenerInterface->onEventRaw($keyCode, $deviceId, $repeated);
}


sub getEventListenerInterfaceListP {
    my ($self) = @_;
        return $self->{eventListenerInterfaceList};
}


sub toString {
    my ($self) = @_;
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append($org::allbinary::game::input::event::RawKeyEventHandler::TOTAL_LISTENERS);
        $stringBuffer->appendint($self->{eventListenerInterfaceList}->size());
        my $eventListenerInterface = undef;
        my $index = 0;
        while ($index < $self->{eventListenerInterfaceList}->size()) {
            try {
                $eventListenerInterface = $self->{eventListenerInterfaceList}->get($index);
                $stringBuffer->append($org::allbinary::game::input::event::RawKeyEventHandler::LISTENER_LABEL);
                $stringBuffer->append(java::lang::Object::jstring($eventListenerInterface));
            } catch ($jexception) {
                $jexception = java::lang::Throwable::jwrap($jexception);
                if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
                my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
                $self->{logUtil}->put($commonStrings->{EXCEPTION}, $self, $commonStrings->{TOSTRING}, $e);
                } else { die $jexception; }
        }
            (++$index > 2147483647 && ($index = -2147483648));
        }
        return java::lang::Object::jstring($stringBuffer);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::util::event::EventStrings ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();

1;

