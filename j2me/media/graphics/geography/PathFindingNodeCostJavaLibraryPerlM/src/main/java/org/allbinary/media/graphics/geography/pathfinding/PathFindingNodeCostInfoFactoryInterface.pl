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

# Java interface
package org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCostInfoFactoryInterface;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCostInfoFactoryBaseInterface';



# throws Exception
sub getInstance_j4 {
    my ($self, $comingFromGeographicMapCellPosition, $geographicMapCellPosition, $costFromStart, $costToEnd) = @_;
    die "abstract method getInstance";
}


sub getInstance_j2 {
    my ($self, $comingFromGeographicMapCellPosition, $geographicMapCellPosition) = @_;
    die "abstract method getInstance";
}

sub getInstance {
    my ($invocant, @arguments) = @_;
    return getInstance_j4($invocant, @arguments) if scalar(@arguments) == 4;
    return getInstance_j2($invocant, @arguments) if scalar(@arguments) == 2;
    return $invocant->SUPER::getInstance(@arguments) if __PACKAGE__->can('SUPER::getInstance');
    die "No method getInstance takes " . scalar(@arguments) . " arguments";
}


sub getTotalCost {
    my ($self, $comingFromGeographicMapCellPosition, $geographicMapCellPosition) = @_;
    return $self->SUPER::getTotalCost(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::media::graphics::geography::map::GeographicMapCellPosition')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::media::graphics::geography::map::GeographicMapCellPosition'))) && __PACKAGE__->can('SUPER::getTotalCost');
    die "abstract method getTotalCost";
}

# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellPosition ();
use org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCostInfoFactoryBaseInterface ();

1;

