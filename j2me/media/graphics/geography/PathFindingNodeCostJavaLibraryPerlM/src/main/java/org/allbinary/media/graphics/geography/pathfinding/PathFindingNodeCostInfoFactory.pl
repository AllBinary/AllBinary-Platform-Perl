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

package org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCostInfoFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCostInfoFactoryBase';


sub _init_fields {
    my ($self) = @_;
    $self->{pathFindingNodeCostInfoAdjacencyList} = undef unless exists $self->{pathFindingNodeCostInfoAdjacencyList};
}


sub new {
    my ($class, $max) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{pathFindingNodeCostInfoAdjacencyList} = [map { [(undef) x ($max)] } 1 .. ($max)];
    return $self;
}


# throws Exception
sub create {
    my ($self, $geographicMapInterface, $goingToGeographicMapCellPosition, $geographicMapCellPosition, $costFromStart, $costToEnd) = @_;
    return $self->SUPER::create(@_[1..$#_]) if (@_ != 6 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::media::graphics::geography::map::BasicGeographicMap')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::media::graphics::geography::map::GeographicMapCellPosition')) || (defined($_[3]) && !UNIVERSAL::isa($_[3], 'org::allbinary::media::graphics::geography::map::GeographicMapCellPosition'))) && __PACKAGE__->can('SUPER::create');
        $self->getInstance($goingToGeographicMapCellPosition, $geographicMapCellPosition, $costFromStart, $costToEnd);
}


# throws Exception
sub getInstance_j4 {
    my ($self, $goingToGeographicMapCellPosition, $geographicMapCellPosition, $costFromStart, $costToEnd) = @_;
        my $pathFindingNodeCostInfo = $self->getInstance($goingToGeographicMapCellPosition, $geographicMapCellPosition);
        if (!defined($pathFindingNodeCostInfo)) {
            $pathFindingNodeCostInfo = ($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCostInfo'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCostInfo'))->new($costFromStart, $costToEnd);
            $pathFindingNodeCostInfo->setCalculatedTotalCost();
            $self->{pathFindingNodeCostInfoAdjacencyList}->[$geographicMapCellPosition->getId()]->[$goingToGeographicMapCellPosition->getId()] = $pathFindingNodeCostInfo;
        } else {
            $pathFindingNodeCostInfo->setCostFromStart($costFromStart);
            $pathFindingNodeCostInfo->setCostToEnd($costToEnd);
            $pathFindingNodeCostInfo->setCalculatedTotalCost();
        }
        return $pathFindingNodeCostInfo;
}


sub getInstance_j2 {
    my ($self, $goingToFromGeographicMapCellPosition, $geographicMapCellPosition) = @_;
        return $self->{pathFindingNodeCostInfoAdjacencyList}->[$geographicMapCellPosition->getId()]->[$goingToFromGeographicMapCellPosition->getId()];
}

sub getInstance {
    my ($invocant, @arguments) = @_;
    return getInstance_j4($invocant, @arguments) if scalar(@arguments) == 4;
    return getInstance_j2($invocant, @arguments) if scalar(@arguments) == 2;
    return $invocant->SUPER::getInstance(@arguments) if __PACKAGE__->can('SUPER::getInstance');
    die "No method getInstance takes " . scalar(@arguments) . " arguments";
}


sub getTotalCost {
    my ($self, $geographicMapInterface, $comingFromGeographicMapCellPosition, $geographicMapCellPosition) = @_;
    return $self->SUPER::getTotalCost(@_[1..$#_]) if (@_ != 4 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::media::graphics::geography::map::BasicGeographicMap')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::media::graphics::geography::map::GeographicMapCellPosition')) || (defined($_[3]) && !UNIVERSAL::isa($_[3], 'org::allbinary::media::graphics::geography::map::GeographicMapCellPosition'))) && __PACKAGE__->can('SUPER::getTotalCost');
        return $self->getInstance($comingFromGeographicMapCellPosition, $geographicMapCellPosition)->{totalCostP};
}

use java::lang::Object ();
# lazy: use org::allbinary::media::graphics::geography::map::BasicGeographicMap ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellPosition ();
use org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCostInfoFactoryBase ();
# lazy: use org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCostInfo ();

1;

