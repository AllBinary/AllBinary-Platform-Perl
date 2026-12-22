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

package org::allbinary::input::event::VirtualKeyboardEventHandler;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use Time::HiRes ();
use parent -norequire,'org::allbinary::logic::util::event::handler::BasicEventHandler';

tie our $gameKeyEventHandler, 'java::lang::LazyStatic', sub { 'org::allbinary::input::event::VirtualKeyboardEventHandler'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{SHOW_EVENT} = ($java::lang::Object::jloaded{'org::allbinary::input::event::VirtualKeyboardEvent'} // java::lang::Object::jload('org::allbinary::input::event::VirtualKeyboardEvent'))->new(($java::lang::Object::jloaded{'org::allbinary::logic::java::bool::BooleanFactory'} // java::lang::Object::jload('org::allbinary::logic::java::bool::BooleanFactory'))->getInstance()->{TRUE});
    $self->{HIDE_EVENT} = ($java::lang::Object::jloaded{'org::allbinary::input::event::VirtualKeyboardEvent'} // java::lang::Object::jload('org::allbinary::input::event::VirtualKeyboardEvent'))->new(($java::lang::Object::jloaded{'org::allbinary::logic::java::bool::BooleanFactory'} // java::lang::Object::jload('org::allbinary::logic::java::bool::BooleanFactory'))->getInstance()->{FALSE});
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::input::event::VirtualKeyboardEventHandler::gameKeyEventHandler;
}


# throws Exception
sub process {
    my ($self, $eventObject, $eventListenerInterface) = @_;
    return $self->SUPER::process(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::util::event::AllBinaryEventObject')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::logic::util::event::EventListenerInterface'))) && __PACKAGE__->can('SUPER::process');
        my $virtualKeyboardEventListenerInterface = $eventListenerInterface;
        $virtualKeyboardEventListenerInterface->onVirtualKeyboardEvent($eventObject);
}


sub open {
    my ($self) = @_;
    return $self->SUPER::open(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::open');
        try {
            'java::lang::Thread'->sleep(120);
            $self->fireEvent($self->{SHOW_EVENT});
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "open", $e);
            } else { die $jexception; }}
}


# throws Exception
sub close {
    my ($self) = @_;
    return $self->SUPER::close(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::close');
        try {
            'java::lang::Thread'->sleep(120);
            $self->fireEvent($self->{HIDE_EVENT});
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{CLOSE}, $e);
            } else { die $jexception; }}
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::logic::java::bool::BooleanFactory ();
# lazy: use org::allbinary::logic::util::event::AllBinaryEventObject ();
# lazy: use org::allbinary::logic::util::event::EventListenerInterface ();
use org::allbinary::logic::util::event::handler::BasicEventHandler ();
# lazy: use org::allbinary::input::event::VirtualKeyboardEvent ();
use java::lang::Thread ();

1;

