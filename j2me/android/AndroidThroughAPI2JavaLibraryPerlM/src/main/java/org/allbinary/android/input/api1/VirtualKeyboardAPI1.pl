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

package org::allbinary::android::input::api1::VirtualKeyboardAPI1;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::android::input::VirtualKeyboard','org::allbinary::input::event::VirtualKeyboardEventListenerInterface';

our $MIN_API = 1;
our $MAX_API = 2;


sub new {
    my ($class, $activity) = @_;
    my $self = $class->SUPER::new();
    return $self;
}


sub onVirtualKeyboardEvent {
    my ($self, $virtualKeyboardEvent) = @_;
    return $self->SUPER::onVirtualKeyboardEvent(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::input::event::VirtualKeyboardEvent'))) && __PACKAGE__->can('SUPER::onVirtualKeyboardEvent');
        $self->SUPER::onVirtualKeyboardEvent($virtualKeyboardEvent);
}


sub onEvent {
    my ($self, $eventObject) = @_;
    return $self->SUPER::onEvent(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::util::event::AllBinaryEventObject'))) && __PACKAGE__->can('SUPER::onEvent');
        $self->SUPER::onEvent($eventObject);
}

use java::lang::Object ();
use org::allbinary::android::input::VirtualKeyboard ();
use org::allbinary::input::event::VirtualKeyboardEventListenerInterface ();
# use android::app::Activity ();
# lazy: use org::allbinary::input::event::VirtualKeyboardEvent ();
# lazy: use org::allbinary::logic::util::event::AllBinaryEventObject ();

1;

