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

package org::allbinary::animation::image::AllBinaryAdjustedAndroidImageRotationAnimation;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::animation::image::AllBinaryFlickerAndroidImageRotationAnimation';


sub _init_fields {
    my ($self) = @_;
    $self->{dx} = 0 unless exists $self->{dx};
    $self->{dy} = 0 unless exists $self->{dy};
}


sub new {
    my ($class, $originalImage, $image, $angleInfo, $totalAngle, $dx, $dy, $animationBehavior) = @_;
    my $self = $class->SUPER::new($originalImage, $image, $angleInfo, $totalAngle, $animationBehavior);
    _init_fields($self);
        # super(...) made $self above
        $self->init($dx, $dy);
    return $self;
}


# throws Exception
sub init {
    my ($self, $dx, $dy) = @_;
    return $self->SUPER::init(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::init');
        $self->{dx} = $dx;
        $self->{dy} = $dy;
}


sub setDx {
    my ($self, $dx) = @_;
    return $self->SUPER::setDx(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setDx');
        $self->{dx} = $dx;
}


sub getDx {
    my ($self) = @_;
    return $self->SUPER::getDx(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getDx');
        return unpack('l', pack('L', ($self->{dx}) & 0xffffffff));
}


sub setDy {
    my ($self, $dy) = @_;
    return $self->SUPER::setDy(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setDy');
        $self->{dy} = $dy;
}


sub getDy {
    my ($self) = @_;
    return $self->SUPER::getDy(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getDy');
        return unpack('l', pack('L', ($self->{dy}) & 0xffffffff));
}


sub paintXY {
    my ($self, $graphics, $x, $y) = @_;
    return $self->SUPER::paintXY(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::paintXY');
        $self->SUPER::paintXY($graphics, $x + $self->{dx}, $y + $self->{dy});
}

use java::lang::Object ();
use javax::microedition::lcdui::Graphics ();
use javax::microedition::lcdui::Image ();
use org::allbinary::animation::AnimationBehavior ();
use org::allbinary::math::AngleInfo ();
use org::allbinary::animation::image::AllBinaryFlickerAndroidImageRotationAnimation ();

1;

