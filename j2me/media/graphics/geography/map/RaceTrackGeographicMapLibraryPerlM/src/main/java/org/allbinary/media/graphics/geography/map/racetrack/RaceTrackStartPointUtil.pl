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

package org::allbinary::media::graphics::geography::map::racetrack::RaceTrackStartPointUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


# throws Exception
sub get {
    my ($class, $geographicMapInterface, $pathFindingInfo, $index) = @_;
        my $list = $pathFindingInfo->getStartPathFindingNodeList();
        my $startPathFindingNode = $list->get($index);
        my $geographicMapCellPosition = $startPathFindingNode->{geographicMapCellPosition};
        my $point = $geographicMapCellPosition->getPoint();
        return ($java::lang::Object::jloaded{'org::allbinary::graphics::PointFactory'} // java::lang::Object::jload('org::allbinary::graphics::PointFactory'))->getInstance()->createXY($point->getX(), (((($point->getY() + $geographicMapInterface->getAllBinaryTiledLayer()->getHalfCellHeight()) & 4294967295) ^ 2147483648) - 2147483648));
}

use java::lang::Object ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::graphics::GPoint ();
# lazy: use org::allbinary::graphics::PointFactory ();
# lazy: use org::allbinary::media::graphics::geography::map::BasicGeographicMap ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellPosition ();
# lazy: use org::allbinary::media::graphics::geography::pathfinding::PathFindingInfo ();
# lazy: use org::allbinary::media::graphics::geography::pathfinding::PathFindingNode ();

1;

