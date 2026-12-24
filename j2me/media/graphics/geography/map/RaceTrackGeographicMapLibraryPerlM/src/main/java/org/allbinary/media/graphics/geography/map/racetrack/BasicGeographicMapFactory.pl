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

package org::allbinary::media::graphics::geography::map::racetrack::BasicGeographicMapFactory;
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
sub getInstance {
    my ($self, $raceTrackInfo, $raceTrackData, $tiledLayerFactoryInterface, $geographicMapCellPositionFactoryInterface, $geographicMapCellTypeFactory) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::map::BasicGeographicMap'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::map::BasicGeographicMap'))->new(($java::lang::Object::jloaded{'org::allbinary::logic::math::SmallIntegerSingletonFactory'} // java::lang::Object::jload('org::allbinary::logic::math::SmallIntegerSingletonFactory'))->getInstance()->getAt(((((int($raceTrackInfo->getId() // java::lang::Object::jnpe()) + 100 + 1) & 4294967295) ^ 2147483648) - 2147483648)), $raceTrackInfo->getName(), $raceTrackData->getCellTypeIdToGeographicMapCellTypeArray(), $tiledLayerFactoryInterface->getMiniInstance($raceTrackData), ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{CLEAR_COLOR}, ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{CLEAR_COLOR}, $geographicMapCellPositionFactoryInterface, ($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::map::GeographicMapCellPositionBaseFactory'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::map::GeographicMapCellPositionBaseFactory'))->new(), $geographicMapCellTypeFactory);
}

use java::lang::Object ();
# lazy: use org::allbinary::graphics::color::BasicColorFactory ();
# lazy: use org::allbinary::logic::math::SmallIntegerSingletonFactory ();
# lazy: use org::allbinary::media::graphics::geography::map::BasicGeographicMap ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellPositionBaseFactory ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellPositionFactoryInterface ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellTypeFactory ();

1;

