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

package org::allbinary::media::graphics::geography::map::racetrack::drop::RaceTrackAdjacentDropCellPositionGenerator;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::media::graphics::geography::map::racetrack::drop::RaceTrackDropCellPositionGenerator';

tie our $SINGLETON, 'java::lang::LazyStatic', sub { 'org::allbinary::media::graphics::geography::map::racetrack::drop::RaceTrackAdjacentDropCellPositionGenerator'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{layerCoveringCellPositionsUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::geographic::map::LayerCoveringCellPositionsUtil'} // java::lang::Object::jload('org::allbinary::game::layer::geographic::map::LayerCoveringCellPositionsUtil'))->getInstance();
    $self->{groupCommonFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::identification::GroupCommonFactory'} // java::lang::Object::jload('org::allbinary::game::identification::GroupCommonFactory'))->getInstance();
    $self->{surroundingCellPositions} = [(undef) x (4)];
    $self->{hashtable} = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashtable();
    $self->{geographicMapDirectionUtil} = ($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::map::GeographicMapDirectionUtil'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::map::GeographicMapDirectionUtil'))->getInstance();
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::media::graphics::geography::map::racetrack::drop::RaceTrackAdjacentDropCellPositionGenerator::SINGLETON;
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
    return $self;
}


# throws Exception
sub getFirstNonRoadAdjacentCellPosition {
    my ($self, $column, $row) = @_;
    return $self->SUPER::getFirstNonRoadAdjacentCellPosition(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::getFirstNonRoadAdjacentCellPosition');
        my $nonRoadGeographicMapCellPosition = ($org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'));
        my $geographicMapCellPositionFactory = $self->{raceTrackGeographicMap}->getGeographicMapCellPositionFactory();
        do { my $ja = $self->{surroundingCellPositions}; my $ji = 0; $ja->[$ji] = $geographicMapCellPositionFactory->getAt($column, (((($row - 1) & 4294967295) ^ 2147483648) - 2147483648)) };
        do { my $ja = $self->{surroundingCellPositions}; my $ji = 1; $ja->[$ji] = $geographicMapCellPositionFactory->getAt($column, (((($row + 1) & 4294967295) ^ 2147483648) - 2147483648)) };
        do { my $ja = $self->{surroundingCellPositions}; my $ji = 2; $ja->[$ji] = $geographicMapCellPositionFactory->getAt((((($column - 1) & 4294967295) ^ 2147483648) - 2147483648), $row) };
        do { my $ja = $self->{surroundingCellPositions}; my $ji = 3; $ja->[$ji] = $geographicMapCellPositionFactory->getAt((((($column + 1) & 4294967295) ^ 2147483648) - 2147483648), $row) };
        my $baseRaceTrackGeographicMap = $self->{raceTrackGeographicMap};
        my $raceTrackGeographicMapCellTypeFactory = $baseRaceTrackGeographicMap->getGeographicMapCellTypeFactory();
        my $geographicMapCellPosition = undef;
        my $raceTrackGeographicMapCellType = undef;
        for (my $index = scalar(@{$self->{surroundingCellPositions}}); (--$index < -2147483648 ? ($index = 2147483647) : $index) >= 0; ) {
            $geographicMapCellPosition = $self->{surroundingCellPositions}->[$index];
            $raceTrackGeographicMapCellType = $self->{raceTrackGeographicMap}->getCellTypeAt($geographicMapCellPosition);
            if (!($raceTrackGeographicMapCellTypeFactory->isPath($raceTrackGeographicMapCellType))) {
                $nonRoadGeographicMapCellPosition = $geographicMapCellPosition;
                last;
            }
        }
        return $nonRoadGeographicMapCellPosition;
}


# throws Exception
sub update {
    my ($self, $allBinaryGameLayerManager, $geographicMapInterface) = @_;
    return $self->SUPER::update(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::AllBinaryGameLayerManager')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::media::graphics::geography::map::BasicGeographicMap'))) && __PACKAGE__->can('SUPER::update');
        $self->{hashtable}->put(($org::allbinary::game::layer::AllBinaryGameLayerManager::ID // java::lang::Object::jstatic('org::allbinary::game::layer::AllBinaryGameLayerManager', 'ID')), $allBinaryGameLayerManager);
        $self->SUPER::update($allBinaryGameLayerManager, $geographicMapInterface);
}


# throws Exception
sub drop {
    my ($self, $allBinaryLayerManager, $index) = @_;
    return $self->SUPER::drop(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayerManager'))) && __PACKAGE__->can('SUPER::drop');
        my $geographicMapCellPosition = $self->{list}->get($index);
        my $randomGeographicMapCellPosition = $self->getFirstNonRoadAdjacentCellPosition($geographicMapCellPosition->getColumn(), $geographicMapCellPosition->getRow());
        if (!defined($randomGeographicMapCellPosition)) {
            return;
        }
        my $dropCellPositionHistory = ($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::map::drop::DropCellPositionHistory'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::map::drop::DropCellPositionHistory'))->getInstance();
        if (!($dropCellPositionHistory->isCellPositionWithDrop($geographicMapCellPosition))) {
            my $direction = $self->{geographicMapDirectionUtil}->getDirectionFromCellPositionToAdjacentCellPosition($randomGeographicMapCellPosition, $geographicMapCellPosition);
            my $objectCanBeNull = $self->{hashtable}->get($self->{groupCommonFactory}->{ID});
            if (defined($objectCanBeNull)) {
            } else {
                $self->{hashtable}->put($self->{groupCommonFactory}->{ID}, ($java::lang::Object::jloaded{'org::allbinary::game::identification::BasicGroupFactory'} // java::lang::Object::jload('org::allbinary::game::identification::BasicGroupFactory'))->getInstance()->{NONE_ARRAY});
            }
            $self->{hashtable}->put(($java::lang::Object::jloaded{'org::allbinary::direction::DirectionFactory'} // java::lang::Object::jload('org::allbinary::direction::DirectionFactory'))->getInstance()->{NAME}, $direction);
            my $point = $randomGeographicMapCellPosition->getPoint();
            my $x = $point->getX();
            my $y = $point->getY();
            my $z = $point->getZ();
            my $layerInterface = ($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::map::racetrack::drop::RaceTrackAdjacentDropLayerFactory'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::map::racetrack::drop::RaceTrackAdjacentDropLayerFactory'))->getInstance()->getRandomInstance()->getNextInstance($self->{hashtable}, $x, $y, $z);
            my $baseRaceTrackGeographicMap = $self->{raceTrackGeographicMap};
            my $list = $self->{layerCoveringCellPositionsUtil}->getAll($baseRaceTrackGeographicMap, $randomGeographicMapCellPosition, $layerInterface, ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new());
            if ($dropCellPositionHistory->anyCellPositionWithDrop($list)) {
                return;
            }
            my $geographicMapCellType = undef;
            for (my $index2 = $list->size(); (--$index2 < -2147483648 ? ($index2 = 2147483647) : $index2) >= 0; ) {
                $geographicMapCellType = $self->{raceTrackGeographicMap}->getCellTypeAt($list->get($index2));
                if ($self->{raceTrackGeographicMapCellTypeFactory}->isPath($geographicMapCellType)) {
                    return;
                }
            }
            $dropCellPositionHistory->addAll($list, $layerInterface);
            $allBinaryLayerManager->append($layerInterface);
        }
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::game::identification::GroupCommonFactory ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::direction::Direction ();
# lazy: use org::allbinary::direction::DirectionFactory ();
# lazy: use org::allbinary::game::identification::BasicGroupFactory ();
use org::allbinary::game::layer::AllBinaryGameLayerManager ();
# lazy: use org::allbinary::game::layer::geographic::map::LayerCoveringCellPositionsUtil ();
# lazy: use org::allbinary::graphics::GPoint ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();
# lazy: use org::allbinary::layer::AllBinaryLayerManager ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::media::graphics::geography::map::BasicGeographicMap ();
# lazy: use org::allbinary::media::graphics::geography::map::BasicGeographicMapCellPositionFactory ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellPosition ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellType ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapDirectionUtil ();
use org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory ();
# lazy: use org::allbinary::media::graphics::geography::map::drop::DropCellPositionGeneratorInterface ();
# lazy: use org::allbinary::media::graphics::geography::map::drop::DropCellPositionHistory ();
# lazy: use org::allbinary::media::graphics::geography::map::racetrack::BaseRaceTrackGeographicMap ();
# lazy: use org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMapCellType ();
# lazy: use org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMapCellTypeFactory ();
# lazy: use org::allbinary::util::ABHashtable ();
use org::allbinary::media::graphics::geography::map::racetrack::drop::RaceTrackDropCellPositionGenerator ();
# lazy: use org::allbinary::media::graphics::geography::map::racetrack::drop::RaceTrackAdjacentDropLayerFactory ();

1;

