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

package org::allbinary::game::layer::AllBinaryTiledLayerFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::media::graphics::geography::map::racetrack::AllBinaryTiledLayerFactoryInterface';


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


# throws Exception
sub getInstance {
    my ($self, $raceTrackInfo, $raceTrackData) = @_;
        my $allbinaryTiledLayer = undef;
        my $tiledLayer = ($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::map::racetrack::TiledLayerFactory'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::map::racetrack::TiledLayerFactory'))->new()->getInstance($raceTrackData);
        $allbinaryTiledLayer = ($java::lang::Object::jloaded{'org::allbinary::game::layer::AllBinaryJ2METiledLayer'} // java::lang::Object::jload('org::allbinary::game::layer::AllBinaryJ2METiledLayer'))->new($raceTrackData->getId(), $tiledLayer, $raceTrackData->getMapArray(), int(($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{RED} // java::lang::Object::jnpe()));
        $allbinaryTiledLayer->setCells($raceTrackData->getMapArray());
        return $allbinaryTiledLayer;
}


# throws Exception
sub getMiniInstance {
    my ($self, $raceTrackData) = @_;
        my $smallIntegerSingletonFactory = ($java::lang::Object::jloaded{'org::allbinary::logic::math::SmallIntegerSingletonFactory'} // java::lang::Object::jload('org::allbinary::logic::math::SmallIntegerSingletonFactory'))->getInstance();
        my $tiledLayer = ($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::map::racetrack::TiledLayerFactory'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::map::racetrack::TiledLayerFactory'))->new()->getMiniInstance($raceTrackData);
        my $allbinaryTiledLayer = ($java::lang::Object::jloaded{'org::allbinary::game::layer::AllBinaryJ2METiledLayer'} // java::lang::Object::jload('org::allbinary::game::layer::AllBinaryJ2METiledLayer'))->new($smallIntegerSingletonFactory->getAt(((((int($raceTrackData->getId() // java::lang::Object::jnpe()) + 100 + 1) & 4294967295) ^ 2147483648) - 2147483648)), $tiledLayer, $raceTrackData->getMapArray(), int(($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{RED} // java::lang::Object::jnpe()));
        $allbinaryTiledLayer->setCells($raceTrackData->getMapArray());
        return $allbinaryTiledLayer;
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::game::TiledLayer ();
# lazy: use org::allbinary::graphics::color::BasicColorFactory ();
# lazy: use org::allbinary::logic::math::SmallIntegerSingletonFactory ();
use org::allbinary::media::graphics::geography::map::racetrack::AllBinaryTiledLayerFactoryInterface ();
# lazy: use org::allbinary::media::graphics::geography::map::racetrack::RaceTrackData ();
# lazy: use org::allbinary::media::graphics::geography::map::racetrack::RaceTrackInfo ();
# lazy: use org::allbinary::media::graphics::geography::map::racetrack::TiledLayerFactory ();
# lazy: use org::allbinary::game::layer::AllBinaryJ2METiledLayer ();

1;

