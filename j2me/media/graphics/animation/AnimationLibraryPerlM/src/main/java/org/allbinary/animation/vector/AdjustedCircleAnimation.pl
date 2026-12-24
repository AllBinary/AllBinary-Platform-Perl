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

package org::allbinary::animation::vector::AdjustedCircleAnimation;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use parent -norequire,'org::allbinary::animation::vector::CircleAnimation';


sub _init_fields {
    my ($self) = @_;
    $self->{xAdjustment} = 0 unless exists $self->{xAdjustment};
    $self->{yAdjustment} = 0 unless exists $self->{yAdjustment};
}


sub createAnimation {
    my ($class, $width, $height, $xAdjustment, $yAdjustment, $basicColor) = @_;
        my $adjustedCircleAnimation = 'org::allbinary::animation::vector::AdjustedCircleAnimation'->new($width, $height, $basicColor);
        $adjustedCircleAnimation->initXY($xAdjustment, $yAdjustment);
        return $adjustedCircleAnimation;
}


sub createW {
    my ($class, $width, $height, $innerWidth, $basicColor) = @_;
        my $adjustedCircleAnimation = 'org::allbinary::animation::vector::AdjustedCircleAnimation'->new($width, $height, $basicColor);
        $adjustedCircleAnimation->init($innerWidth);
        return $adjustedCircleAnimation;
}


sub new {
    my ($class, $width, $height, $basicColor) = @_;
    @{$java::lang::Object::jpre{$class}}{'xAdjustment', 'yAdjustment'} = (0, 0); my $self = $class->SUPER::new($width, $height, $basicColor);
    _init_fields($self);
        # super(...) made $self above
    return $self;
}


sub initXY {
    my ($self, $xAdjustment, $yAdjustment) = @_;
    return $self->SUPER::initXY(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::initXY');
        $self->{xAdjustment} = $xAdjustment;
        $self->{yAdjustment} = $yAdjustment;
}


sub init {
    my ($self, $innerWidth) = @_;
    return $self->SUPER::init(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::init');
        if (($java::lang::Object::jloaded{'org::allbinary::AndroidUtil'} // java::lang::Object::jload('org::allbinary::AndroidUtil'))->isAndroid()) {
            my $widthPortion = (int(((((((int($innerWidth / 3)) * 10) & 4294967295) ^ 2147483648) - 2147483648)) / 7));
            $self->{xAdjustment} = ((((-(((((((do { use integer; $self->{width} >> 1 }) - $widthPortion) & 4294967295) ^ 2147483648) - 2147483648)))) & 4294967295) ^ 2147483648) - 2147483648);
            $self->{yAdjustment} = $self->{xAdjustment};
        } else {
            $self->{xAdjustment} = ((((-(((((((do { use integer; $self->{width} >> 1 }) - $innerWidth) & 4294967295) ^ 2147483648) - 2147483648)))) & 4294967295) ^ 2147483648) - 2147483648);
            $self->{yAdjustment} = $self->{xAdjustment};
        }
}


sub paintXY {
    my ($self, $graphics, $x, $y) = @_;
    return $self->SUPER::paintXY(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::paintXY');
        $self->{basicSetColorUtil}->setBasicColorP3($graphics, $self->getBasicColorP(), $self->getColor());
        $graphics->drawArc((((($x + $self->{xAdjustment}) & 4294967295) ^ 2147483648) - 2147483648), (((($y + $self->{yAdjustment}) & 4294967295) ^ 2147483648) - 2147483648), $self->{width}, $self->{height}, 0, $self->{TOTAL_ANGLE});
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::AndroidUtil ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
use org::allbinary::animation::vector::CircleAnimation ();

1;

