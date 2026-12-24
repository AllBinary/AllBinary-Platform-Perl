# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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

package org::allbinary::logic::util::event::NullEventListener;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::logic::util::event::EventListenerInterface';

tie our $NULL_EVENT_LISTENER, 'java::lang::LazyStatic', sub { 'org::allbinary::logic::util::event::NullEventListener'->new() };

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


sub onEvent {
    my ($self, $eventObject) = @_;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use org::allbinary::logic::util::event::EventListenerInterface ();

1;

