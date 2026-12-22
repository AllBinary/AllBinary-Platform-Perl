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

package org::allbinary::game::layer::waypoint::NoCacheWaypoint;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::layer::waypoint::WaypointBase','org::allbinary::game::layer::building::event::BuildingEventListenerInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{ownerLayer} = undef unless exists $self->{ownerLayer};
}


sub new {
    my ($class, $ownerLayer, $sound) = @_;
    my $self = $class->SUPER::new($sound);
    _init_fields($self);
        # super(...) made $self above
        $self->{ownerLayer} = $ownerLayer;
    return $self;
}


# throws Exception
sub setAllBinaryGameLayerManager {
    my ($self, $allBinaryGameLayerManager) = @_;
    return $self->SUPER::setAllBinaryGameLayerManager(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::AllBinaryGameLayerManager'))) && __PACKAGE__->can('SUPER::setAllBinaryGameLayerManager');
        $self->SUPER::setAllBinaryGameLayerManager($allBinaryGameLayerManager);
}


sub releaseCachedPaths {
    my ($self) = @_;
    return $self->SUPER::releaseCachedPaths(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::releaseCachedPaths');
}


# throws Exception
sub getPathsListFromCacheOnly {
    my ($self, $geographicMapCellPosition) = @_;
    return $self->SUPER::getPathsListFromCacheOnly(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::media::graphics::geography::map::GeographicMapCellPosition'))) && __PACKAGE__->can('SUPER::getPathsListFromCacheOnly');
        return ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListUtil'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListUtil'))->getInstance()->getImmutableInstance();
}


# throws Exception
sub getPathsListRunnable {
    my ($self, $geographicMapCellPosition) = @_;
    return $self->SUPER::getPathsListRunnable(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::media::graphics::geography::map::GeographicMapCellPosition'))) && __PACKAGE__->can('SUPER::getPathsListRunnable');
        return $self->createPaths($geographicMapCellPosition);
}


# throws Exception
sub getEndGeographicMapCellPosition {
    my ($self, $startGeographicMapCellPosition) = @_;
    return $self->SUPER::getEndGeographicMapCellPosition(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::media::graphics::geography::map::GeographicMapCellPosition'))) && __PACKAGE__->can('SUPER::getEndGeographicMapCellPosition');
        my $endList = $self->{ownerLayer}->getEndGeographicMapCellPositionList();
        my $endGeographicMapCellPosition = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListUtil'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListUtil'))->getInstance()->getRandom($endList);
        if (java::lang::Object::jsame($startGeographicMapCellPosition, $endGeographicMapCellPosition)
            ) {
            for (my $index = (((($endList->size() - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
                $endGeographicMapCellPosition = $endList->get($index);
                if (!java::lang::Object::jsame($startGeographicMapCellPosition, $endGeographicMapCellPosition)
            ) {
                    last;
                }
            }
        }
        return $endGeographicMapCellPosition;
}


# throws Exception
sub createPaths {
    my ($self, $startGeographicMapCellPosition) = @_;
    return $self->SUPER::createPaths(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::media::graphics::geography::map::GeographicMapCellPosition'))) && __PACKAGE__->can('SUPER::createPaths');
        my $endGeographicMapCellPosition = $self->getEndGeographicMapCellPosition($startGeographicMapCellPosition);
        if (!defined($endGeographicMapCellPosition)) {
            return ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListUtil'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListUtil'))->getInstance()->getImmutableInstance();
        }
        if (java::lang::Object::jsame($startGeographicMapCellPosition, $endGeographicMapCellPosition)
            ) {
            if ($self->{ownerLayer}->shouldHandleStartSameAsEnd()) {
                return ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListUtil'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListUtil'))->getInstance()->getImmutableInstance();
            } else {
                die java::lang::Throwable::jnew('java::lang::Exception', "Start should not be End: " . ($endGeographicMapCellPosition // 'null'));
            }
        }
        my $geographicMapCompositeInterface = $self->{allBinaryGameLayerManagerP};
        my $geographicMapInterface = $geographicMapCompositeInterface->getGeographicMapInterface()->[0];
        my $raceTrackGeographicMap = $geographicMapInterface;
        my $raceTrackGeographicMapCellTypeFactory = $raceTrackGeographicMap->getGeographicMapCellTypeFactory();
        my $customMapGenerator = $raceTrackGeographicMap->getCustomMapGenerator();
        $customMapGenerator->copyMapIntoCustomMap();
        my $customMapArray = $customMapGenerator->getCustomMapArray();
        do { my $ja = $customMapArray->[$startGeographicMapCellPosition->getRow()]; my $ji = $startGeographicMapCellPosition->getColumn(); $ja->[$ji] = $raceTrackGeographicMapCellTypeFactory->getStartType() };
        do { my $ja = $customMapArray->[$endGeographicMapCellPosition->getRow()]; my $ji = $endGeographicMapCellPosition->getColumn(); $ja->[$ji] = $raceTrackGeographicMapCellTypeFactory->getEndType() };
        my $pathFindingInfo = ($java::lang::Object::jloaded{'org::allbinary::game::media::graphics::geography::map::racetrack::PathFindingInfoFactory'} // java::lang::Object::jload('org::allbinary::game::media::graphics::geography::map::racetrack::PathFindingInfoFactory'))->getInstance()->getInstancePathFindingInfo($raceTrackGeographicMap, $customMapArray);
        my $list = ($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::pathfinding::PathGenerator'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::pathfinding::PathGenerator'))->getInstance()->getInstanceNoCache($geographicMapInterface, $pathFindingInfo, 2);
        if ($list->size() < 1) {
            die java::lang::Throwable::jnew('java::lang::Exception', "Path may have been cleared by clearing caching");
        }
        return $list;
}


sub onEvent {
    my ($self, $eventObject) = @_;
    return $self->SUPER::onEvent(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::util::event::AllBinaryEventObject'))) && __PACKAGE__->can('SUPER::onEvent');
        ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::ForcedLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::ForcedLogUtil'))->log(($java::lang::Object::jloaded{'org::allbinary::logic::util::event::EventStrings'} // java::lang::Object::jload('org::allbinary::logic::util::event::EventStrings'))->getInstance()->{PERFORMANCE_MESSAGE}, $self);
}


# throws Exception
sub onBuildingEvent {
    my ($self, $event) = @_;
    return $self->SUPER::onBuildingEvent(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::RTSLayerEvent'))) && __PACKAGE__->can('SUPER::onBuildingEvent');
}


sub reset {
    my ($self) = @_;
    return $self->SUPER::reset(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::reset');
        $self->getConnectedWaypointList()->clear();
}


# throws Exception
sub visit {
    my ($self, $unitLayer) = @_;
    return $self->SUPER::visit(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::PathFindingLayerInterface'))) && __PACKAGE__->can('SUPER::visit');
        if (!java::lang::Object::jsame(do { my $jc = $unitLayer->getGroupInterface()->[0]; $jc }, $self->{ownerLayer}->getGroupInterface()->[0])
            ) {
            return;
        }
        my $size = $self->getConnectedWaypointList()->size();
        if ($size > 0) {
            my $unitWaypointBehavior = $unitLayer->getWaypointBehavior();
            while ($self->getConnectedWaypointList()->size() > 0) {
                my $rtsLayer = $self->getConnectedWaypointList()->get(0);
                if ($rtsLayer->isDestroyed()) {
                    $self->getConnectedWaypointList()->remove($rtsLayer);
                } else {
                    $unitLayer->handleCost($self->{ownerLayer});
                    $unitWaypointBehavior->insertWaypoint(0, $rtsLayer);
                    last;
                }
            }
        }
}

use java::lang::Object ();
# lazy: use org::allbinary::game::layer::AllBinaryGameLayerManager ();
# lazy: use org::allbinary::game::layer::PathFindingLayerInterface ();
# lazy: use org::allbinary::game::layer::RTSLayerEvent ();
use org::allbinary::game::layer::building::event::BuildingEventListenerInterface ();
# lazy: use org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer ();
# lazy: use org::allbinary::game::layer::unit::UnitWaypointBehavior ();
# lazy: use org::allbinary::game::media::graphics::geography::map::racetrack::PathFindingInfoFactory ();
# lazy: use org::allbinary::logic::communication::log::ForcedLogUtil ();
# lazy: use org::allbinary::logic::util::event::AllBinaryEventObject ();
# lazy: use org::allbinary::logic::util::event::EventStrings ();
# lazy: use org::allbinary::media::audio::Sound ();
# lazy: use org::allbinary::media::graphics::geography::map::BasicGeographicMap ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellPosition ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellTypeFactory ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCompositeInterface ();
# lazy: use org::allbinary::media::graphics::geography::map::racetrack::CustomMapGenerator ();
# lazy: use org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMap ();
# lazy: use org::allbinary::media::graphics::geography::pathfinding::PathFindingInfo ();
# lazy: use org::allbinary::media::graphics::geography::pathfinding::PathGenerator ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListUtil ();
use org::allbinary::game::layer::waypoint::WaypointBase ();

1;

