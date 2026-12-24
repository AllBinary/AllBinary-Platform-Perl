# 
# AllBinary Open License Version 1 
# Copyright (c) 2002 AllBinary 
#  
# By agreeing to this license you and any business entity you represent are 
# legally bound to the AllBinary Open License Version 1 legal agreement. 
#  
# You may obtain the AllBinary Open License Version 1 legal agreement from 
# AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
#  
# Created By: Travis Berthelot  
# Generated Code Do Not Modify

package org::allbinary::game::layer::AdvancedRTSLayerUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::game::layer::AdvancedRTSLayerUtil'->new() };

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::layer::AdvancedRTSLayerUtil::instance;
}


sub createFakeRTSLayerHashtable {
    my ($self, $baseRaceTrackGeographicMap) = @_;
        my $hashtable = ($java::lang::Object::jloaded{'org::allbinary::game::layer::RTSLayerUtil'} // java::lang::Object::jload('org::allbinary::game::layer::RTSLayerUtil'))->getInstance()->createFakeRTSLayerHashtable($baseRaceTrackGeographicMap);
        $hashtable->put(($org::allbinary::game::layer::waypoint::WorkWaypoint::ID // java::lang::Object::jstatic('org::allbinary::game::layer::waypoint::WorkWaypoint', 'ID')), ($java::lang::Object::jloaded{'org::allbinary::logic::math::SmallIntegerSingletonFactory'} // java::lang::Object::jload('org::allbinary::logic::math::SmallIntegerSingletonFactory'))->getInstance()->getAt(50));
        return $hashtable;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use org::allbinary::game::layer::waypoint::WorkWaypoint ();
# lazy: use org::allbinary::logic::math::SmallIntegerSingletonFactory ();
# lazy: use org::allbinary::media::graphics::geography::map::racetrack::BaseRaceTrackGeographicMap ();
# lazy: use org::allbinary::util::ABHashtable ();
# lazy: use org::allbinary::game::layer::RTSLayerUtil ();

1;

