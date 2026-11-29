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

package org::allbinary::media::graphics::geography::map::BasicGeographicMap;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::media::graphics::geography::map::SimpleGeographicMap','org::allbinary::media::graphics::geography::map::GeographicMapInterface';

our $NULL_BASIC_GEOGRAPHIC_MAP_ARRAY = [(undef) x (0)];

sub _init_fields {
    my ($self) = @_;
    $self->{mathUtil} = 'org::allbinary::logic::math::MathUtil'->getInstance();
    $self->{geographicMapCellPositionFactory} = undef unless exists $self->{geographicMapCellPositionFactory};
    $self->{geographicMapCellPositionFactoryInterface} = undef unless exists $self->{geographicMapCellPositionFactoryInterface};
    $self->{geographicMapCellTypeFactory} = undef unless exists $self->{geographicMapCellTypeFactory};
}


sub new {
    my ($class, $id, $name, $cellTypeIdToGeographicMapCellType, $tiledLayer, $foregroundBasicColor, $backgroundBasicColor, $geographicMapCellPositionFactoryInterface, $geographicMapCellPositionBaseFactory, $geographicMapCellTypeFactory) = @_;
    my $self = $class->SUPER::new($id, $name, $cellTypeIdToGeographicMapCellType, $tiledLayer, $foregroundBasicColor, $backgroundBasicColor);
    _init_fields($self);
        # super(...) made $self above
        $self->{geographicMapCellPositionFactoryInterface} = $geographicMapCellPositionFactoryInterface;
        $self->{geographicMapCellPositionFactory} = $geographicMapCellPositionBaseFactory->getInstance($self);
        $self->{geographicMapCellTypeFactory} = $geographicMapCellTypeFactory;
    return $self;
}


# throws Exception
sub getCellPosition {
    my ($self, $direction, $oldGeographicMapCellPosition) = @_;
    return $self->SUPER::getCellPosition(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::getCellPosition');
        SWITCH_N66388: for my $switch_value ($direction) {
            my $switch_start = 4;
                $switch_start = 0 if $switch_value == 0;
                $switch_start = 1 if $switch_value == 1;
                $switch_start = 2 if $switch_value == 2;
                $switch_start = 3 if $switch_value == 3;
            if ($switch_start <= 0) {
                return $self->{geographicMapCellPositionFactory}->getAt($oldGeographicMapCellPosition->getColumn() - 1, $oldGeographicMapCellPosition->getRow());
            }
            if ($switch_start <= 1) {
                return $self->{geographicMapCellPositionFactory}->getAt($oldGeographicMapCellPosition->getColumn() + 1, $oldGeographicMapCellPosition->getRow());
            }
            if ($switch_start <= 2) {
                return $self->{geographicMapCellPositionFactory}->getAt($oldGeographicMapCellPosition->getColumn(), $oldGeographicMapCellPosition->getRow() - 1);
            }
            if ($switch_start <= 3) {
                return $self->{geographicMapCellPositionFactory}->getAt($oldGeographicMapCellPosition->getColumn(), $oldGeographicMapCellPosition->getRow() + 1);
            }
            if ($switch_start <= 4) {
                die ("Only Four Directions");
            }
        }
}


# throws Exception
sub getCellPositionNoThrow {
    my ($self, $direction, $oldGeographicMapCellPosition) = @_;
    return $self->SUPER::getCellPositionNoThrow(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::getCellPositionNoThrow');
        SWITCH_N66859: for my $switch_value ($direction) {
            my $switch_start = 4;
                $switch_start = 0 if $switch_value == 0;
                $switch_start = 1 if $switch_value == 1;
                $switch_start = 2 if $switch_value == 2;
                $switch_start = 3 if $switch_value == 3;
            if ($switch_start <= 0) {
                if ($oldGeographicMapCellPosition->getColumn() - 1 >= 0) {
                    return $self->{geographicMapCellPositionFactory}->getAt($oldGeographicMapCellPosition->getColumn() - 1, $oldGeographicMapCellPosition->getRow());
                } else {
                    return ($org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'));
                }
                # Java falls through to the next case
            }
            if ($switch_start <= 1) {
                if ($oldGeographicMapCellPosition->getColumn() + 1 < $self->getAllBinaryTiledLayer()->getColumns()) {
                    return $self->{geographicMapCellPositionFactory}->getAt($oldGeographicMapCellPosition->getColumn() + 1, $oldGeographicMapCellPosition->getRow());
                } else {
                    return ($org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'));
                }
                # Java falls through to the next case
            }
            if ($switch_start <= 2) {
                if ($oldGeographicMapCellPosition->getRow() - 1 >= 0) {
                    return $self->{geographicMapCellPositionFactory}->getAt($oldGeographicMapCellPosition->getColumn(), $oldGeographicMapCellPosition->getRow() - 1);
                } else {
                    return ($org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'));
                }
                # Java falls through to the next case
            }
            if ($switch_start <= 3) {
                if ($oldGeographicMapCellPosition->getRow() + 1 < $self->getAllBinaryTiledLayer()->getRows()) {
                    return $self->{geographicMapCellPositionFactory}->getAt($oldGeographicMapCellPosition->getColumn(), $oldGeographicMapCellPosition->getRow() + 1);
                } else {
                    return ($org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'));
                }
                # Java falls through to the next case
            }
            if ($switch_start <= 4) {
                return ($org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'));
            }
        }
}


# throws Exception
sub isOfFourDirections {
    my ($self, $oldGeographicMapCellPosition, $newGeographicMapCellPosition) = @_;
    return $self->SUPER::isOfFourDirections(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::isOfFourDirections');
        for (my $index = 0; $index < 4; $index++) {
            if (java::lang::Object::jsame($newGeographicMapCellPosition, $self->getCellPositionNoThrow($index, $oldGeographicMapCellPosition))
            ) {
                return 1;
            }
        }
        return 0;
}


# throws Exception
sub getCellPositionAtXY {
    my ($self, $x, $y) = @_;
    return $self->SUPER::getCellPositionAtXY(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::getCellPositionAtXY');
        my $allBinaryTiledLayer = $self->getAllBinaryTiledLayer();
        my $i_column = $self->{mathUtil}->abs($x / $allBinaryTiledLayer->getCellHeight());
        my $i_row = $self->{mathUtil}->abs($y / $allBinaryTiledLayer->getCellWidth());
        return $self->{geographicMapCellPositionFactory}->getAt($i_column, $i_row);
}


sub getCellPositionAtXYNoThrow {
    my ($self, $x, $y) = @_;
    return $self->SUPER::getCellPositionAtXYNoThrow(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::getCellPositionAtXYNoThrow');
        my $allBinaryTiledLayer = $self->getAllBinaryTiledLayer();
        my $i_column = $self->{mathUtil}->abs($x / $allBinaryTiledLayer->getCellHeight());
        my $i_row = $self->{mathUtil}->abs($y / $allBinaryTiledLayer->getCellWidth());
        if ($allBinaryTiledLayer->getColumns() > $i_column && $allBinaryTiledLayer->getRows() > $i_row) {
            try {
                return $self->{geographicMapCellPositionFactory}->getAt($i_column, $i_row);
            } catch ($e) {
                return ($org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'));
            }
        } else {
            return ($org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'));
        }
}


# throws Exception
sub isOnMap {
    my ($self, $geographicMapCellPosition) = @_;
    return $self->SUPER::isOnMap(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::isOnMap');
        my $allBinaryTiledLayer = $self->getAllBinaryTiledLayer();
        my $i_column = $geographicMapCellPosition->getColumn();
        my $i_row = $geographicMapCellPosition->getRow();
        if ($allBinaryTiledLayer->getColumns() > $i_column && $allBinaryTiledLayer->getRows() > $i_row) {
            return 1;
        } else {
            return 0;
        }
}


# throws Exception
sub getCellPositionAtNoThrow {
    my ($self, $x, $y, $x2, $y2, $geographicMapCellPositionList) = @_;
    return $self->SUPER::getCellPositionAtNoThrow(@_[1..$#_]) if (@_ != 6 || (defined($_[5]) && !UNIVERSAL::isa($_[5], 'org::allbinary::util::BasicArrayList'))) && __PACKAGE__->can('SUPER::getCellPositionAtNoThrow');
        $geographicMapCellPositionList->clear();
        my $allBinaryTiledLayer = $self->getAllBinaryTiledLayer();
        my $i_columnMin = $self->{mathUtil}->abs($x / $allBinaryTiledLayer->getCellHeight());
        my $i_rowMin = $self->{mathUtil}->abs($y / $allBinaryTiledLayer->getCellWidth());
        my $i_columnMax = $self->{mathUtil}->abs($x2 / $allBinaryTiledLayer->getCellHeight()) + 1;
        my $i_rowMax = $self->{mathUtil}->abs($y2 / $allBinaryTiledLayer->getCellWidth()) + 1;
        for (my $columnIndex = $i_columnMin; $columnIndex < $i_columnMax; $columnIndex++) {
            for (my $rowIndex = $i_rowMin; $rowIndex < $i_rowMax; $rowIndex++) {
                if ($allBinaryTiledLayer->getColumns() > $columnIndex && $allBinaryTiledLayer->getRows() > $rowIndex) {
                    $geographicMapCellPositionList->add($self->{geographicMapCellPositionFactory}->getAt($columnIndex, $rowIndex));
                }
            }
        }
        return $geographicMapCellPositionList;
}


# throws Exception
sub getCellPositionsAt {
    my ($self, $layer, $currentCellPositionArray, $cellPositionArray) = @_;
    return $self->SUPER::getCellPositionsAt(@_[1..$#_]) if (@_ != 4 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::Layer'))) && __PACKAGE__->can('SUPER::getCellPositionsAt');
        my $hasChanged = 0;
        my $size = scalar(@{$cellPositionArray});
        my $size2 = scalar(@{$cellPositionArray->[0]});
        my $xPortion = $layer->getXP() / ($size - 1);
        my $yPortion = $layer->getYP() / ($size - 1);
        for (my $index = 0; $index < $size; $index++) {
            for (my $index2 = 0; $index2 < $size2; $index2++) {
                my $x = $xPortion * $index;
                my $y = $yPortion * $index;
                $cellPositionArray->[$index]->[$index2] = $self->getCellPositionAtXY($x, $y);
                if (!java::lang::Object::jsame($currentCellPositionArray->[$index]->[$index2], $cellPositionArray->[$index]->[$index2])
            ) {
                    $hasChanged = 1;
                }
            }
        }
        return $hasChanged;
}


# throws Exception
sub getCellTypeAtXY {
    my ($self, $x, $y) = @_;
    return $self->SUPER::getCellTypeAtXY(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::getCellTypeAtXY');
        my $cellPosition = $self->getCellPositionAtXY($x, $y);
        return $self->getCellTypeAt($cellPosition);
}


sub getGeographicMapCellPositionFactory {
    my ($self) = @_;
    return $self->SUPER::getGeographicMapCellPositionFactory(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getGeographicMapCellPositionFactory');
        return $self->{geographicMapCellPositionFactory};
}


sub getGeographicMapCellPositionFactoryInterface {
    my ($self) = @_;
    return $self->SUPER::getGeographicMapCellPositionFactoryInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getGeographicMapCellPositionFactoryInterface');
        return $self->{geographicMapCellPositionFactoryInterface};
}


sub getGeographicMapCellTypeFactory {
    my ($self) = @_;
    return $self->SUPER::getGeographicMapCellTypeFactory(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getGeographicMapCellTypeFactory');
        return $self->{geographicMapCellTypeFactory};
}


sub getId {
    my ($self) = @_;
    return $self->SUPER::getId(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getId');
        return $self->SUPER::getId();
}


sub getName {
    my ($self) = @_;
    return $self->SUPER::getName(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getName');
        return $self->SUPER::getName();
}


sub reset {
    my ($self) = @_;
    return $self->SUPER::reset(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::reset');
        $self->SUPER::reset();
}


sub getAllBinaryTiledLayer {
    my ($self) = @_;
    return $self->SUPER::getAllBinaryTiledLayer(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getAllBinaryTiledLayer');
        return $self->SUPER::getAllBinaryTiledLayer();
}


sub getCellTypeFromMapCellTypeInt {
    my ($self, $cellTypeId) = @_;
    return $self->SUPER::getCellTypeFromMapCellTypeInt(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getCellTypeFromMapCellTypeInt');
        return unpack('l', pack('L', ($self->SUPER::getCellTypeFromMapCellTypeInt($cellTypeId)) & 0xffffffff));
}


# throws Exception
sub getCellTypeAt {
    my ($self, $cellPosition) = @_;
    return $self->SUPER::getCellTypeAt(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getCellTypeAt');
        return $self->SUPER::getCellTypeAt($cellPosition);
}


sub getForegroundBasicColor {
    my ($self) = @_;
    return $self->SUPER::getForegroundBasicColor(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getForegroundBasicColor');
        return $self->SUPER::getForegroundBasicColor();
}


sub getBackgroundBasicColor {
    my ($self) = @_;
    return $self->SUPER::getBackgroundBasicColor(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getBackgroundBasicColor');
        return $self->SUPER::getBackgroundBasicColor();
}

use java::lang::Object ();
use org::allbinary::game::layer::AllBinaryTiledLayer ();
use org::allbinary::graphics::color::BasicColor ();
use org::allbinary::layer::Layer ();
use org::allbinary::logic::math::MathUtil ();
use org::allbinary::util::BasicArrayList ();
use org::allbinary::media::graphics::geography::map::SimpleGeographicMap ();
use org::allbinary::media::graphics::geography::map::GeographicMapInterface ();
use org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory ();

1;

