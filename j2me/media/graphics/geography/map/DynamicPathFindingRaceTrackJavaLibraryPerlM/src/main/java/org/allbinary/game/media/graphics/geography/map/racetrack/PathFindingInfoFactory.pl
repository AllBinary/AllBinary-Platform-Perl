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

package org::allbinary::game::media::graphics::geography::map::racetrack::PathFindingInfoFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::media::graphics::geography::map::racetrack::BasePathFindingInfoFactory';

our $instance = undef;

sub _init_fields {
    my ($self) = @_;
    $self->{MAX_DIRECTIONS} = 4;
    $self->{pathFindingInfo} = undef unless exists $self->{pathFindingInfo};
    $self->{basicGeographicMapGraph} = undef unless exists $self->{basicGeographicMapGraph};
    $self->{basicGeographicMapPathFinder} = undef unless exists $self->{basicGeographicMapPathFinder};
    $self->{pathFinderGraphVisitorFactoryInterface} = undef unless exists $self->{pathFinderGraphVisitorFactoryInterface};
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::media::graphics::geography::map::racetrack::PathFindingInfoFactory::instance;
}


sub initMax {
    my ($class, $max) = @_;
        $org::allbinary::game::media::graphics::geography::map::racetrack::PathFindingInfoFactory::instance = 'org::allbinary::game::media::graphics::geography::map::racetrack::PathFindingInfoFactory'->new(($java::lang::Object::jloaded{'org::allbinary::game::media::graphics::geography::map::racetrack::SimplePathFinderGraphVisitorFactory'} // java::lang::Object::jload('org::allbinary::game::media::graphics::geography::map::racetrack::SimplePathFinderGraphVisitorFactory'))->new(1, 1, 2147483647), $max);
}


sub new {
    my ($class, $pathFinderGraphVisitorFactoryInterface, $max) = @_;
    @{$java::lang::Object::jpre{$class}}{'MAX_DIRECTIONS'} = (0); my $self = $class->SUPER::new();
    _init_fields($self);
        my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
        ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put("Using Dynamic Path Finding", $self, $commonStrings->{GET_INSTANCE});
        $self->{basicGeographicMapPathFinder} = ($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::pathfinding::BasicGeographicMapPathFinder'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::pathfinding::BasicGeographicMapPathFinder'))->new($max);
        $self->{pathFindingInfo} = ($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::pathfinding::PathFindingInfo'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::pathfinding::PathFindingInfo'))->new(($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCostInfoFactory'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCostInfoFactory'))->new($max), ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListS'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListS'))->new(1), ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListS'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListS'))->new(1));
        $self->{basicGeographicMapGraph} = ($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::pathfinding::BasicGeographicMapGraph'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::pathfinding::BasicGeographicMapGraph'))->new($self->{pathFindingInfo}->getPathFindingNodeCostInfoFactoryInterface());
        $self->{pathFinderGraphVisitorFactoryInterface} = $pathFinderGraphVisitorFactoryInterface;
    return $self;
}


# throws Exception
sub getInstancePathFindingInfo {
    my ($self, $geographicMapInterface, $mapArray) = @_;
    return $self->SUPER::getInstancePathFindingInfo(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::media::graphics::geography::map::BasicGeographicMap'))) && __PACKAGE__->can('SUPER::getInstancePathFindingInfo');
        my $pathFindingInfo = ($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::pathfinding::PathFindingInfo'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::pathfinding::PathFindingInfo'))->new($self->{pathFindingInfo}->getPathFindingNodeCostInfoFactoryInterface(), ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListS'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListS'))->new(1), ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListS'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListS'))->new(1));
        ($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::map::racetrack::RaceTrackRoadsGeographicMapCellHistoryFactory'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::map::racetrack::RaceTrackRoadsGeographicMapCellHistoryFactory'))->getInstance()->init();
        $self->init($geographicMapInterface, $pathFindingInfo, $mapArray);
        $self->{basicGeographicMapPathFinder}->init($geographicMapInterface, do { my $jc = $self->{basicGeographicMapGraph}; $jc }, $self->{pathFinderGraphVisitorFactoryInterface}->getInstance($geographicMapInterface));
        $pathFindingInfo->setPathFinder($self->{basicGeographicMapPathFinder});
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
        my $geographicMapCellPositionFactory = $geographicMapInterface->getGeographicMapCellPositionFactory();
        my $cellTypeId = $mapArray->[$cellPosition->getRow()]->[$cellPosition->getColumn()];
        my $geographicMapCellType = ($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::map::GeographicMapCellTypeFactory'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::map::GeographicMapCellTypeFactory'))->getInstance()->get($geographicMapInterface->getCellTypeFromMapCellTypeInt($cellTypeId));
        my $raceTrackGeographicMapCellType = $geographicMapCellType;
        my $allBinaryTiledLayer = $geographicMapInterface->getAllBinaryTiledLayer();
        my $pathFindingNodeCostInfoFactoryInterface = $pathFindingInfo->getPathFindingNodeCostInfoFactoryInterface();
        my $basicGeographicMapUtil = ($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::map::BasicGeographicMapUtil'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::map::BasicGeographicMapUtil'))->getInstance();
        my $row = 0;
        my $column = 0;
        my $goingToGeographicMapCellPosition = undef;
        my $costFromStart = 0;
        my $costToEnd = 0;
        for (my $index = 0; $index < $self->{MAX_DIRECTIONS}; $index++) {
            $row = $basicGeographicMapUtil->getBorderingRow($index, $cellPosition);
            $column = $basicGeographicMapUtil->getBorderingColumn($index, $cellPosition);
            if ($row < $allBinaryTiledLayer->getRows() && $column < $allBinaryTiledLayer->getColumns() && $row >= 0 && $column >= 0) {
                $goingToGeographicMapCellPosition = $geographicMapCellPositionFactory->getAt($column, $row);
                $costFromStart = $raceTrackGeographicMapCellType->getTravelCost();
                $costToEnd = $costFromStart;
                $pathFindingNodeCostInfoFactoryInterface->create($geographicMapInterface, $goingToGeographicMapCellPosition, $cellPosition, $costFromStart, $costToEnd);
            }
        }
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
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::communication::log::PreLogUtil ();
# lazy: use org::allbinary::game::layer::AllBinaryTiledLayer ();
# lazy: use org::allbinary::media::graphics::geography::map::BasicGeographicMap ();
# lazy: use org::allbinary::media::graphics::geography::map::BasicGeographicMapCellPositionFactory ();
# lazy: use org::allbinary::media::graphics::geography::map::BasicGeographicMapUtil ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellPosition ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellType ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellTypeFactory ();
use org::allbinary::media::graphics::geography::map::racetrack::BasePathFindingInfoFactory ();
# lazy: use org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMapCellType ();
# lazy: use org::allbinary::media::graphics::geography::map::racetrack::RaceTrackRoadsGeographicMapCellHistoryFactory ();
# lazy: use org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCostInfoFactoryBase ();
# lazy: use org::allbinary::media::graphics::geography::pathfinding::BasicGeographicMapGraph ();
# lazy: use org::allbinary::media::graphics::geography::pathfinding::BasicGeographicMapPathFinder ();
# lazy: use org::allbinary::media::graphics::geography::pathfinding::PathFinderGraphVisitorFactoryBase ();
# lazy: use org::allbinary::media::graphics::geography::pathfinding::PathFindingInfo ();
# lazy: use org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCostInfoFactory ();
# lazy: use org::allbinary::util::BasicArrayListS ();
# lazy: use org::allbinary::game::media::graphics::geography::map::racetrack::SimplePathFinderGraphVisitorFactory ();

1;

