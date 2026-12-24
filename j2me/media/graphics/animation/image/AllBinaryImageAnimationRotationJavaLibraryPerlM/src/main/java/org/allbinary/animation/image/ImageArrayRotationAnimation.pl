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

package org::allbinary::animation::image::ImageArrayRotationAnimation;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::animation::image::ImageArrayBaseRotationAnimation';


sub _init_fields {
    my ($self) = @_;
    $self->{expectedTotalFrames} = 0 unless exists $self->{expectedTotalFrames};
}


# throws Exception
sub createAnimation {
    my ($class, $anyType, $animationBehavior) = @_;
        my $imageRotationAnimationInfo = $anyType;
        return 'org::allbinary::animation::image::ImageArrayRotationAnimation'->new($imageRotationAnimationInfo->getImageArray(), $imageRotationAnimationInfo->getAngleInfoP(), $imageRotationAnimationInfo->getTotalAngle(), $animationBehavior);
}


sub new {
    my ($class, $imageArray, $angleInfo, $totalAngle, $animationBehavior) = @_;
    @{$java::lang::Object::jpre{$class}}{'expectedTotalFrames'} = (0); my $self = $class->SUPER::new($imageArray, $angleInfo, $animationBehavior);
    _init_fields($self);
        # super(...) made $self above
        $self->initImageArray($imageArray, $angleInfo, $totalAngle);
    return $self;
}


# throws Exception
sub initImageArray {
    my ($self, $imageArray, $angleInfo, $totalAngle) = @_;
    return $self->SUPER::initImageArray(@_[1..$#_]) if (@_ != 4 || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::math::AngleInfo'))) && __PACKAGE__->can('SUPER::initImageArray');
        $self->{expectedTotalFrames} = ((((int($totalAngle / $self->{angleInfo}->getAngleIncrementInfo()->getAngleIncrement())) & 4294967295) ^ 2147483648) - 2147483648);
        $self->{angleInfo}->adjustAngle(0);
        if ((0 + $self->{expectedTotalFrames}) != $self->getSize()) {
            die java::lang::Throwable::jnew('java::lang::Exception', "Wrong Number of Frames");
        }
}


sub setImageArray {
    my ($self, $imageArray) = @_;
    return $self->SUPER::setImageArray(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setImageArray');
        $self->SUPER::setImageArray($imageArray);
        $self->{angleInfo}->adjustAngle(0);
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use org::allbinary::animation::AnimationBehavior ();
# lazy: use org::allbinary::math::AngleInfo ();
use org::allbinary::animation::image::ImageArrayBaseRotationAnimation ();

1;

