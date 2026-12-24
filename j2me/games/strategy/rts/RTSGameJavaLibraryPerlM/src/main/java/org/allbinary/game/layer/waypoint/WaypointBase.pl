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

package org::allbinary::game::layer::waypoint::WaypointBase;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::logic::util::event::EventListenerInterface';

tie our $NULL_WAYPOINT_BASE, 'java::lang::LazyStatic', sub { 'org::allbinary::game::layer::waypoint::WaypointBase'->new(($java::lang::Object::jloaded{'org::allbinary::media::audio::NoSound'} // java::lang::Object::jload('org::allbinary::media::audio::NoSound'))->getInstance()) };

sub _init_fields {
    my ($self) = @_;
    $self->{connectedWaypointList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    $self->{sound} = undef unless exists $self->{sound};
    $self->{allBinaryGameLayerManagerP} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::AllBinaryGameLayerManager'} // java::lang::Object::jload('org::allbinary::game::layer::AllBinaryGameLayerManager'))->getNullInstance();
}


sub new {
    my ($class, $sound) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{sound} = $sound;
    return $self;
}


sub getSound {
    my ($self) = @_;
        return $self->{sound};
}


# throws Exception
sub setAllBinaryGameLayerManager {
    my ($self, $allBinaryGameLayerManager) = @_;
        $self->{allBinaryGameLayerManagerP} = $allBinaryGameLayerManager;
}


sub getConnectedWaypointList {
    my ($self) = @_;
        return $self->{connectedWaypointList};
}


sub onEvent {
    my ($self, $eventObject) = @_;
        ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::ForcedLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::ForcedLogUtil'))->log(($java::lang::Object::jloaded{'org::allbinary::logic::util::event::EventStrings'} // java::lang::Object::jload('org::allbinary::logic::util::event::EventStrings'))->getInstance()->{PERFORMANCE_MESSAGE}, $self);
}


# throws Exception
sub getPathFindingInfo {
    my ($self, $geographicMapCellPosition) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


# throws Exception
sub getPathsList {
    my ($self, $geographicMapCellPosition, $pathFindingInfo, $multipassState) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


# throws Exception
sub getPathsListRunnable {
    my ($self, $geographicMapCellPosition) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


# throws Exception
sub getPathsListFromCacheOnly {
    my ($self, $geographicMapCellPosition) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


# throws Exception
sub visit {
    my ($self, $unitLayer) = @_;
}


sub reset {
    my ($self) = @_;
}


sub getType {
    my ($self) = @_;
        return 0;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::game::layer::AllBinaryGameLayerManager ();
# lazy: use org::allbinary::game::layer::PathFindingLayerInterface ();
# lazy: use org::allbinary::logic::communication::log::ForcedLogUtil ();
# lazy: use org::allbinary::logic::util::event::AllBinaryEventObject ();
use org::allbinary::logic::util::event::EventListenerInterface ();
# lazy: use org::allbinary::logic::util::event::EventStrings ();
# lazy: use org::allbinary::media::audio::NoSound ();
# lazy: use org::allbinary::media::audio::Sound ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellPosition ();
# lazy: use org::allbinary::media::graphics::geography::pathfinding::MultipassState ();
# lazy: use org::allbinary::media::graphics::geography::pathfinding::PathFindingInfo ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();

1;

