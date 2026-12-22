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

#1.4.2
package org::allbinary::game::media::graphics::geography::map::racetrack::PathFindingInfoFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::media::graphics::geography::map::racetrack::BasePathFindingInfoFactory';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::game::media::graphics::geography::map::racetrack::PathFindingInfoFactory'->new() };
our $MAX = 32768;

sub _init_fields {
    my ($self) = @_;
    $self->{pathFindingInfo} = undef unless exists $self->{pathFindingInfo};
    $self->{pathFinder} = undef unless exists $self->{pathFinder};
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::media::graphics::geography::map::racetrack::PathFindingInfoFactory::instance;
}


sub initMax {
    my ($class, $max) = @_;
        $org::allbinary::game::media::graphics::geography::map::racetrack::PathFindingInfoFactory::MAX = $max;
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{pathFindingInfo} = ($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::pathfinding::PathFindingInfo'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::pathfinding::PathFindingInfo'))->new(($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCostInfoFactory'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCostInfoFactory'))->new($org::allbinary::game::media::graphics::geography::map::racetrack::PathFindingInfoFactory::MAX), ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListS'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListS'))->new(1), ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListS'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListS'))->new(1));
        $self->{pathFinder} = ($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::pathfinding::PathFinder'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::pathfinding::PathFinder'))->new();
    return $self;
}


# throws Exception
sub getInstancePathFindingInfo {
    my ($self, $geographicMapInterface, $mapArray) = @_;
    return $self->SUPER::getInstancePathFindingInfo(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::media::graphics::geography::map::BasicGeographicMap'))) && __PACKAGE__->can('SUPER::getInstancePathFindingInfo');
        my $pathFindingInfo = ($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::pathfinding::PathFindingInfo'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::pathfinding::PathFindingInfo'))->new($self->{pathFindingInfo}->getPathFindingNodeCostInfoFactoryInterface(), ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListS'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListS'))->new(1), ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListS'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListS'))->new(1));
        ($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::map::racetrack::RaceTrackRoadsGeographicMapCellHistoryFactory'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::map::racetrack::RaceTrackRoadsGeographicMapCellHistoryFactory'))->getInstance()->init();
        $self->init($geographicMapInterface, $pathFindingInfo, $mapArray);
        $self->{pathFinder}->init($geographicMapInterface);
        $pathFindingInfo->setPathFinder($self->{pathFinder});
        return $pathFindingInfo;
}


# throws Exception
sub init {
    my ($self, $geographicMapInterface, $pathFindingInfo, $mapArray) = @_;
    return $self->SUPER::init(@_[1..$#_]) if (@_ != 4 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::media::graphics::geography::map::BasicGeographicMap')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::media::graphics::geography::pathfinding::PathFindingInfo'))) && __PACKAGE__->can('SUPER::init');
        $self->SUPER::init($geographicMapInterface, $pathFindingInfo, $mapArray);
        $self->buildPathFindingNodes($geographicMapInterface, $pathFindingInfo, $mapArray);
}


# throws Exception
sub buildPathFindingNodesForCellPosition {
    my ($self, $geographicMapInterface, $pathFindingInfo, $mapArray, $cellPosition) = @_;
    return $self->SUPER::buildPathFindingNodesForCellPosition(@_[1..$#_]) if (@_ != 5 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::media::graphics::geography::map::BasicGeographicMap')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::media::graphics::geography::pathfinding::PathFindingInfo')) || (defined($_[4]) && !UNIVERSAL::isa($_[4], 'org::allbinary::media::graphics::geography::map::GeographicMapCellPosition'))) && __PACKAGE__->can('SUPER::buildPathFindingNodesForCellPosition');
}


# throws Exception
sub buildPathFindingNodes {
    my ($self, $geographicMapInterface, $pathFindingInfo, $mapArray) = @_;
    return $self->SUPER::buildPathFindingNodes(@_[1..$#_]) if (@_ != 4 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::media::graphics::geography::map::BasicGeographicMap')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::media::graphics::geography::pathfinding::PathFindingInfo'))) && __PACKAGE__->can('SUPER::buildPathFindingNodes');
        my $geographicMapCellPositionFactory = $geographicMapInterface->getGeographicMapCellPositionFactory();
        my $allBinaryTiledLayer = $geographicMapInterface->getAllBinaryTiledLayer();
        my $totalColumns = $allBinaryTiledLayer->getColumns();
        my $totalRows = $allBinaryTiledLayer->getRows();
        for (my $column = 0; $column < $totalColumns; $column++) {
            for (my $row = 0; $row < $totalRows; $row++) {
                $self->buildPathFindingNodesForCellPosition($geographicMapInterface, $pathFindingInfo, $mapArray, $geographicMapCellPositionFactory->getAt($column, $row));
            }
        }
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::game::layer::AllBinaryTiledLayer ();
# lazy: use org::allbinary::media::graphics::geography::map::BasicGeographicMap ();
# lazy: use org::allbinary::media::graphics::geography::map::BasicGeographicMapCellPositionFactory ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellPosition ();
use org::allbinary::media::graphics::geography::map::racetrack::BasePathFindingInfoFactory ();
# lazy: use org::allbinary::media::graphics::geography::map::racetrack::RaceTrackRoadsGeographicMapCellHistoryFactory ();
# lazy: use org::allbinary::media::graphics::geography::pathfinding::PathFinder ();
# lazy: use org::allbinary::media::graphics::geography::pathfinding::PathFindingInfo ();
# lazy: use org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCostInfoFactory ();
# lazy: use org::allbinary::util::BasicArrayListS ();

1;

