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

package org::allbinary::media::graphics::geography::map::racetrack::TiledLayerFactory;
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


sub getInstance {
    my ($self, $raceTrackData) = @_;
        my $mapArray = $raceTrackData->getMapArray();
        return ($java::lang::Object::jloaded{'javax::microedition::lcdui::game::TiledLayer'} // java::lang::Object::jload('javax::microedition::lcdui::game::TiledLayer'))->new(scalar(@{$mapArray->[0]}), scalar(@{$mapArray}), $raceTrackData->getTileSetImage(), $raceTrackData->getCellWidth(), $raceTrackData->getCellHeight());
}


sub getMiniInstance {
    my ($self, $raceTrackData) = @_;
        my $mapArray = $raceTrackData->getMapArray();
        return ($java::lang::Object::jloaded{'javax::microedition::lcdui::game::TiledLayer'} // java::lang::Object::jload('javax::microedition::lcdui::game::TiledLayer'))->new(scalar(@{$mapArray->[0]}), scalar(@{$mapArray}), $raceTrackData->getMiniTileSetImage(), $raceTrackData->getMiniCellWidth(), $raceTrackData->getMiniCellHeight());
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::game::TiledLayer ();

1;

