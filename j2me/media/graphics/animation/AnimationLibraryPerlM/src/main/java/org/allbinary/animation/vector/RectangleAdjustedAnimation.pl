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

package org::allbinary::animation::vector::RectangleAdjustedAnimation;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::animation::Animation','org::allbinary::graphics::color::ColorCompositeInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{width} = 0 unless exists $self->{width};
    $self->{height} = 0 unless exists $self->{height};
    $self->{offsetX} = 0 unless exists $self->{offsetX};
    $self->{offsetY} = 0 unless exists $self->{offsetY};
}


sub new {
    my ($class, $width, $height, $offsetX, $offsetY, $basicColor) = @_;
    @{$java::lang::Object::jpre{$class}}{'width', 'height', 'offsetX', 'offsetY'} = (0, 0, 0, 0); my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{width} = $width;
        $self->{height} = $height;
        $self->{offsetX} = $offsetX;
        $self->{offsetY} = $offsetY;
        $self->setBasicColorP($basicColor);
    return $self;
}


sub nextFrame {
    my ($self) = @_;
    return $self->SUPER::nextFrame(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::nextFrame');
}


sub paintXY {
    my ($self, $graphics, $x, $y) = @_;
    return $self->SUPER::paintXY(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::paintXY');
        $self->{basicSetColorUtil}->setBasicColorP3($graphics, $self->getBasicColorP(), $self->getColor());
        $graphics->drawRect((((($x + $self->{offsetX}) & 4294967295) ^ 2147483648) - 2147483648), (((($y + $self->{offsetY}) & 4294967295) ^ 2147483648) - 2147483648), $self->{width}, $self->{height});
}


sub setWidth {
    my ($self, $width) = @_;
    return $self->SUPER::setWidth(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setWidth');
        $self->{width} = $width;
}


sub setHeight {
    my ($self, $height) = @_;
    return $self->SUPER::setHeight(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setHeight');
        $self->{height} = $height;
}


sub setOffsetX {
    my ($self, $offsetX) = @_;
    return $self->SUPER::setOffsetX(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setOffsetX');
        $self->{offsetX} = $offsetX;
}


sub setOffsetY {
    my ($self, $offsetY) = @_;
    return $self->SUPER::setOffsetY(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setOffsetY');
        $self->{offsetY} = $offsetY;
}


sub getBasicColorP {
    my ($self) = @_;
    return $self->SUPER::getBasicColorP(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getBasicColorP');
        return $self->SUPER::getBasicColorP();
}


sub setBasicColorP {
    my ($self, $basicColor) = @_;
    return $self->SUPER::setBasicColorP(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::graphics::color::BasicColor'))) && __PACKAGE__->can('SUPER::setBasicColorP');
        $self->SUPER::setBasicColorP($basicColor);
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Graphics ();
use org::allbinary::animation::Animation ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
use org::allbinary::graphics::color::ColorCompositeInterface ();

1;

