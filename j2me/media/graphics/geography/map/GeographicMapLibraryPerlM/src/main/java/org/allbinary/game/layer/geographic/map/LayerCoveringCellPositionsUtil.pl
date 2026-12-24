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

package org::allbinary::game::layer::geographic::map::LayerCoveringCellPositionsUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::game::layer::geographic::map::LayerCoveringCellPositionsUtil'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{cellPositionsUtil} = ($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::map::CellPositionsUtil'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::map::CellPositionsUtil'))->getInstance();
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::layer::geographic::map::LayerCoveringCellPositionsUtil::instance;
}


# throws Exception
sub getAllXY {
    my ($self, $geographicMapInterface, $layerInterface, $x, $y, $reusableList) = @_;
        my $topLeftGeographicMapCellPosition = $geographicMapInterface->getCellPositionAtXY($x, $y);
        return $self->getAll($geographicMapInterface, $topLeftGeographicMapCellPosition, $layerInterface, $reusableList);
}


# throws Exception
sub getAll {
    my ($self, $geographicMapInterface, $topLeftGeographicMapCellPosition, $layerInterface, $reusableList) = @_;
        $reusableList->clear();
        my $columns = ((((int($layerInterface->getWidth() / $geographicMapInterface->getAllBinaryTiledLayer()->getCellWidth())) & 4294967295) ^ 2147483648) - 2147483648);
        my $rows = ((((int($layerInterface->getHeight() / $geographicMapInterface->getAllBinaryTiledLayer()->getCellHeight())) & 4294967295) ^ 2147483648) - 2147483648);
        if ($columns == 0) {
            $columns = 1;
        }
        if ($rows == 0) {
            $rows = 1;
        }
        return $self->{cellPositionsUtil}->getAll($geographicMapInterface, $topLeftGeographicMapCellPosition, $columns, $rows, $reusableList);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();
# lazy: use org::allbinary::media::graphics::geography::map::BasicGeographicMap ();
# lazy: use org::allbinary::media::graphics::geography::map::CellPositionsUtil ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellPosition ();

1;

