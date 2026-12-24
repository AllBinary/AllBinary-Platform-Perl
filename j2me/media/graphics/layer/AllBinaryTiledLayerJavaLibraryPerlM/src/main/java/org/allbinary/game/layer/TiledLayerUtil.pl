# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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

package org::allbinary::game::layer::TiledLayerUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::game::layer::TiledLayerUtil'->new() };

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::layer::TiledLayerUtil::instance;
}


sub keepOnBorderdMapX {
    my ($self, $terrainTiledLayer, $x, $width, $mapBorderBufferWidth) = @_;
        my $newX = $x;
        my $maxRight = (((($terrainTiledLayer->getWidth() - $width - $mapBorderBufferWidth) & 4294967295) ^ 2147483648) - 2147483648);
        if ((((($x + $width) & 4294967295) ^ 2147483648) - 2147483648) > $maxRight) {
            $newX = $maxRight;
        }
        if ($x < $mapBorderBufferWidth) {
            $newX = $mapBorderBufferWidth;
        }
        return $newX;
}


sub keepOnBorderdMapY {
    my ($self, $terrainTiledLayer, $y, $height, $mapBorderBufferHeight) = @_;
        my $newY = $y;
        my $maxBottom = (((($terrainTiledLayer->getHeight() - $height - $mapBorderBufferHeight) & 4294967295) ^ 2147483648) - 2147483648);
        if ((((($y + $height) & 4294967295) ^ 2147483648) - 2147483648) > $maxBottom) {
            $newY = $maxBottom;
        }
        if ($y < $mapBorderBufferHeight) {
            $newY = $mapBorderBufferHeight;
        }
        return $newY;
}


sub keepOnMapX {
    my ($self, $terrainTiledLayer, $x, $width) = @_;
        my $newX = $x;
        my $maxRight = (((($terrainTiledLayer->getWidth() - $width) & 4294967295) ^ 2147483648) - 2147483648);
        if ($x >= $maxRight) {
            $newX = $maxRight;
        }
        if ($x < 0) {
            $newX = 0;
        }
        return $newX;
}


sub keepOnMapY {
    my ($self, $terrainTiledLayer, $y, $height) = @_;
        my $newY = $y;
        my $maxBottom = (((($terrainTiledLayer->getHeight() - $height) & 4294967295) ^ 2147483648) - 2147483648);
        if ($y >= $maxBottom) {
            $newY = $maxBottom;
        }
        if ($y < 0) {
            $newY = 0;
        }
        return $newY;
}

use java::lang::Object ();
use java::lang::LazyStatic ();

1;

