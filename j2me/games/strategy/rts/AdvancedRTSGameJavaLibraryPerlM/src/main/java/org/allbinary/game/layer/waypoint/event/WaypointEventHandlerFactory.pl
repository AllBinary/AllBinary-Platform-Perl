# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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

package org::allbinary::game::layer::waypoint::event::WaypointEventHandlerFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $eventHandlerArray, 'java::lang::LazyStatic', sub { [($java::lang::Object::jloaded{'org::allbinary::game::layer::waypoint::event::WaypointEventHandler'} // java::lang::Object::jload('org::allbinary::game::layer::waypoint::event::WaypointEventHandler'))->new(), ($java::lang::Object::jloaded{'org::allbinary::game::layer::waypoint::event::WaypointEventHandler'} // java::lang::Object::jload('org::allbinary::game::layer::waypoint::event::WaypointEventHandler'))->new(), ($java::lang::Object::jloaded{'org::allbinary::game::layer::waypoint::event::WaypointEventHandler'} // java::lang::Object::jload('org::allbinary::game::layer::waypoint::event::WaypointEventHandler'))->new(), ($java::lang::Object::jloaded{'org::allbinary::game::layer::waypoint::event::WaypointEventHandler'} // java::lang::Object::jload('org::allbinary::game::layer::waypoint::event::WaypointEventHandler'))->new(), ($java::lang::Object::jloaded{'org::allbinary::game::layer::waypoint::event::WaypointEventHandler'} // java::lang::Object::jload('org::allbinary::game::layer::waypoint::event::WaypointEventHandler'))->new(), ($java::lang::Object::jloaded{'org::allbinary::game::layer::waypoint::event::WaypointEventHandler'} // java::lang::Object::jload('org::allbinary::game::layer::waypoint::event::WaypointEventHandler'))->new(), ($java::lang::Object::jloaded{'org::allbinary::game::layer::waypoint::event::WaypointEventHandler'} // java::lang::Object::jload('org::allbinary::game::layer::waypoint::event::WaypointEventHandler'))->new(), ($java::lang::Object::jloaded{'org::allbinary::game::layer::waypoint::event::WaypointEventHandler'} // java::lang::Object::jload('org::allbinary::game::layer::waypoint::event::WaypointEventHandler'))->new(), ($java::lang::Object::jloaded{'org::allbinary::game::layer::waypoint::event::WaypointEventHandler'} // java::lang::Object::jload('org::allbinary::game::layer::waypoint::event::WaypointEventHandler'))->new(), ($java::lang::Object::jloaded{'org::allbinary::game::layer::waypoint::event::WaypointEventHandler'} // java::lang::Object::jload('org::allbinary::game::layer::waypoint::event::WaypointEventHandler'))->new()] };

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


sub getInstance {
    my ($class, $groupInterface) = @_;
        my $groupId = $groupInterface->getGroupId();
        return $org::allbinary::game::layer::waypoint::event::WaypointEventHandlerFactory::eventHandlerArray->[$groupId];
}


sub removeAll {
    my ($class) = @_;
        for (my $index = ((((scalar(@{$org::allbinary::game::layer::waypoint::event::WaypointEventHandlerFactory::eventHandlerArray}) - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
            $org::allbinary::game::layer::waypoint::event::WaypointEventHandlerFactory::eventHandlerArray->[$index]->removeAllListeners();
        }
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::game::identification::Group ();
# lazy: use org::allbinary::game::layer::waypoint::event::WaypointEventHandler ();

1;

