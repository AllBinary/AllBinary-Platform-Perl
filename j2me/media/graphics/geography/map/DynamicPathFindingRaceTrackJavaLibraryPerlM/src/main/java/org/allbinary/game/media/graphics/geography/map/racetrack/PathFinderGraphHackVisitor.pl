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

package org::allbinary::game::media::graphics::geography::map::racetrack::PathFinderGraphHackVisitor;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::media::graphics::geography::map::racetrack::BasePathFinderGraphVisitor';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
}


sub new {
    my ($class, $geographicMapInterface, $edgeMinimum, $minPathWeight, $maxPathWeight) = @_;
    my $self = $class->SUPER::new($geographicMapInterface, $edgeMinimum, $minPathWeight, $maxPathWeight);
    _init_fields($self);
        # super(...) made $self above
    return $self;
}


# throws Exception
sub visit {
    my ($self, $graph, $startPathFindingNodeList, $endPathFindingNodeList) = @_;
    return $self->SUPER::visit(@_[1..$#_]) if (@_ != 4 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::jgrapht::graph::SimpleWeightedGraph')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::util::BasicArrayList')) || (defined($_[3]) && !UNIVERSAL::isa($_[3], 'org::allbinary::util::BasicArrayList'))) && __PACKAGE__->can('SUPER::visit');
        $self->fixStart($graph, $startPathFindingNodeList);
        $self->fixEnd($graph, $endPathFindingNodeList);
        $self->fixOverPassEdges($graph);
}


# throws Exception
sub fixStart {
    my ($self, $graph, $startPathFindingNodeList) = @_;
    return $self->SUPER::fixStart(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::jgrapht::graph::SimpleWeightedGraph')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::util::BasicArrayList'))) && __PACKAGE__->can('SUPER::fixStart');
        my $geographicMapCellPositionFactory = $self->{geographicMapInterface}->getGeographicMapCellPositionFactory();
        my $tiledLayer = $self->{geographicMapInterface}->getAllBinaryTiledLayer();
        for (my $index = (((($startPathFindingNodeList->size() - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
            my $startPathFindingNode = $startPathFindingNodeList->get($index);
            my $geographicMapCellPosition = $startPathFindingNode->{geographicMapCellPosition};
            my $column = $geographicMapCellPosition->getColumn();
            my $row = $geographicMapCellPosition->getRow();
            my $nextRow = (((($row + 1) & 4294967295) ^ 2147483648) - 2147483648);
            if ($tiledLayer->isOnTileLayer($column, $nextRow)) {
                my $geographicMapCellPositionNeighbor = $geographicMapCellPositionFactory->getAt($column, $nextRow);
                $graph->removeEdge($geographicMapCellPosition, $geographicMapCellPositionNeighbor);
            }
        }
}


# throws Exception
sub fixEnd {
    my ($self, $graph, $endPathFindingNodeList) = @_;
    return $self->SUPER::fixEnd(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::jgrapht::graph::SimpleWeightedGraph')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::util::BasicArrayList'))) && __PACKAGE__->can('SUPER::fixEnd');
        my $geographicMapCellPositionFactory = $self->{geographicMapInterface}->getGeographicMapCellPositionFactory();
        my $tiledLayer = $self->{geographicMapInterface}->getAllBinaryTiledLayer();
        for (my $index = (((($endPathFindingNodeList->size() - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
            my $endPathFindingNode = $endPathFindingNodeList->get($index);
            my $geographicMapCellPosition = $endPathFindingNode->{geographicMapCellPosition};
            $graph->addVertex($geographicMapCellPosition);
            my $column = $geographicMapCellPosition->getColumn();
            my $row = $geographicMapCellPosition->getRow();
            my $nextRow = (((($row + 1) & 4294967295) ^ 2147483648) - 2147483648);
            if ($tiledLayer->isOnTileLayer($column, $nextRow)) {
                my $geographicMapCellPositionNeighbor = $geographicMapCellPositionFactory->getAt($column, $nextRow);
                $graph->addEdge($geographicMapCellPosition, $geographicMapCellPositionNeighbor);
            }
        }
}


# throws Exception
sub fixOverPassEdges {
    my ($self, $graph) = @_;
    return $self->SUPER::fixOverPassEdges(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::jgrapht::graph::SimpleWeightedGraph'))) && __PACKAGE__->can('SUPER::fixOverPassEdges');
        my $geographicMapCellPositionFactory = $self->{geographicMapInterface}->getGeographicMapCellPositionFactory();
        my $raceTrackGeographicMap = $self->{geographicMapInterface};
        my $CellPositionArray = $raceTrackGeographicMap->getRaceTrackData()->getOverPassGeographicMapCellPositionArray();
        for (my $index = ((((scalar(@{$CellPositionArray}) - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
            my $overPassGeographicMapCellPosition = $CellPositionArray->[$index];
            $self->{logUtil}->putF("Fixing Over Pass: " . $overPassGeographicMapCellPosition->getColumn() . ", " . $overPassGeographicMapCellPosition->getRow(), $self, "fixOverPassEdges");
            my $underPassGeographicMapCellPosition = $geographicMapCellPositionFactory->getAt($overPassGeographicMapCellPosition->getColumn(), $overPassGeographicMapCellPosition->getRow());
            my $rightUnderPassGeographicMapCellPosition = $geographicMapCellPositionFactory->getAt((((($overPassGeographicMapCellPosition->getColumn() + 1) & 4294967295) ^ 2147483648) - 2147483648), $overPassGeographicMapCellPosition->getRow());
            my $leftUnderPassGeographicMapCellPosition = $geographicMapCellPositionFactory->getAt((((($overPassGeographicMapCellPosition->getColumn() - 1) & 4294967295) ^ 2147483648) - 2147483648), $overPassGeographicMapCellPosition->getRow());
            $graph->removeEdge($underPassGeographicMapCellPosition, $rightUnderPassGeographicMapCellPosition);
            $graph->removeEdge($underPassGeographicMapCellPosition, $leftUnderPassGeographicMapCellPosition);
            $graph->addVertex($overPassGeographicMapCellPosition);
            $graph->addEdge($overPassGeographicMapCellPosition, $rightUnderPassGeographicMapCellPosition);
            $graph->addEdge($overPassGeographicMapCellPosition, $leftUnderPassGeographicMapCellPosition);
        }
}


# throws Exception
sub fixPath {
    my ($self, $startPathFindingNodeList, $endPathFindingNodeList, $pathList) = @_;
    return $self->SUPER::fixPath(@_[1..$#_]) if (@_ != 4 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::util::BasicArrayList')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::util::BasicArrayList')) || (defined($_[3]) && !UNIVERSAL::isa($_[3], 'org::allbinary::util::BasicArrayList'))) && __PACKAGE__->can('SUPER::fixPath');
        for (my $index = (((($startPathFindingNodeList->size() - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
            my $endPathFindingNode = $endPathFindingNodeList->get($index);
            my $startPathFindingNode = $startPathFindingNodeList->get($index);
            if (($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::map::BasicGeographicMapUtil'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::map::BasicGeographicMapUtil'))->getInstance()->isSameCellPosition($startPathFindingNode->{geographicMapCellPosition}, $endPathFindingNode->{geographicMapCellPosition})) {
                if ($pathList->remove($endPathFindingNode->{geographicMapCellPosition})) {
                    $pathList->remove($startPathFindingNode->{geographicMapCellPosition});
                    $pathList->addAt(0, $startPathFindingNode->{geographicMapCellPosition});
                }
            }
        }
        $self->removeOverPassEdges($pathList);
}


# throws Exception
sub removeOverPassEdges {
    my ($self, $pathList) = @_;
    return $self->SUPER::removeOverPassEdges(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::util::BasicArrayList'))) && __PACKAGE__->can('SUPER::removeOverPassEdges');
        my $geographicMapCellPositionFactory = $self->{geographicMapInterface}->getGeographicMapCellPositionFactory();
        my $raceTrackGeographicMap = $self->{geographicMapInterface};
        my $CellPositionArray = $raceTrackGeographicMap->getRaceTrackData()->getOverPassGeographicMapCellPositionArray();
        for (my $index = ((((scalar(@{$CellPositionArray}) - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
            my $overPassGeographicMapCellPosition = $CellPositionArray->[$index];
            my $underPassGeographicMapCellPosition = $geographicMapCellPositionFactory->getAt($overPassGeographicMapCellPosition->getColumn(), $overPassGeographicMapCellPosition->getRow());
            my $indexOf = $pathList->indexOf($overPassGeographicMapCellPosition);
            if ($indexOf != -1) {
                $pathList->set($indexOf, $underPassGeographicMapCellPosition);
            }
        }
}


sub isValid {
    my ($self, $graphPath) = @_;
    return $self->SUPER::isValid(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::jgrapht::GraphPath'))) && __PACKAGE__->can('SUPER::isValid');
        if ($graphPath->getEdgeList()->size() > $self->{edgeMinimum} && $graphPath->getWeight() < $self->{maxPathWeight} && $graphPath->getWeight() > $self->{minPathWeight}) {
            return 1;
        } else {
            return 0;
        }
}

use java::lang::Object ();
# lazy: use org::jgrapht::GraphPath ();
# lazy: use org::jgrapht::graph::DefaultWeightedEdge ();
# lazy: use org::jgrapht::graph::SimpleWeightedGraph ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::game::layer::AllBinaryTiledLayer ();
# lazy: use org::allbinary::graphics::CellPosition ();
# lazy: use org::allbinary::media::graphics::geography::map::BasicGeographicMap ();
# lazy: use org::allbinary::media::graphics::geography::map::BasicGeographicMapCellPositionFactory ();
# lazy: use org::allbinary::media::graphics::geography::map::BasicGeographicMapUtil ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellPosition ();
# lazy: use org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMap ();
# lazy: use org::allbinary::media::graphics::geography::pathfinding::PathFindingNode ();
use org::allbinary::game::media::graphics::geography::map::racetrack::BasePathFinderGraphVisitor ();

1;

