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

package org::allbinary::media::graphics::geography::pathfinding::PathFinder;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::media::graphics::geography::pathfinding::GeographicPathFinderBase';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{basicArrayListUtil} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListUtil'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListUtil'))->getInstance();
    $self->{mathUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::math::MathUtil'} // java::lang::Object::jload('org::allbinary::logic::math::MathUtil'))->getInstance();
    $self->{openPriorityQueue} = ($java::lang::Object::jloaded{'org::allbinary::util::ABPriorityQueue'} // java::lang::Object::jload('org::allbinary::util::ABPriorityQueue'))->new();
    $self->{closedSet} = ($java::lang::Object::jloaded{'org::allbinary::util::ABHashSet'} // java::lang::Object::jload('org::allbinary::util::ABHashSet'))->new();
    $self->{geographicMapInterface} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT};
    $self->{costArray} = ($org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCost::NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCost', 'NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY'));
}

sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
    return $self;
}


# throws Exception
sub init {
    my ($self, $geographicMapInterface) = @_;
    return $self->SUPER::init(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::media::graphics::geography::map::BasicGeographicMap'))) && __PACKAGE__->can('SUPER::init');
        $self->{geographicMapInterface} = $geographicMapInterface;
        my $tiledLayer = $geographicMapInterface->getAllBinaryTiledLayer();
        $self->{costArray} = (do { my $jd1 = $tiledLayer->getColumns(); my $jd2 = $tiledLayer->getRows(); [map { [(undef) x ($jd2)] } 1 .. ($jd1)] });
        my $basicGeographicMapCellPositionFactory = $geographicMapInterface->getGeographicMapCellPositionFactory();
        my $node = undef;
        my $sizeX = scalar(@{$self->{costArray}});
        my $sizeY = scalar(@{$self->{costArray}->[0]});
        for (my $column = 0; $column < $sizeX; $column++) {
            for (my $row = 0; $row < $sizeY; $row++) {
                my $geographicMapCellType = $geographicMapInterface->getCellTypeAt($basicGeographicMapCellPositionFactory->getAt($column, $row));
                my $raceTrackGeographicMapCellType = $geographicMapCellType;
                $node = 'org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCost'->new(($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT}, $basicGeographicMapCellPositionFactory->getAt($column, $row), ($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCostInfo'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCostInfo'))->new($raceTrackGeographicMapCellType->getTravelCost(), -1));
                $self->{costArray}->[$column]->[$row] = $node;
            }
        }
}


sub searchTotalPath {
    my ($self, $startPathFindingNodeList, $endPathFindingNodeList, $totalPaths) = @_;
    return $self->SUPER::searchTotalPath(@_[1..$#_]) if (@_ != 4 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::util::BasicArrayList')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::util::BasicArrayList'))) && __PACKAGE__->can('SUPER::searchTotalPath');
        try {
            return $self->search($startPathFindingNodeList->get(0), $endPathFindingNodeList->get(0));
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            $self->{logUtil}->put($commonStrings->{EXCEPTION}, $self, "search", $e);
            return $self->{basicArrayListUtil}->getImmutableInstance();
            } else { die $jexception; }}
}


# throws Exception
sub searchTotalPathN {
    my ($self, $startPathFindingNodeList, $endPathFindingNodeList, $totalPaths, $multipassState) = @_;
    return $self->SUPER::searchTotalPathN(@_[1..$#_]) if (@_ != 5 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::util::BasicArrayList')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::util::BasicArrayList'))) && __PACKAGE__->can('SUPER::searchTotalPathN');
        if ($multipassState->{step} == 0) {
            (++$multipassState->{step} > 2147483647 && ($multipassState->{step} = -2147483648));
        } elsif ($multipassState->{step} == 1) {
            $self->searchStart($startPathFindingNodeList->get(0), $endPathFindingNodeList->get(0), $multipassState);
        } elsif ($multipassState->{step} == 2) {
            return $self->searchN($startPathFindingNodeList->get(0), $endPathFindingNodeList->get(0), $multipassState);
        }
        return $self->{basicArrayListUtil}->getImmutableInstance();
}


# throws Exception
sub search {
    my ($self, $startPathFindingNode, $endPathFindingNode) = @_;
    return $self->SUPER::search(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::search');
        my $list = $self->findPath($startPathFindingNode->{geographicMapCellPosition}, $endPathFindingNode->{geographicMapCellPosition});
        my $pathList = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        $pathList->add($list);
        return $pathList;
}


# throws Exception
sub searchStart {
    my ($self, $startPathFindingNode, $endPathFindingNode, $multipassState) = @_;
    return $self->SUPER::searchStart(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::searchStart');
        $self->findPathStart($startPathFindingNode->{geographicMapCellPosition}, $endPathFindingNode->{geographicMapCellPosition}, $multipassState);
}


# throws Exception
sub searchN {
    my ($self, $startPathFindingNode, $endPathFindingNode, $multipassState) = @_;
    return $self->SUPER::searchN(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::searchN');
        my $list = $self->findPathEnd($startPathFindingNode->{geographicMapCellPosition}, $endPathFindingNode->{geographicMapCellPosition}, $multipassState);
        if (!defined($list)) {
            return $self->{basicArrayListUtil}->getImmutableInstance();
        }
        my $pathList = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        $pathList->add($list);
        $multipassState->{iteration} = 0;
        $multipassState->{step} = 0;
        return $pathList;
}


# throws Exception
sub findPath {
    my ($self, $start, $target) = @_;
    return $self->SUPER::findPath(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::media::graphics::geography::map::GeographicMapCellPosition')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::media::graphics::geography::map::GeographicMapCellPosition'))) && __PACKAGE__->can('SUPER::findPath');
        $self->{openPriorityQueue}->clear();
        $self->{closedSet}->clear();
        my $discoveryCalculation = 0;
        my $node = undef;
        my $targetColumn = $target->getColumn();
        my $targetRow = $target->getRow();
        my $sizeX = scalar(@{$self->{costArray}});
        my $sizeY = scalar(@{$self->{costArray}->[0]});
        for (my $column = 0; $column < $sizeX; $column++) {
            for (my $row = 0; $row < $sizeY; $row++) {
                $discoveryCalculation = do { use integer; $self->{mathUtil}->abs((((($column - $targetColumn) & 4294967295) ^ 2147483648) - 2147483648)) + $self->{mathUtil}->abs((((($row - $targetRow) & 4294967295) ^ 2147483648) - 2147483648)) };
                $node = $self->{costArray}->[$column]->[$row];
                $node->{pathFindingNodeCostInfoP}->{totalCostP} = 0;
                $node->{pathFindingNodeCostInfoP}->{costToEndP} = $discoveryCalculation;
            }
        }
        my $startNode = $self->{costArray}->[$start->getColumn()]->[$start->getRow()];
        $self->{openPriorityQueue}->add($startNode);
        my $geographicMapInterface = $self->{geographicMapInterface};
        my $basicGeographicMapCellPositionFactory = $geographicMapInterface->getGeographicMapCellPositionFactory();
        my $allBinaryTiledLayer = $geographicMapInterface->getAllBinaryTiledLayer();
        my $targetNode = $self->{costArray}->[$target->getColumn()]->[$target->getRow()];
        my $current = undef;
        while (1) {
            {;
            $current = $self->{openPriorityQueue}->poll();
            $self->{closedSet}->add($current);
            if (java::lang::Object::jequals($current, $targetNode)) {
                return $self->extractPath($start, $current);
            }
            my $neighbor = undef;
            my $neighborInfo = undef;
            my $calculatedCost = 0;
            for (my $column = (((($current->{geographicMapCellPosition}->getColumn() - 1) & 4294967295) ^ 2147483648) - 2147483648); $column < (((($current->{geographicMapCellPosition}->getColumn() + 2) & 4294967295) ^ 2147483648) - 2147483648); $column++) {
                for (my $row = (((($current->{geographicMapCellPosition}->getRow() - 1) & 4294967295) ^ 2147483648) - 2147483648); $row < (((($current->{geographicMapCellPosition}->getRow() + 2) & 4294967295) ^ 2147483648) - 2147483648); $row++) {
                    if ($column > 0 && $row > 0 && $column < $allBinaryTiledLayer->getColumns() && $row < $allBinaryTiledLayer->getRows() && $geographicMapInterface->isOnMap($basicGeographicMapCellPositionFactory->getAt($column, $row))) {
                        $neighbor = $self->{costArray}->[$column]->[$row];
                        if ($self->{closedSet}->contains($neighbor)) {
                            next;
                        }
                        $neighborInfo = $neighbor->{pathFindingNodeCostInfoP};
                        $calculatedCost = do { use integer; do { use integer; $neighborInfo->{costToEndP} + $neighborInfo->{costFromStartP} } + $current->{pathFindingNodeCostInfoP}->{totalCostP} };
                        if ($calculatedCost < $neighborInfo->{totalCostP} || !($self->{openPriorityQueue}->contains($neighbor))) {
                            $neighborInfo->{totalCostP} = $calculatedCost;
                            $neighbor->{parent} = $current;
                            if (!($self->{openPriorityQueue}->contains($neighbor))) {
                                if ($geographicMapInterface->isOfFourDirections($current->{geographicMapCellPosition}, $neighbor->{geographicMapCellPosition})) {
                                    $self->{openPriorityQueue}->add($neighbor);
                                }
                            }
                        }
                    }
                }
            }
            }
            last unless (!($self->{openPriorityQueue}->isEmpty()));
        }
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


# throws Exception
sub findPathStart {
    my ($self, $start, $target, $multipassState) = @_;
    return $self->SUPER::findPathStart(@_[1..$#_]) if (@_ != 4 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::media::graphics::geography::map::GeographicMapCellPosition')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::media::graphics::geography::map::GeographicMapCellPosition'))) && __PACKAGE__->can('SUPER::findPathStart');
        $self->{openPriorityQueue}->clear();
        $self->{closedSet}->clear();
        my $discoveryCalculation = 0;
        my $node = undef;
        my $targetColumn = $target->getColumn();
        my $targetRow = $target->getRow();
        my $sizeX = scalar(@{$self->{costArray}});
        my $sizeY = scalar(@{$self->{costArray}->[0]});
        for (my $column = 0; $column < $sizeX; $column++) {
            for (my $row = 0; $row < $sizeY; $row++) {
                $discoveryCalculation = do { use integer; $self->{mathUtil}->abs((((($column - $targetColumn) & 4294967295) ^ 2147483648) - 2147483648)) + $self->{mathUtil}->abs((((($row - $targetRow) & 4294967295) ^ 2147483648) - 2147483648)) };
                $node = $self->{costArray}->[$column]->[$row];
                $node->{pathFindingNodeCostInfoP}->{totalCostP} = 0;
                $node->{pathFindingNodeCostInfoP}->{costToEndP} = $discoveryCalculation;
            }
        }
        my $startNode = $self->{costArray}->[$start->getColumn()]->[$start->getRow()];
        $self->{openPriorityQueue}->add($startNode);
        (++$multipassState->{step} > 2147483647 && ($multipassState->{step} = -2147483648));
}


# throws Exception
sub findPathEnd {
    my ($self, $start, $target, $multipassState) = @_;
    return $self->SUPER::findPathEnd(@_[1..$#_]) if (@_ != 4 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::media::graphics::geography::map::GeographicMapCellPosition')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::media::graphics::geography::map::GeographicMapCellPosition'))) && __PACKAGE__->can('SUPER::findPathEnd');
        my $geographicMapInterface = $self->{geographicMapInterface};
        my $basicGeographicMapCellPositionFactory = $geographicMapInterface->getGeographicMapCellPositionFactory();
        my $allBinaryTiledLayer = $geographicMapInterface->getAllBinaryTiledLayer();
        my $targetNode = $self->{costArray}->[$target->getColumn()]->[$target->getRow()];
        my $current = undef;
        my $total = 0;
        while (1) {
            {;
            $current = $self->{openPriorityQueue}->poll();
            $self->{closedSet}->add($current);
            if (java::lang::Object::jequals($current, $targetNode)) {
                return $self->extractPath($start, $current);
            }
            my $neighbor = undef;
            my $neighborInfo = undef;
            my $calculatedCost = 0;
            for (my $column = (((($current->{geographicMapCellPosition}->getColumn() - 1) & 4294967295) ^ 2147483648) - 2147483648); $column < (((($current->{geographicMapCellPosition}->getColumn() + 2) & 4294967295) ^ 2147483648) - 2147483648); $column++) {
                for (my $row = (((($current->{geographicMapCellPosition}->getRow() - 1) & 4294967295) ^ 2147483648) - 2147483648); $row < (((($current->{geographicMapCellPosition}->getRow() + 2) & 4294967295) ^ 2147483648) - 2147483648); $row++) {
                    if ($column > 0 && $row > 0 && $column < $allBinaryTiledLayer->getColumns() && $row < $allBinaryTiledLayer->getRows() && $geographicMapInterface->isOnMap($basicGeographicMapCellPositionFactory->getAt($column, $row))) {
                        $neighbor = $self->{costArray}->[$column]->[$row];
                        if ($self->{closedSet}->contains($neighbor)) {
                            next;
                        }
                        $neighborInfo = $neighbor->{pathFindingNodeCostInfoP};
                        $calculatedCost = do { use integer; do { use integer; $neighborInfo->{costToEndP} + $neighborInfo->{costFromStartP} } + $current->{pathFindingNodeCostInfoP}->{totalCostP} };
                        if ($calculatedCost < $neighborInfo->{totalCostP} || !($self->{openPriorityQueue}->contains($neighbor))) {
                            $neighborInfo->{totalCostP} = $calculatedCost;
                            $neighbor->{parent} = $current;
                            if (!($self->{openPriorityQueue}->contains($neighbor))) {
                                if ($geographicMapInterface->isOfFourDirections($current->{geographicMapCellPosition}, $neighbor->{geographicMapCellPosition})) {
                                    $self->{openPriorityQueue}->add($neighbor);
                                }
                            }
                        }
                    }
                }
            }
            (++$total > 2147483647 && ($total = -2147483648));
            if ($total > 10) {
                return $self->{basicArrayListUtil}->getImmutableInstance();
            }
            }
            last unless (!($self->{openPriorityQueue}->isEmpty()));
        }
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub extractPath {
    my ($self, $start, $current) = @_;
    return $self->SUPER::extractPath(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::media::graphics::geography::map::GeographicMapCellPosition'))) && __PACKAGE__->can('SUPER::extractPath');
        my $path = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        while (!java::lang::Object::jsame(do { my $jc = $current->{parent}; $jc }, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT})
            ) {
            $path->add($current->{geographicMapCellPosition});
            $current = $current->{parent};
        }
        $path->add($start);
        $self->{basicArrayListUtil}->reverse($path);
        return $path;
}

use java::lang::Object ();
# lazy: use org::allbinary::game::layer::AllBinaryTiledLayer ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::math::MathUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::media::graphics::geography::map::BasicGeographicMap ();
# lazy: use org::allbinary::media::graphics::geography::map::BasicGeographicMapCellPositionFactory ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellPosition ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellType ();
# lazy: use org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMapCellType ();
# lazy: use org::allbinary::util::ABHashSet ();
# lazy: use org::allbinary::util::ABPriorityQueue ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::util::BasicArrayListUtil ();
use org::allbinary::media::graphics::geography::pathfinding::GeographicPathFinderBase ();
use org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCost ();
# lazy: use org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCostInfo ();

1;

