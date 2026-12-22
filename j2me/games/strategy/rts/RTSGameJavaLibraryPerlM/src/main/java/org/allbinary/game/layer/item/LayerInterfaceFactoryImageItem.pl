# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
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

package org::allbinary::game::layer::item::LayerInterfaceFactoryImageItem;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::graphics::form::item::ABCustomImageItem';


sub _init_fields {
    my ($self) = @_;
    $self->{animationArray} = undef unless exists $self->{animationArray};
    $self->{layerInterfaceFactoryInterface} = undef unless exists $self->{layerInterfaceFactoryInterface};
}


sub new {
    my ($class, $label, $img, $layout, $altText, $basicColor, $animationArray, $layerInterfaceFactoryInterface) = @_;
    my $self = $class->SUPER::new($label, $img, $layout, $altText, $basicColor, 0);
    _init_fields($self);
        # super(...) made $self above
        $self->{animationArray} = $animationArray;
        $self->{layerInterfaceFactoryInterface} = $layerInterfaceFactoryInterface;
    return $self;
}


sub getLayerInterfaceFactoryInterface {
    my ($self) = @_;
    return $self->SUPER::getLayerInterfaceFactoryInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getLayerInterfaceFactoryInterface');
        return $self->{layerInterfaceFactoryInterface};
}


sub paintXY {
    my ($self, $graphics, $x, $y) = @_;
    return $self->SUPER::paintXY(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::paintXY');
        $self->SUPER::paintXY($graphics, $x, $y);
        for (my $index = scalar(@{$self->{animationArray}}); (--$index < -2147483648 ? ($index = 2147483647) : $index) >= 0; ) {
            $self->{animationArray}->[$index]->paintXY($graphics, $x, $y);
        }
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use javax::microedition::lcdui::Image ();
use org::allbinary::graphics::form::item::ABCustomImageItem ();
# lazy: use org::allbinary::animation::Animation ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::layer::LayerInterfaceFactoryInterface ();

1;

