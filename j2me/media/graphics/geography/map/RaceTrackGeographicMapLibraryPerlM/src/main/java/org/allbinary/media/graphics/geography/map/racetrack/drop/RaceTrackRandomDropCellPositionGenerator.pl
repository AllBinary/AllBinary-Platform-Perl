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

package org::allbinary::media::graphics::geography::map::racetrack::drop::RaceTrackRandomDropCellPositionGenerator;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::media::graphics::geography::map::racetrack::drop::RaceTrackDropCellPositionGenerator';

tie our $SINGLETON, 'java::lang::LazyStatic', sub { 'org::allbinary::media::graphics::geography::map::racetrack::drop::RaceTrackRandomDropCellPositionGenerator'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{myRandomFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::rand::MyRandomFactory'} // java::lang::Object::jload('org::allbinary::game::rand::MyRandomFactory'))->getInstance();
    $self->{cellsPerRowOrColumn} = 3;
    $self->{totalCells} = (((($self->{cellsPerRowOrColumn} * $self->{cellsPerRowOrColumn}) & 4294967295) ^ 2147483648) - 2147483648);
    $self->{rowArray} = [0, 1, 2, 0, 1, 2, 0, 1, 2];
    $self->{columnArray} = [0, 0, 0, 1, 1, 1, 2, 2, 2];
    $self->{cellWidth} = 0 unless exists $self->{cellWidth};
    $self->{cellHeight} = 0 unless exists $self->{cellHeight};
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::media::graphics::geography::map::racetrack::drop::RaceTrackRandomDropCellPositionGenerator::SINGLETON;
}


sub new {
    my ($class) = @_;
    @{$java::lang::Object::jpre{$class}}{'cellsPerRowOrColumn', 'totalCells', 'cellWidth', 'cellHeight'} = (0, 0, 0, 0); my $self = $class->SUPER::new();
    _init_fields($self);
    return $self;
}


# throws Exception
sub update {
    my ($self, $allBinaryGameLayerManager, $geographicMapInterface) = @_;
    return $self->SUPER::update(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::AllBinaryGameLayerManager')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::media::graphics::geography::map::BasicGeographicMap'))) && __PACKAGE__->can('SUPER::update');
        $self->SUPER::update($allBinaryGameLayerManager, $geographicMapInterface);
        my $tiledLayer = $geographicMapInterface->getAllBinaryTiledLayer();
        $self->{cellWidth} = ((((int($tiledLayer->getCellWidth() / $self->{cellsPerRowOrColumn})) & 4294967295) ^ 2147483648) - 2147483648);
        $self->{cellHeight} = ((((int($tiledLayer->getCellHeight() / $self->{cellsPerRowOrColumn})) & 4294967295) ^ 2147483648) - 2147483648);
}


# throws Exception
sub drop {
    my ($self, $allBinaryLayerManager, $index) = @_;
    return $self->SUPER::drop(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayerManager'))) && __PACKAGE__->can('SUPER::drop');
        my $geographicMapCellPosition = $self->{list}->get($index);
        my $point = $geographicMapCellPosition->getPoint();
        my $randomCell = $self->{myRandomFactory}->getAbsoluteNextInt($self->{totalCells});
        my $row = $self->{rowArray}->[$randomCell];
        my $column = $self->{columnArray}->[$randomCell];
        my $x = (((($point->getX() + ((((($row * $self->{cellWidth}) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648);
        my $y = (((($point->getY() + ((((($column * $self->{cellHeight}) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648);
        my $pickedUpLayerInterfaceFactory = ($java::lang::Object::jloaded{'org::allbinary::game::layer::drop::DropLayerFactory'} // java::lang::Object::jload('org::allbinary::game::layer::drop::DropLayerFactory'))->getInstance()->getRandomInstance();
        my $tiledLayer = $self->{raceTrackGeographicMap}->getAllBinaryTiledLayer();
        my $pickupLayer = ($java::lang::Object::jloaded{'org::allbinary::game::layer::pickup::PickupLayerCircularStaticPool'} // java::lang::Object::jload('org::allbinary::game::layer::pickup::PickupLayerCircularStaticPool'))->getInstance()->getInstanceXYZ($pickedUpLayerInterfaceFactory, $x, $y, (((($tiledLayer->getZP() + 3) & 4294967295) ^ 2147483648) - 2147483648));
        $pickupLayer->setTiledLayer($tiledLayer);
        $allBinaryLayerManager->append($pickupLayer);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::game::layer::pickup::PickedUpLayerInterfaceFactoryInterface ();
# lazy: use org::allbinary::game::layer::AllBinaryGameLayerManager ();
# lazy: use org::allbinary::game::layer::AllBinaryTiledLayer ();
# lazy: use org::allbinary::game::layer::drop::DropLayerFactory ();
# lazy: use org::allbinary::game::layer::pickup::PickupLayerCircularStaticPool ();
# lazy: use org::allbinary::game::layer::pickup::RaceTrackPickupLayer ();
# lazy: use org::allbinary::game::rand::MyRandomFactory ();
# lazy: use org::allbinary::graphics::GPoint ();
# lazy: use org::allbinary::layer::AllBinaryLayerManager ();
# lazy: use org::allbinary::media::graphics::geography::map::BasicGeographicMap ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellPosition ();
use org::allbinary::media::graphics::geography::map::racetrack::drop::RaceTrackDropCellPositionGenerator ();

1;

