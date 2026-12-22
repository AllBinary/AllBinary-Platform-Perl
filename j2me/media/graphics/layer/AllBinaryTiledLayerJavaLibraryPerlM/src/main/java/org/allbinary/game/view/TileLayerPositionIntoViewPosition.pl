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

package org::allbinary::game::view::TileLayerPositionIntoViewPosition;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::view::ViewPosition';


sub _init_fields {
    my ($self) = @_;
    $self->{tiledLayer} = ($java::lang::Object::jloaded{'org::allbinary::layer::NullLayer'} // java::lang::Object::jload('org::allbinary::layer::NullLayer'))->getInstance();
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new(0, 0, 0);
    _init_fields($self);
        # super(...) made $self above
    return $self;
}


sub getX {
    my ($self) = @_;
    return $self->SUPER::getX(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getX');
        return (((($self->SUPER::getX() - $self->{tiledLayer}->getXP()) & 4294967295) ^ 2147483648) - 2147483648);
}


sub getY {
    my ($self) = @_;
    return $self->SUPER::getY(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getY');
        return (((($self->SUPER::getY() - $self->{tiledLayer}->getYP()) & 4294967295) ^ 2147483648) - 2147483648);
}


sub getZ {
    my ($self) = @_;
    return $self->SUPER::getZ(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getZ');
        return (((($self->SUPER::getZ() - $self->{tiledLayer}->getZP()) & 4294967295) ^ 2147483648) - 2147483648);
}


sub setTiledLayer {
    my ($self, $tiledLayer) = @_;
    return $self->SUPER::setTiledLayer(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::AllBinaryTiledLayer'))) && __PACKAGE__->can('SUPER::setTiledLayer');
        $self->{tiledLayer} = $tiledLayer;
}

use java::lang::Object ();
# lazy: use org::allbinary::game::layer::AllBinaryTiledLayer ();
# lazy: use org::allbinary::layer::Layer ();
# lazy: use org::allbinary::layer::NullLayer ();
use org::allbinary::view::ViewPosition ();

1;

