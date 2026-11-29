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

package org::allbinary::game::layer::waypoint::Waypoint;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::layer::waypoint::WaypointBase','org::allbinary::game::layer::building::event::BuildingEventListenerInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = 'org::allbinary::logic::communication::log::LogUtil'->getInstance();
    $self->{basicArrayListUtil} = 'org::allbinary::util::BasicArrayListUtil'->getInstance();
    $self->{ownerLayer} = undef unless exists $self->{ownerLayer};
    $self->{endList} = $self->{basicArrayListUtil}->getImmutableInstance();
    $self->{paths} = $self->{basicArrayListUtil}->{NULL_ARRAY_OF_ARRAY};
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
        my $geographicMapCompositeInterface = $allBinaryGameLayerManager;
        my $geographicMapInterface = $geographicMapCompositeInterface->getGeographicMapInterface()->[0];
        my $tiledLayer = $geographicMapInterface->getAllBinaryTiledLayer();
        if (!java::lang::Object::jsame($self->{paths}, $self->{basicArrayListUtil}->{NULL_ARRAY_OF_ARRAY})
            ) {
            die ("RuntimeException");
        }
        $self->{endList} = $self->{ownerLayer}->getEndGeographicMapCellPositionList();
        $self->{paths} = [map { [(undef) x ($tiledLayer->getRows())] } 1 .. ($tiledLayer->getColumns())];
        $self->clearPaths();
}


sub releaseCachedPaths {
    my ($self) = @_;
    return $self->SUPER::releaseCachedPaths(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::releaseCachedPaths');
        for (my $columnIndex = scalar(@{$self->{paths}}); --$columnIndex >= 0; ) {
            for (my $rowIndex = scalar(@{$self->{paths}}); --$rowIndex >= 0; ) {
                my $pathsList = $self->{paths}->[$columnIndex]->[$rowIndex];
                if (!java::lang::Object::jsame($pathsList, $self->{basicArrayListUtil}->getImmutableInstance())
            ) {
                    'org::allbinary::media::graphics::geography::pathfinding::BasicGeographicMapExtractedPathsCacheFactory'->getInstance()->release($pathsList);
                }
            }
        }
}


# throws Exception
sub getPathsListFromCacheOnly {
    my ($self, $geographicMapCellPosition) = @_;
    return $self->SUPER::getPathsListFromCacheOnly(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::media::graphics::geography::map::GeographicMapCellPosition'))) && __PACKAGE__->can('SUPER::getPathsListFromCacheOnly');
        return $self->{paths}->[$geographicMapCellPosition->getColumn()]->[$geographicMapCellPosition->getRow()];
}


# throws Exception
sub getPathsListRunnable {
    my ($self, $geographicMapCellPosition) = @_;
    return $self->SUPER::getPathsListRunnable(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::media::graphics::geography::map::GeographicMapCellPosition'))) && __PACKAGE__->can('SUPER::getPathsListRunnable');
        my $pathsList = $self->{paths}->[$geographicMapCellPosition->getColumn()]->[$geographicMapCellPosition->getRow()];
        if (java::lang::Object::jsame($pathsList, $self->{basicArrayListUtil}->getImmutableInstance())
            ) {
            $pathsList = $self->createPaths($geographicMapCellPosition);
            $self->{paths}->[$geographicMapCellPosition->getColumn()]->[$geographicMapCellPosition->getRow()] = $pathsList;
        }
        return $pathsList;
}


sub getEndGeographicMapCellPosition {
    my ($self, $startGeographicMapCellPosition) = @_;
    return $self->SUPER::getEndGeographicMapCellPosition(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::media::graphics::geography::map::GeographicMapCellPosition'))) && __PACKAGE__->can('SUPER::getEndGeographicMapCellPosition');
        my $endGeographicMapCellPosition = $self->{basicArrayListUtil}->getRandom($self->{endList});
        if (java::lang::Object::jsame($startGeographicMapCellPosition, $endGeographicMapCellPosition)
            ) {
            for (my $index = $self->{endList}->size() - 1; $index >= 0; $index--) {
                $endGeographicMapCellPosition = $self->{endList}->get($index);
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
        if ($self->{endList}->size() == 0) {
            return $self->{basicArrayListUtil}->getImmutableInstance();
        }
        my $endGeographicMapCellPosition = $self->getEndGeographicMapCellPosition($startGeographicMapCellPosition);
        if (!defined($endGeographicMapCellPosition)) {
            return $self->{basicArrayListUtil}->getImmutableInstance();
        }
        if (java::lang::Object::jsame($startGeographicMapCellPosition, $endGeographicMapCellPosition)
            ) {
            if ($self->{ownerLayer}->shouldHandleStartSameAsEnd()) {
                return $self->{basicArrayListUtil}->getImmutableInstance();
            } else {
                die ("Start should not be End: " . $self->{endList}->size());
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
        my $list = 'org::allbinary::media::graphics::geography::pathfinding::PathGenerator'->getInstance()->getInstanceNoCache($geographicMapInterface, $pathFindingInfo, 2);
        if ($list->size() < 1) {
            die ("Path may have been cleared by clearing caching");
        }
        return $list;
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
        $self->clearPaths();
}


sub clearPaths {
    my ($self) = @_;
    return $self->SUPER::clearPaths(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::clearPaths');
        for (my $columnIndex = scalar(@{$self->{paths}}); --$columnIndex >= 0; ) {
            for (my $rowIndex = scalar(@{$self->{paths}}); --$rowIndex >= 0; ) {
                $self->{paths}->[$columnIndex]->[$rowIndex] = $self->{basicArrayListUtil}->getImmutableInstance();
            }
        }
}


sub reset {
    my ($self) = @_;
    return $self->SUPER::reset(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::reset');
        $self->getConnectedWaypointList()->clear();
        $self->releaseCachedPaths();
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
use org::allbinary::game::layer::AllBinaryTiledLayer ();
use org::allbinary::game::layer::PathFindingLayerInterface ();
use org::allbinary::game::layer::RTSLayerEvent ();
use org::allbinary::game::layer::building::event::BuildingEventListenerInterface ();
use org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer ();
use org::allbinary::game::layer::unit::UnitWaypointBehavior ();
use org::allbinary::game::media::graphics::geography::map::racetrack::PathFindingInfoFactory ();
use org::allbinary::logic::communication::log::ForcedLogUtil ();
use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::logic::util::event::AllBinaryEventObject ();
use org::allbinary::logic::util::event::EventStrings ();
use org::allbinary::media::audio::Sound ();
use org::allbinary::media::graphics::geography::map::BasicGeographicMap ();
use org::allbinary::media::graphics::geography::map::GeographicMapCellPosition ();
use org::allbinary::media::graphics::geography::map::GeographicMapCellTypeFactory ();
use org::allbinary::media::graphics::geography::map::GeographicMapCompositeInterface ();
use org::allbinary::media::graphics::geography::map::racetrack::CustomMapGenerator ();
use org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMap ();
use org::allbinary::media::graphics::geography::pathfinding::BasicGeographicMapExtractedPathsCacheFactory ();
use org::allbinary::media::graphics::geography::pathfinding::PathFindingInfo ();
use org::allbinary::media::graphics::geography::pathfinding::PathGenerator ();
use org::allbinary::util::BasicArrayList ();
use org::allbinary::util::BasicArrayListUtil ();
use org::allbinary::game::layer::waypoint::WaypointBase ();

1;

