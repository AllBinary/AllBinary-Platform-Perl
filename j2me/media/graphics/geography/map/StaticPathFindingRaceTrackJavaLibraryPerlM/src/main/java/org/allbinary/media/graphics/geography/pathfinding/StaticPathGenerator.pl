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

package org::allbinary::media::graphics::geography::pathfinding::StaticPathGenerator;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::media::graphics::geography::pathfinding::PathGeneratorInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{basicArrayListUtil} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListUtil'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListUtil'))->getInstance();
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put("Using Static Path Finding", $self, ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance()->{CONSTRUCTOR});
    return $self;
}


# throws Exception
sub init {
    my ($self, $geographicMapInterface, $totalPaths) = @_;
}


# throws Exception
sub getGeographicMapCellPositionListFromBasicGeographicMapCellPositionList {
    my ($self, $geographicMapCellPositionFactory, $pathList) = @_;
        my $list = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        my $size = $pathList->size();
        my $basicGeographicMapCellPosition = undef;
        my $geographicMapCellPosition = undef;
        for (my $index = 0; $index < $size; $index++) {
            $basicGeographicMapCellPosition = $pathList->get($index);
            $geographicMapCellPosition = $geographicMapCellPositionFactory->getAt($basicGeographicMapCellPosition->getColumn(), $basicGeographicMapCellPosition->getRow());
            $list->add($geographicMapCellPosition);
        }
        return $list;
}


# throws Exception
sub createList {
    my ($self, $geographicMapInterface, $geographicMapCellHistory, $pathFindingInfo, $totalPaths) = @_;
        my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
        try {
            my $pathCacheFactory = ($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::pathfinding::PathCacheFactory'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::pathfinding::PathCacheFactory'))->getInstance();
            my $mapIdInteger = $geographicMapInterface->getAllBinaryTiledLayer()->getDataId();
            my $list = $pathCacheFactory->getOrCreate($mapIdInteger);
            if (java::lang::Object::jsame($list, $self->{basicArrayListUtil}->getImmutableInstance())
            ) {
                $list = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
                my $smallIntegerSingletonFactory = ($java::lang::Object::jloaded{'org::allbinary::logic::math::SmallIntegerSingletonFactory'} // java::lang::Object::jload('org::allbinary::logic::math::SmallIntegerSingletonFactory'))->getInstance();
                my $geographicMapCellPositionFactory = $geographicMapInterface->getGeographicMapCellPositionFactory();
                my $id = ((((($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::map::PathData'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::map::PathData'))->getInstance()->{OFFSET} + int($mapIdInteger // java::lang::Object::jnpe())) & 4294967295) ^ 2147483648) - 2147483648);
                my $basicList = $pathCacheFactory->getOrCreate($smallIntegerSingletonFactory->getAt($id));
                my $size = $basicList->size();
                my $pathList = undef;
                for (my $index = 0; $index < $size; $index++) {
                    $pathList = $self->getGeographicMapCellPositionListFromBasicGeographicMapCellPositionList($geographicMapCellPositionFactory, $basicList->get($index));
                    $list->add($pathList);
                }
                $pathCacheFactory->add($mapIdInteger, $list);
                $pathCacheFactory->remove($smallIntegerSingletonFactory->getAt($id));
            }
            $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append("Using Cached Path(s): ")->append(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->toString($list))), $self, $commonStrings->{GET_INSTANCE});
            return $list;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($commonStrings->{EXCEPTION}, $self, $commonStrings->{GET_INSTANCE}, $e);
            return ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
            } else { die $jexception; }}
}

use java::lang::Object ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::communication::log::PreLogUtil ();
# lazy: use org::allbinary::graphics::CellPosition ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::math::SmallIntegerSingletonFactory ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::media::graphics::geography::map::BasicGeographicMap ();
# lazy: use org::allbinary::media::graphics::geography::map::BasicGeographicMapCellPositionFactory ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellHistory ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellPosition ();
# lazy: use org::allbinary::media::graphics::geography::map::PathData ();
# lazy: use org::allbinary::util::BasicArrayListUtil ();
use org::allbinary::media::graphics::geography::pathfinding::PathGeneratorInterface ();
# lazy: use org::allbinary::media::graphics::geography::pathfinding::PathCacheFactory ();

1;

