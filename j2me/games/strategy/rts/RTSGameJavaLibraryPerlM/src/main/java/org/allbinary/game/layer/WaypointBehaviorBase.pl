# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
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

package org::allbinary::game::layer::WaypointBehaviorBase;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::game::tick::TickableInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{ownedWaypointList} = undef unless exists $self->{ownedWaypointList};
    $self->{waypointOverridesAttacking} = 1;
    $self->{waypoint} = ($org::allbinary::game::layer::waypoint::WaypointBase::NULL_WAYPOINT_BASE // java::lang::Object::jstatic('org::allbinary::game::layer::waypoint::WaypointBase', 'NULL_WAYPOINT_BASE'));
    $self->{steeringVisitorList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{ownedWaypointList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListS'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListS'))->new(1);
    return $self;
}


sub getName {
    my ($self) = @_;
        return ref($self);
}


sub isRunning {
    my ($self) = @_;
        return 0;
}


# throws Exception
sub processTick {
    my ($self, $allBinaryLayerManager) = @_;
}


sub getOwnedWaypointList {
    my ($self) = @_;
        return $self->{ownedWaypointList};
}


sub getWaypoint {
    my ($self) = @_;
        return $self->{waypoint};
}


sub setWaypoint {
    my ($self, $waypoint) = @_;
        $self->{waypoint} = $waypoint;
}


sub getSteeringVisitorList {
    my ($self) = @_;
        return $self->{steeringVisitorList};
}


sub getMovementLogicAsString {
    my ($self) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub isWaypointListEmptyOrOnlyTargets {
    my ($self) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub isInSensorRange {
    my ($self, $layerInterface, $targetDistance) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub getCurrentTargetLayerInterface {
    my ($self) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub getCurrentTargetingStateString {
    my ($self) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub isTrackingWaypoint {
    my ($self) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub getCurrentPathGeographicMapCellPosition {
    my ($self) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub getCurrentGeographicMapCellHistory {
    my ($self) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub isWaypointOverridesAttacking {
    my ($self) = @_;
        return $self->{waypointOverridesAttacking};
}


sub getNextUnvisitedPathGeographicMapCellPosition {
    my ($self) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub needToMove {
    my ($self) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub setWaypointPathsList {
    my ($self, $waypointPathsList) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub getWaypointPathsList {
    my ($self) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


# throws Exception
sub setTarget {
    my ($self, $layerInterface) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


# throws Exception
sub setTargetWithDistance {
    my ($self, $layerInterface, $anotherTargetDistance) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


# throws Exception
sub clearTarget {
    my ($self) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


# throws Exception
sub updatePathOnTargetMove {
    my ($self, $reason) = @_;
}

use java::lang::Object ();
# lazy: use org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer ();
use org::allbinary::game::layer::waypoint::WaypointBase ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
use org::allbinary::game::tick::TickableInterface ();
# lazy: use org::allbinary::layer::AllBinaryLayerManager ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellHistory ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellPosition ();
# lazy: use org::allbinary::util::BasicArrayListS ();

1;

