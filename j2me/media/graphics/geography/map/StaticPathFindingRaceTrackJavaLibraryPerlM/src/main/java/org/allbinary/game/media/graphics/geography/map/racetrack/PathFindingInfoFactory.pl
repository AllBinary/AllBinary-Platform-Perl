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

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::game::media::graphics::geography::map::racetrack::PathFindingInfoFactory'->new() };


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::media::graphics::geography::map::racetrack::PathFindingInfoFactory::instance;
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    return $self;
}


# throws Exception
sub getInstancePathFindingInfo {
    my ($self, $geographicMapInterface, $graphArray) = @_;
    return $self->SUPER::getInstancePathFindingInfo(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::media::graphics::geography::map::BasicGeographicMap'))) && __PACKAGE__->can('SUPER::getInstancePathFindingInfo');
        my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
        ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put($commonStrings->{START}, $self, $commonStrings->{GET_INSTANCE});
        my $pathFindingInfo = ($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::pathfinding::PathFindingInfo'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::pathfinding::PathFindingInfo'))->new(($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCostInfoFactoryBase'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCostInfoFactoryBase'))->new(), ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListS'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListS'))->new(1), ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListS'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListS'))->new(1));
        ($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::map::racetrack::RaceTrackRoadsGeographicMapCellHistoryFactory'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::map::racetrack::RaceTrackRoadsGeographicMapCellHistoryFactory'))->getInstance()->init();
        $self->init($geographicMapInterface, $pathFindingInfo, $graphArray);
        return $pathFindingInfo;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::communication::log::PreLogUtil ();
# lazy: use org::allbinary::media::graphics::geography::map::BasicGeographicMap ();
use org::allbinary::media::graphics::geography::map::racetrack::BasePathFindingInfoFactory ();
# lazy: use org::allbinary::media::graphics::geography::map::racetrack::RaceTrackRoadsGeographicMapCellHistoryFactory ();
# lazy: use org::allbinary::media::graphics::geography::pathfinding::PathFindingInfo ();
# lazy: use org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCostInfoFactoryBase ();
# lazy: use org::allbinary::util::BasicArrayListS ();

1;

