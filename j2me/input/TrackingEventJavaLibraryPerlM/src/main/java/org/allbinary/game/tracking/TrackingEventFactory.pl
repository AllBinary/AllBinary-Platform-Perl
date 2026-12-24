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

package org::allbinary::game::tracking::TrackingEventFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::logic::util::event::AllBinaryEventObjectFactoryInterface';



sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


sub getInstance {
    my ($self) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::game::tracking::TrackingEvent'} // java::lang::Object::jload('org::allbinary::game::tracking::TrackingEvent'))->new(($java::lang::Object::jloaded{'org::allbinary::game::tracking::TrackingEventHandler'} // java::lang::Object::jload('org::allbinary::game::tracking::TrackingEventHandler'))->getInstance());
}

use java::lang::Object ();
# lazy: use org::allbinary::logic::util::event::AllBinaryEventObject ();
use org::allbinary::logic::util::event::AllBinaryEventObjectFactoryInterface ();
# lazy: use org::allbinary::game::tracking::TrackingEvent ();
# lazy: use org::allbinary::game::tracking::TrackingEventHandler ();

1;

