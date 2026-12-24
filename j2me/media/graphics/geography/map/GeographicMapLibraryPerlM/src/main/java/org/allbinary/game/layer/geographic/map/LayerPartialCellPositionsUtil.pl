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

package org::allbinary::game::layer::geographic::map::LayerPartialCellPositionsUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::game::layer::geographic::map::LayerPartialCellPositionsUtil'->new() };

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


# throws Exception
sub getAll {
    my ($self, $geographicMapInterface, $layerInterface, $reusableList) = @_;
        $reusableList->clear();
        my $topLeftGeographicMapCellPosition = $geographicMapInterface->getCellPositionAtXYNoThrow($layerInterface->getXP(), $layerInterface->getYP());
        my $topRightGeographicMapCellPosition = $geographicMapInterface->getCellPositionAtXYNoThrow((((($layerInterface->getXP() + $layerInterface->getWidth()) & 4294967295) ^ 2147483648) - 2147483648), $layerInterface->getYP());
        my $bottomLeftGeographicMapCellPosition = $geographicMapInterface->getCellPositionAtXYNoThrow($layerInterface->getXP(), (((($layerInterface->getYP() + $layerInterface->getHeight()) & 4294967295) ^ 2147483648) - 2147483648));
        my $bottomRightGeographicMapCellPosition = $geographicMapInterface->getCellPositionAtXYNoThrow((((($layerInterface->getXP() + $layerInterface->getWidth()) & 4294967295) ^ 2147483648) - 2147483648), (((($layerInterface->getYP() + $layerInterface->getHeight()) & 4294967295) ^ 2147483648) - 2147483648));
        if (!java::lang::Object::jsame($topLeftGeographicMapCellPosition, ($org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')))
            ) {
            $reusableList->add($topLeftGeographicMapCellPosition);
        }
        if (!java::lang::Object::jsame($topRightGeographicMapCellPosition, ($org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')))
             && !java::lang::Object::jsame($topLeftGeographicMapCellPosition, $topRightGeographicMapCellPosition)
            ) {
            $reusableList->add($topRightGeographicMapCellPosition);
        }
        if (!java::lang::Object::jsame($bottomLeftGeographicMapCellPosition, ($org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')))
             && !($reusableList->contains($bottomLeftGeographicMapCellPosition))) {
            $reusableList->add($bottomLeftGeographicMapCellPosition);
        }
        if (!java::lang::Object::jsame($bottomRightGeographicMapCellPosition, ($org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')))
             && !($reusableList->contains($bottomRightGeographicMapCellPosition))) {
            $reusableList->add($bottomRightGeographicMapCellPosition);
        }
        return $reusableList;
}


# throws Exception
sub getAllDXY {
    my ($self, $geographicMapInterface, $layerInterface, $dx, $dy, $reusableList) = @_;
        $reusableList->clear();
        my $topLeftGeographicMapCellPosition = $geographicMapInterface->getCellPositionAtXYNoThrow((((($layerInterface->getXP() + $dx) & 4294967295) ^ 2147483648) - 2147483648), (((($layerInterface->getYP() + $dy) & 4294967295) ^ 2147483648) - 2147483648));
        my $topRightGeographicMapCellPosition = $geographicMapInterface->getCellPositionAtXYNoThrow((((($layerInterface->getXP() + $layerInterface->getWidth() + $dx) & 4294967295) ^ 2147483648) - 2147483648), (((($layerInterface->getYP() + $dy) & 4294967295) ^ 2147483648) - 2147483648));
        my $bottomLeftGeographicMapCellPosition = $geographicMapInterface->getCellPositionAtXYNoThrow((((($layerInterface->getXP() + $dx) & 4294967295) ^ 2147483648) - 2147483648), (((($layerInterface->getYP() + $layerInterface->getHeight() + $dy) & 4294967295) ^ 2147483648) - 2147483648));
        my $bottomRightGeographicMapCellPosition = $geographicMapInterface->getCellPositionAtXYNoThrow((((($layerInterface->getXP() + $layerInterface->getWidth() + $dx) & 4294967295) ^ 2147483648) - 2147483648), (((($layerInterface->getYP() + $layerInterface->getHeight() + $dy) & 4294967295) ^ 2147483648) - 2147483648));
        if (!java::lang::Object::jsame($topLeftGeographicMapCellPosition, ($org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')))
            ) {
            $reusableList->add($topLeftGeographicMapCellPosition);
        }
        if (!java::lang::Object::jsame($topRightGeographicMapCellPosition, ($org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')))
             && !java::lang::Object::jsame($topLeftGeographicMapCellPosition, $topRightGeographicMapCellPosition)
            ) {
            $reusableList->add($topRightGeographicMapCellPosition);
        }
        if (!java::lang::Object::jsame($bottomLeftGeographicMapCellPosition, ($org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')))
             && !($reusableList->contains($bottomLeftGeographicMapCellPosition))) {
            $reusableList->add($bottomLeftGeographicMapCellPosition);
        }
        if (!java::lang::Object::jsame($bottomRightGeographicMapCellPosition, ($org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')))
             && !($reusableList->contains($bottomRightGeographicMapCellPosition))) {
            $reusableList->add($bottomRightGeographicMapCellPosition);
        }
        return $reusableList;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::layer::geographic::map::LayerPartialCellPositionsUtil::instance;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();
# lazy: use org::allbinary::media::graphics::geography::map::BasicGeographicMap ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellPosition ();
use org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory ();

1;

