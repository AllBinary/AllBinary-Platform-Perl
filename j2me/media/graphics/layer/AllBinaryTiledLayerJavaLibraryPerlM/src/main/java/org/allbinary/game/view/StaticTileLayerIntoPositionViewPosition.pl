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

package org::allbinary::game::view::StaticTileLayerIntoPositionViewPosition;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::view::ViewPosition';

tie our $tiledLayer, 'java::lang::LazyStatic', sub { 'org::allbinary::layer::NullLayer'->getInstance() };
tie our $layer, 'java::lang::LazyStatic', sub { ($org::allbinary::layer::AllBinaryLayer::NULL_ALLBINARY_LAYER // java::lang::Object::jstatic('org::allbinary::layer::AllBinaryLayer', 'NULL_ALLBINARY_LAYER')) };


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new(0, 0, 0);
        # super(...) made $self above
    return $self;
}


sub getX {
    my ($self) = @_;
    return $self->SUPER::getX(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getX');
        return unpack('l', pack('L', ($self->SUPER::getX() - $org::allbinary::game::view::StaticTileLayerIntoPositionViewPosition::tiledLayer->getXP()) & 0xffffffff));
}


sub getY {
    my ($self) = @_;
    return $self->SUPER::getY(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getY');
        return unpack('l', pack('L', ($self->SUPER::getY() - $org::allbinary::game::view::StaticTileLayerIntoPositionViewPosition::tiledLayer->getYP()) & 0xffffffff));
}


sub getZ {
    my ($self) = @_;
    return $self->SUPER::getZ(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getZ');
        return unpack('l', pack('L', ($self->SUPER::getZ() - $org::allbinary::game::view::StaticTileLayerIntoPositionViewPosition::tiledLayer->getZP()) & 0xffffffff));
}


sub setTiledLayer {
    my ($class, $tiledLayer) = @_;
        $org::allbinary::game::view::StaticTileLayerIntoPositionViewPosition::tiledLayer = $tiledLayer;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use org::allbinary::game::layer::AllBinaryTiledLayer ();
use org::allbinary::layer::AllBinaryLayer ();
use org::allbinary::layer::Layer ();
use org::allbinary::layer::NullLayer ();
use org::allbinary::view::ViewPosition ();

1;

