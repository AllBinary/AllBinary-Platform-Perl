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

package org::allbinary::game::input::event::DownGameKeyEventHandler;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::input::event::DownGameKeyEventHandlerBase';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::game::input::event::DownGameKeyEventHandler'->new() };
tie our $instanceArray, 'java::lang::LazyStatic', sub { ['org::allbinary::game::input::event::DownGameKeyEventHandlerBase'->new(), 'org::allbinary::game::input::event::DownGameKeyEventHandlerBase'->new(), 'org::allbinary::game::input::event::DownGameKeyEventHandlerBase'->new(), 'org::allbinary::game::input::event::DownGameKeyEventHandlerBase'->new(), 'org::allbinary::game::input::event::DownGameKeyEventHandlerBase'->new(), 'org::allbinary::game::input::event::DownGameKeyEventHandlerBase'->new()] };

sub _init_fields {
    my ($self) = @_;
    $self->{playerInputIdFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::input::LocalPlayerInputIdFactory'} // java::lang::Object::jload('org::allbinary::game::input::LocalPlayerInputIdFactory'))->getInstance();
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::input::event::DownGameKeyEventHandler::instance;
}


sub getInstanceForDevice {
    my ($self, $deviceId) = @_;
    return $self->SUPER::getInstanceForDevice(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getInstanceForDevice');
        my $playerInputId = $self->{playerInputIdFactory}->getPlayerForDevice($deviceId);
        return $org::allbinary::game::input::event::DownGameKeyEventHandler::instanceArray->[$playerInputId];
}


sub getInstanceForPlayer {
    my ($self, $playerInputId) = @_;
    return $self->SUPER::getInstanceForPlayer(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getInstanceForPlayer');
        return $org::allbinary::game::input::event::DownGameKeyEventHandler::instanceArray->[$playerInputId];
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
    return $self;
}


sub removeAllListeners {
    my ($self) = @_;
    return $self->SUPER::removeAllListeners(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::removeAllListeners');
        $self->SUPER::removeAllListeners();
        for (my $index = ((((scalar(@{$org::allbinary::game::input::event::DownGameKeyEventHandler::instanceArray}) - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
            $org::allbinary::game::input::event::DownGameKeyEventHandler::instanceArray->[$index]->removeAllListeners();
        }
}


sub removeListenerSingleThreaded {
    my ($self, $eventListenerInterface) = @_;
    return $self->SUPER::removeListenerSingleThreaded(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::util::event::EventListenerInterface'))) && __PACKAGE__->can('SUPER::removeListenerSingleThreaded');
        $self->SUPER::removeListenerSingleThreaded($eventListenerInterface);
        for (my $index = ((((scalar(@{$org::allbinary::game::input::event::DownGameKeyEventHandler::instanceArray}) - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
            $org::allbinary::game::input::event::DownGameKeyEventHandler::instanceArray->[$index]->removeListenerSingleThreaded($eventListenerInterface);
        }
}


sub removeListener {
    my ($self, $eventListenerInterface) = @_;
    return $self->SUPER::removeListener(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::util::event::EventListenerInterface'))) && __PACKAGE__->can('SUPER::removeListener');
        $self->SUPER::removeListener($eventListenerInterface);
        for (my $index = ((((scalar(@{$org::allbinary::game::input::event::DownGameKeyEventHandler::instanceArray}) - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
            $org::allbinary::game::input::event::DownGameKeyEventHandler::instanceArray->[$index]->removeListener($eventListenerInterface);
        }
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::game::input::LocalPlayerInputIdFactory ();
# lazy: use org::allbinary::logic::util::event::EventListenerInterface ();
use org::allbinary::game::input::event::DownGameKeyEventHandlerBase ();

1;

