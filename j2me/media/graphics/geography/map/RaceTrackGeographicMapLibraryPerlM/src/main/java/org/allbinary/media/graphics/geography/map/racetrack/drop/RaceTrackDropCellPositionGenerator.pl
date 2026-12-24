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

package org::allbinary::media::graphics::geography::map::racetrack::drop::RaceTrackDropCellPositionGenerator;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::media::graphics::geography::map::drop::BaseDropCellPositionGenerator';


sub _init_fields {
    my ($self) = @_;
    $self->{list} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    $self->{timeDelayHelper} = undef unless exists $self->{timeDelayHelper};
    $self->{STRAIGHTAWAY} = 4;
    $self->{raceTrackGeographicMap} = ($org::allbinary::media::graphics::geography::map::racetrack::NullRaceTrackGeographicMap::NULL_RACE_TRACK_GEOGRAPHIC_MAP // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::map::racetrack::NullRaceTrackGeographicMap', 'NULL_RACE_TRACK_GEOGRAPHIC_MAP'));
    $self->{raceTrackGeographicMapCellTypeFactory} = ($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::map::GeographicMapCellTypeFactory'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::map::GeographicMapCellTypeFactory'))->getInstance();
    $self->{basicArrayListUtil} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListUtil'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListUtil'))->getInstance();
}


sub new {
    my ($class) = @_;
    @{$java::lang::Object::jpre{$class}}{'STRAIGHTAWAY'} = (0); my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{timeDelayHelper} = ($java::lang::Object::jloaded{'org::allbinary::time::TimeDelayHelper'} // java::lang::Object::jload('org::allbinary::time::TimeDelayHelper'))->new(10000);
    return $self;
}


sub init {
    my ($self) = @_;
    return $self->SUPER::init(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::init');
        $self->{list}->clear();
}


# throws Exception
sub isDropAllowedAt {
    my ($self, $geographicMapCellPosition) = @_;
    return $self->SUPER::isDropAllowedAt(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::media::graphics::geography::map::GeographicMapCellPosition'))) && __PACKAGE__->can('SUPER::isDropAllowedAt');
        my $raceTrackGeographicMapCellType = $self->{raceTrackGeographicMap}->getCellTypeAt($geographicMapCellPosition);
        my $raceTrackGeographicMapCellTypeFactory = $self->{raceTrackGeographicMapCellTypeFactory};
        if (java::lang::Object::jsame($raceTrackGeographicMapCellType, $raceTrackGeographicMapCellTypeFactory->{HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE})
             || java::lang::Object::jsame($raceTrackGeographicMapCellType, $raceTrackGeographicMapCellTypeFactory->{VERTICAL_STRAIGHT_ROAD_CELL_TYPE})
            ) {
            return 1;
        }
        return 0;
}


# throws Exception
sub update {
    my ($self, $allBinaryGameLayerManager, $geographicMapInterface) = @_;
    return $self->SUPER::update(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::AllBinaryGameLayerManager')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::media::graphics::geography::map::BasicGeographicMap'))) && __PACKAGE__->can('SUPER::update');
        $self->init();
        my $baseRaceTrackGeographicMap = $geographicMapInterface;
        $self->{raceTrackGeographicMap} = $baseRaceTrackGeographicMap;
        $self->{raceTrackGeographicMapCellTypeFactory} = $baseRaceTrackGeographicMap->getGeographicMapCellTypeFactory();
        my $roadGeographicMapCellHistory = ($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::map::racetrack::RaceTrackRoadsGeographicMapCellHistoryFactory'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::map::racetrack::RaceTrackRoadsGeographicMapCellHistoryFactory'))->getInstance();
        my $trackedList = $roadGeographicMapCellHistory->getTracked();
        my $geographicMapCellPosition = undef;
        my $lastIndex = (((($trackedList->size() - 1) & 4294967295) ^ 2147483648) - 2147483648);
        my $total = 0;
        my $ahead = 0;
        for (my $index = $lastIndex; $index > 0; $index--) {
            $geographicMapCellPosition = $trackedList->get($index);
            $total = 0;
            $ahead = $index;
            while ($self->isDropAllowedAt($trackedList->get($ahead))) {
                (++$total > 2147483647 && ($total = -2147483648));
                if ($total > $self->{STRAIGHTAWAY}) {
                    $self->{list}->add($geographicMapCellPosition);
                    last;
                }
                (++$ahead > 2147483647 && ($ahead = -2147483648));
                if ($ahead > $lastIndex) {
                    last;
                }
            }
        }
        my $size = $self->{list}->size();
        for (my $index = (((($size - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
            $self->drop($allBinaryGameLayerManager, $index);
        }
}


# throws Exception
sub processTick {
    my ($self, $allBinaryLayerManager) = @_;
    return $self->SUPER::processTick(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayerManager'))) && __PACKAGE__->can('SUPER::processTick');
        if ($self->{timeDelayHelper}->isTime(($java::lang::Object::jloaded{'org::allbinary::time::GameTickTimeDelayHelperFactory'} // java::lang::Object::jload('org::allbinary::time::GameTickTimeDelayHelperFactory'))->getInstance()->{startTime})) {
            my $index = $self->{basicArrayListUtil}->getRandomIndex($self->{list});
            $self->drop($allBinaryLayerManager, $index);
        }
}


# throws Exception
sub drop {
    my ($self, $allBinaryLayerManager, $index) = @_;
    return $self->SUPER::drop(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayerManager'))) && __PACKAGE__->can('SUPER::drop');
        die java::lang::Throwable::jnew('java::lang::Exception', ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance()->{NOT_IMPLEMENTED});
}

use java::lang::Object ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::util::BasicArrayListUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::game::layer::AllBinaryGameLayerManager ();
# lazy: use org::allbinary::layer::AllBinaryLayerManager ();
# lazy: use org::allbinary::media::graphics::geography::map::BasicGeographicMap ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellHistory ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellPosition ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellTypeFactory ();
use org::allbinary::media::graphics::geography::map::drop::BaseDropCellPositionGenerator ();
# lazy: use org::allbinary::media::graphics::geography::map::racetrack::BaseRaceTrackGeographicMap ();
use org::allbinary::media::graphics::geography::map::racetrack::NullRaceTrackGeographicMap ();
# lazy: use org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMapCellType ();
# lazy: use org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMapCellTypeFactory ();
# lazy: use org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMapInterface ();
# lazy: use org::allbinary::media::graphics::geography::map::racetrack::RaceTrackRoadsGeographicMapCellHistoryFactory ();
# lazy: use org::allbinary::time::GameTickTimeDelayHelperFactory ();
# lazy: use org::allbinary::time::TimeDelayHelper ();

1;

