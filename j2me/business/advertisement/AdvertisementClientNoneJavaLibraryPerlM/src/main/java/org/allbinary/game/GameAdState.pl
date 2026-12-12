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

package org::allbinary::game::GameAdState;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::business::advertisement::GameAdStateBase','org::allbinary::input::event::VirtualKeyboardEventListenerInterface';



sub new {
    my ($class, $adConfiguration) = @_;
    my $self = $class->SUPER::new($adConfiguration);
        # super(...) made $self above
        ($java::lang::Object::jloaded{'org::allbinary::input::event::VirtualKeyboardEventHandler'} // java::lang::Object::jload('org::allbinary::input::event::VirtualKeyboardEventHandler'))->getInstance()->addListenerInterface($self);
    return $self;
}


# throws Exception
sub onVirtualKeyboardEvent {
    my ($self, $virtualKeyboardEvent) = @_;
    return $self->SUPER::onVirtualKeyboardEvent(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::input::event::VirtualKeyboardEvent'))) && __PACKAGE__->can('SUPER::onVirtualKeyboardEvent');
}


sub onEvent {
    my ($self, $eventObject) = @_;
    return $self->SUPER::onEvent(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::util::event::AllBinaryEventObject'))) && __PACKAGE__->can('SUPER::onEvent');
        $self->SUPER::onEvent($eventObject);
}

use java::lang::Object ();
use org::allbinary::business::advertisement::GameAdStateBase ();
# lazy: use org::allbinary::business::advertisement::AdConfiguration ();
# lazy: use org::allbinary::input::event::VirtualKeyboardEvent ();
# lazy: use org::allbinary::input::event::VirtualKeyboardEventHandler ();
use org::allbinary::input::event::VirtualKeyboardEventListenerInterface ();
# lazy: use org::allbinary::logic::util::event::AllBinaryEventObject ();

1;

