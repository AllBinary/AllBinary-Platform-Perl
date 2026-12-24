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

package org::allbinary::animation::image::AdjustedImageBaseRotationAnimation;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::animation::image::ImageBaseRotationAnimation';


sub _init_fields {
    my ($self) = @_;
    $self->{dx} = 0 unless exists $self->{dx};
    $self->{dy} = 0 unless exists $self->{dy};
}


sub new {
    my ($class, $image, $angleInfo, $totalAngle, $dx, $dy, $animationBehavior) = @_;
    @{$java::lang::Object::jpre{$class}}{'dx', 'dy'} = (0, 0); my $self = $class->SUPER::new($image, $angleInfo, $totalAngle, $animationBehavior);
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


sub paintXY {
    my ($self, $graphics, $x, $y) = @_;
    return $self->SUPER::paintXY(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::paintXY');
        $self->SUPER::paintXY($graphics, (((($x + $self->{dx}) & 4294967295) ^ 2147483648) - 2147483648), (((($y + $self->{dy}) & 4294967295) ^ 2147483648) - 2147483648));
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use org::allbinary::animation::AnimationBehavior ();
# lazy: use org::allbinary::math::AngleInfo ();
use org::allbinary::animation::image::ImageBaseRotationAnimation ();

1;

