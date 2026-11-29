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

package org::allbinary::game::layer::waypoint::MultipassNoCacheWaypoint;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::layer::waypoint::WaypointBase','org::allbinary::game::layer::building::event::BuildingEventListenerInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = 'org::allbinary::logic::communication::log::LogUtil'->getInstance();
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
sub getPathFindingInfo {
    my ($self, $geographicMapCellPosition) = @_;
    return $self->SUPER::getPathFindingInfo(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::media::graphics::geography::map::GeographicMapCellPosition'))) && __PACKAGE__->can('SUPER::getPathFindingInfo');
        my $startGeographicMapCellPosition = $geographicMapCellPosition;
        my $endGeographicMapCellPosition = $self->getEndGeographicMapCellPosition($startGeographicMapCellPosition);
        if (!defined($endGeographicMapCellPosition)) {
            return ($org::allbinary::media::graphics::geography::pathfinding::PathFindingInfo::NULL_PATH_FINDING_INFO // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::pathfinding::PathFindingInfo', 'NULL_PATH_FINDING_INFO'));
        }
        if (java::lang::Object::jsame($startGeographicMapCellPosition, $endGeographicMapCellPosition)
            ) {
            if ($self->{ownerLayer}->shouldHandleStartSameAsEnd()) {
                return ($org::allbinary::media::graphics::geography::pathfinding::PathFindingInfo::NULL_PATH_FINDING_INFO // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::pathfinding::PathFindingInfo', 'NULL_PATH_FINDING_INFO'));
            } else {
                die ("Start should not be End: " . $endGeographicMapCellPosition);
            }
        }
        my $geographicMapCompositeInterface = $self->{allBinaryGameLayerManagerP};
        my $geographicMapInterface = $geographicMapCompositeInterface->getGeographicMapInterface()->[0];
        my $raceTrackGeographicMap = $geographicMapInterface;
        my $raceTrackGeographicMapCellTypeFactory = $raceTrackGeographicMap->getGeographicMapCellTypeFactory();
        my $customMapGenerator = $raceTrackGeographicMap->getCustomMapGenerator();
        $customMapGenerator->copyMapIntoCustomMap();
        my $customMapArray = $customMapGenerator->getCustomMapArray();
        $customMapArray->[$startGeographicMapCellPosition->getRow()]->[$startGeographicMapCellPosition->getColumn()] = $raceTrackGeographicMapCellTypeFactory->getStartType();
        $customMapArray->[$endGeographicMapCellPosition->getRow()]->[$endGeographicMapCellPosition->getColumn()] = $raceTrackGeographicMapCellTypeFactory->getEndType();
        my $pathFindingInfo = 'org::allbinary::game::media::graphics::geography::map::racetrack::PathFindingInfoFactory'->getInstance()->getInstancePathFindingInfo($raceTrackGeographicMap, $customMapArray);
        return $pathFindingInfo;
}


# throws Exception
sub getPathsList {
    my ($self, $geographicMapCellPosition, $pathFindingInfo, $multipassState) = @_;
    return $self->SUPER::getPathsList(@_[1..$#_]) if (@_ != 4 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::media::graphics::geography::map::GeographicMapCellPosition')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::media::graphics::geography::pathfinding::PathFindingInfo')) || (defined($_[3]) && !UNIVERSAL::isa($_[3], 'org::allbinary::media::graphics::geography::pathfinding::MultipassState'))) && __PACKAGE__->can('SUPER::getPathsList');
        try {
            if (!defined($pathFindingInfo)) {
                $self->{logUtil}->putF("pathFindingInfo: " . $pathFindingInfo, $self, "getPathsList");
                return 'org::allbinary::util::BasicArrayListUtil'->getInstance()->getImmutableInstance();
            }
            my $geographicMapCompositeInterface = $self->{allBinaryGameLayerManagerP};
            my $geographicMapInterface = $geographicMapCompositeInterface->getGeographicMapInterface()->[0];
            my $list = 'org::allbinary::media::graphics::geography::pathfinding::PathGenerator'->getInstance()->createN($geographicMapInterface, $pathFindingInfo, 2, $multipassState);
            if (defined($list) && !java::lang::Object::jsame($list, 'org::allbinary::util::BasicArrayListUtil'->getInstance()->getImmutableInstance())
            ) {
                if ($list->size() < 1) {
                    die ("Path may have been cleared by clearing caching");
                }
                return $list;
            }
            return 'org::allbinary::util::BasicArrayListUtil'->getInstance()->getImmutableInstance();
        } catch ($e) {
            my $commonStrings = 'org::allbinary::string::CommonStrings'->getInstance();
            $self->{logUtil}->put($commonStrings->{EXCEPTION}, $self, "getPathsList", $e);
            return 'org::allbinary::util::BasicArrayListUtil'->getInstance()->getImmutableInstance();
        }
}


# throws Exception
sub getEndGeographicMapCellPosition {
    my ($self, $startGeographicMapCellPosition) = @_;
    return $self->SUPER::getEndGeographicMapCellPosition(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::media::graphics::geography::map::GeographicMapCellPosition'))) && __PACKAGE__->can('SUPER::getEndGeographicMapCellPosition');
        my $endList = $self->{ownerLayer}->getEndGeographicMapCellPositionList();
        my $endGeographicMapCellPosition = 'org::allbinary::util::BasicArrayListUtil'->getInstance()->getRandom($endList);
        if (java::lang::Object::jsame($startGeographicMapCellPosition, $endGeographicMapCellPosition)
            ) {
            for (my $index = $endList->size() - 1; $index >= 0; $index--) {
                $endGeographicMapCellPosition = $endList->get($index);
                if (!java::lang::Object::jsame($startGeographicMapCellPosition, $endGeographicMapCellPosition)
            ) {
                    last;
                }
            }
        }
        return $endGeographicMapCellPosition;
}


sub onEvent {
    my ($self, $eventObject) = @_;
    return $self->SUPER::onEvent(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::util::event::AllBinaryEventObject'))) && __PACKAGE__->can('SUPER::onEvent');
        'org::allbinary::logic::communication::log::ForcedLogUtil'->log('org::allbinary::logic::util::event::EventStrings'->getInstance()->{PERFORMANCE_MESSAGE}, $self);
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
        if (!java::lang::Object::jsame($unitLayer->getGroupInterface()->[0], $self->{ownerLayer}->getGroupInterface()->[0])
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
use org::allbinary::game::layer::AllBinaryGameLayerManager ();
use org::allbinary::game::layer::PathFindingLayerInterface ();
use org::allbinary::game::layer::RTSLayerEvent ();
use org::allbinary::game::layer::building::event::BuildingEventListenerInterface ();
use org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer ();
use org::allbinary::game::layer::unit::UnitWaypointBehavior ();
use org::allbinary::game::media::graphics::geography::map::racetrack::PathFindingInfoFactory ();
use org::allbinary::logic::communication::log::ForcedLogUtil ();
use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::string::CommonStrings ();
use org::allbinary::logic::util::event::AllBinaryEventObject ();
use org::allbinary::logic::util::event::EventStrings ();
use org::allbinary::media::audio::Sound ();
use org::allbinary::media::graphics::geography::map::BasicGeographicMap ();
use org::allbinary::media::graphics::geography::map::GeographicMapCellPosition ();
use org::allbinary::media::graphics::geography::map::GeographicMapCellTypeFactory ();
use org::allbinary::media::graphics::geography::map::GeographicMapCompositeInterface ();
use org::allbinary::media::graphics::geography::map::racetrack::CustomMapGenerator ();
use org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMap ();
use org::allbinary::media::graphics::geography::pathfinding::MultipassState ();
use org::allbinary::media::graphics::geography::pathfinding::PathFindingInfo ();
use org::allbinary::media::graphics::geography::pathfinding::PathGenerator ();
use org::allbinary::util::BasicArrayList ();
use org::allbinary::util::BasicArrayListUtil ();
use org::allbinary::game::layer::waypoint::WaypointBase ();

1;

