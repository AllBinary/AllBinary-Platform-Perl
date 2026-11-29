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
    $self->{list} = 'org::allbinary::util::BasicArrayListD'->new();
    $self->{timeDelayHelper} = undef unless exists $self->{timeDelayHelper};
    $self->{STRAIGHTAWAY} = 4;
    $self->{raceTrackGeographicMap} = ($org::allbinary::media::graphics::geography::map::racetrack::NullRaceTrackGeographicMap::NULL_RACE_TRACK_GEOGRAPHIC_MAP // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::map::racetrack::NullRaceTrackGeographicMap', 'NULL_RACE_TRACK_GEOGRAPHIC_MAP'));
    $self->{raceTrackGeographicMapCellTypeFactory} = 'org::allbinary::media::graphics::geography::map::GeographicMapCellTypeFactory'->getInstance();
    $self->{basicArrayListUtil} = 'org::allbinary::util::BasicArrayListUtil'->getInstance();
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{timeDelayHelper} = 'org::allbinary::time::TimeDelayHelper'->new(10000);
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
        my $roadGeographicMapCellHistory = 'org::allbinary::media::graphics::geography::map::racetrack::RaceTrackRoadsGeographicMapCellHistoryFactory'->getInstance();
        my $trackedList = $roadGeographicMapCellHistory->getTracked();
        my $geographicMapCellPosition = undef;
        my $lastIndex = $trackedList->size() - 1;
        my $total = 0;
        my $ahead = 0;
        for (my $index = $lastIndex; $index > 0; $index--) {
            $geographicMapCellPosition = $trackedList->get($index);
            $total = 0;
            $ahead = $index;
            while ($self->isDropAllowedAt($trackedList->get($ahead))) {
                $total++;
                if ($total > $self->{STRAIGHTAWAY}) {
                    $self->{list}->add($geographicMapCellPosition);
                    last;
                }
                $ahead++;
                if ($ahead > $lastIndex) {
                    last;
                }
            }
        }
        my $size = $self->{list}->size();
        for (my $index = $size - 1; $index >= 0; $index--) {
            $self->drop($allBinaryGameLayerManager, $index);
        }
}


# throws Exception
sub processTick {
    my ($self, $allBinaryLayerManager) = @_;
    return $self->SUPER::processTick(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayerManager'))) && __PACKAGE__->can('SUPER::processTick');
        if ($self->{timeDelayHelper}->isTime('org::allbinary::time::GameTickTimeDelayHelperFactory'->getInstance()->{startTime})) {
            my $index = $self->{basicArrayListUtil}->getRandomIndex($self->{list});
            $self->drop($allBinaryLayerManager, $index);
        }
}


# throws Exception
sub drop {
    my ($self, $allBinaryLayerManager, $index) = @_;
    return $self->SUPER::drop(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayerManager'))) && __PACKAGE__->can('SUPER::drop');
        die ('org::allbinary::string::CommonStrings'->getInstance()->{NOT_IMPLEMENTED});
}

use java::lang::Object ();
use org::allbinary::util::BasicArrayList ();
use org::allbinary::util::BasicArrayListD ();
use org::allbinary::util::BasicArrayListUtil ();
use org::allbinary::string::CommonStrings ();
use org::allbinary::game::layer::AllBinaryGameLayerManager ();
use org::allbinary::layer::AllBinaryLayerManager ();
use org::allbinary::media::graphics::geography::map::BasicGeographicMap ();
use org::allbinary::media::graphics::geography::map::GeographicMapCellHistory ();
use org::allbinary::media::graphics::geography::map::GeographicMapCellPosition ();
use org::allbinary::media::graphics::geography::map::GeographicMapCellTypeFactory ();
use org::allbinary::media::graphics::geography::map::drop::BaseDropCellPositionGenerator ();
use org::allbinary::media::graphics::geography::map::racetrack::BaseRaceTrackGeographicMap ();
use org::allbinary::media::graphics::geography::map::racetrack::NullRaceTrackGeographicMap ();
use org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMapCellType ();
use org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMapCellTypeFactory ();
use org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMapInterface ();
use org::allbinary::media::graphics::geography::map::racetrack::RaceTrackRoadsGeographicMapCellHistoryFactory ();
use org::allbinary::time::GameTickTimeDelayHelperFactory ();
use org::allbinary::time::TimeDelayHelper ();

1;

