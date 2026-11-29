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

package org::allbinary::game::layer::TileLayerItem;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::graphics::form::item::ABCustomItem','org::allbinary::graphics::form::item::ABCustomItemInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{tiledLayer} = undef unless exists $self->{tiledLayer};
}


sub new {
    my ($class, $label, $tiledLayer, $layout, $altText, $backgroundBasicColor, $foregroundBasicColor) = @_;
    my $self = $class->SUPER::new($label, $backgroundBasicColor, $foregroundBasicColor);
    _init_fields($self);
        # super(...) made $self above
        $self->{tiledLayer} = $tiledLayer;
    return $self;
}


sub setOwner {
    my ($self, $owner) = @_;
    return $self->SUPER::setOwner(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setOwner');
}


sub getMinimumWidth {
    my ($self) = @_;
    return $self->SUPER::getMinimumWidth(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getMinimumWidth');
        return unpack('l', pack('L', ($self->{tiledLayer}->getWidth()) & 0xffffffff));
}


sub getMinimumHeight {
    my ($self) = @_;
    return $self->SUPER::getMinimumHeight(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getMinimumHeight');
        return unpack('l', pack('L', ($self->{tiledLayer}->getHeight()) & 0xffffffff));
}


sub getMinContentHeight {
    my ($self) = @_;
    return $self->SUPER::getMinContentHeight(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getMinContentHeight');
        return unpack('l', pack('L', ($self->{tiledLayer}->getHeight()) & 0xffffffff));
}


sub getMinContentWidth {
    my ($self) = @_;
    return $self->SUPER::getMinContentWidth(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getMinContentWidth');
        return unpack('l', pack('L', ($self->{tiledLayer}->getWidth()) & 0xffffffff));
}


sub getPrefContentHeight {
    my ($self, $width) = @_;
    return $self->SUPER::getPrefContentHeight(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getPrefContentHeight');
        return unpack('l', pack('L', ($self->{tiledLayer}->getHeight()) & 0xffffffff));
}


sub getPrefContentWidth {
    my ($self, $height) = @_;
    return $self->SUPER::getPrefContentWidth(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getPrefContentWidth');
        return unpack('l', pack('L', ($self->{tiledLayer}->getWidth()) & 0xffffffff));
}


sub paintXY {
    my ($self, $graphics, $x, $y) = @_;
    return $self->SUPER::paintXY(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::paintXY');
        $self->{tiledLayer}->setPosition($x, $y, $self->{tiledLayer}->getZP());
        $self->{tiledLayer}->paint($graphics);
}


sub paintUnselected {
    my ($self, $graphics, $x, $y) = @_;
    return $self->SUPER::paintUnselected(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::paintUnselected');
}


sub getLabel {
    my ($self) = @_;
    return $self->SUPER::getLabel(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getLabel');
        return $self->SUPER::getLabel();
}

use java::lang::Object ();
use javax::microedition::lcdui::Graphics ();
use javax::microedition::lcdui::Screen ();
use org::allbinary::graphics::form::item::ABCustomItem ();
use org::allbinary::graphics::form::item::ABCustomItemInterface ();
use org::allbinary::graphics::color::BasicColor ();

1;

