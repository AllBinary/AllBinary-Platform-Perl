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

package org::allbinary::animation::caption::CaptionAnimation;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::animation::Animation';


sub _init_fields {
    my ($self) = @_;
    $self->{animationInterface} = undef unless exists $self->{animationInterface};
    $self->{overlayAnimationInterface} = undef unless exists $self->{overlayAnimationInterface};
    $self->{captionDx} = 0 unless exists $self->{captionDx};
    $self->{captionDy} = 0 unless exists $self->{captionDy};
    $self->{dx} = 0 unless exists $self->{dx};
    $self->{dy} = 0 unless exists $self->{dy};
}


sub new {
    my ($class, $animationInterface, $overlayAnimationInterface, $captionDx, $captionDy, $dx, $dy) = @_;
    @{$java::lang::Object::jpre{$class}}{'captionDx', 'captionDy', 'dx', 'dy'} = (0, 0, 0, 0); my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{animationInterface} = $animationInterface;
        $self->{overlayAnimationInterface} = $overlayAnimationInterface;
        $self->{captionDx} = $captionDx;
        $self->{captionDy} = $captionDy;
        $self->{dx} = $dx;
        $self->{dy} = $dy;
    return $self;
}


# throws Exception
sub nextFrame {
    my ($self) = @_;
    return $self->SUPER::nextFrame(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::nextFrame');
}


sub paintXY {
    my ($self, $graphics, $x, $y) = @_;
    return $self->SUPER::paintXY(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::paintXY');
        $self->{animationInterface}->paintXY($graphics, (((($x + $self->{captionDx}) & 4294967295) ^ 2147483648) - 2147483648), (((($y + $self->{captionDy}) & 4294967295) ^ 2147483648) - 2147483648));
        $self->{overlayAnimationInterface}->paintXY($graphics, (((($x + $self->{captionDx} + $self->{dx}) & 4294967295) ^ 2147483648) - 2147483648), (((($y + $self->{captionDy} + $self->{dy}) & 4294967295) ^ 2147483648) - 2147483648));
}


sub paintThreedXYZ {
    my ($self, $graphics, $x, $y, $z) = @_;
    return $self->SUPER::paintThreedXYZ(@_[1..$#_]) if (@_ != 5) && __PACKAGE__->can('SUPER::paintThreedXYZ');
        $self->{animationInterface}->paintThreedXYZ($graphics, (((($x + $self->{captionDx}) & 4294967295) ^ 2147483648) - 2147483648), (((($y + $self->{captionDy}) & 4294967295) ^ 2147483648) - 2147483648), $z);
        $self->{overlayAnimationInterface}->paintThreedXYZ($graphics, (((($x + $self->{captionDx} + $self->{dx}) & 4294967295) ^ 2147483648) - 2147483648), (((($y + $self->{captionDy} + $self->{dy}) & 4294967295) ^ 2147483648) - 2147483648), $z);
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Graphics ();
use org::allbinary::animation::Animation ();

1;

