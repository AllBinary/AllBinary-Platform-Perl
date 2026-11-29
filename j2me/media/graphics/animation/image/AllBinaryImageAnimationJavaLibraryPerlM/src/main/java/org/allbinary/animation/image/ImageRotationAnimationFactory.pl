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

package org::allbinary::animation::image::ImageRotationAnimationFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::animation::image::BaseImageAnimationFactory';


sub _init_fields {
    my ($self) = @_;
    $self->{angleIncrement} = undef unless exists $self->{angleIncrement};
}


sub new {
    my ($class, $image, $width, $height, $dx, $dy, $angleIncrement, $animationBehaviorFactory) = @_;
    my $self = $class->SUPER::new($image, 'org::allbinary::logic::math::PrimitiveIntUtil'->getArrayInstance(), $width, $height, 0, 0, $animationBehaviorFactory);
    _init_fields($self);
        # super(...) made $self above
        $self->{angleIncrement} = $angleIncrement;
        $self->{animationFactoryInitializationVisitor}->{dx} = $dx;
        $self->{animationFactoryInitializationVisitor}->{dy} = $dy;
    return $self;
}


# throws Exception
sub getInstance {
    my ($self, $instanceId) = @_;
    return $self->SUPER::getInstance(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getInstance');
        if ($self->{animationFactoryInitializationVisitor}->{dx} != 0 || $self->{animationFactoryInitializationVisitor}->{dy} != 0) {
            $self->{animationFactoryImageScaleUtil}->processAdjust($self);
            return 'org::allbinary::animation::image::AdjustedImageBaseRotationAnimation'->new($self->getImage(), 'org::allbinary::math::AngleInfo'->getInstance($self->{angleIncrement}), 'org::allbinary::math::AngleFactory'->getInstance()->{TOTAL_ANGLE}, $self->{animationFactoryInitializationVisitor}->{dx}, $self->{animationFactoryInitializationVisitor}->{dy}, $self->{animationBehaviorFactory}->getOrCreateInstance());
        } else {
            return 'org::allbinary::animation::image::ImageBaseRotationAnimation'->new($self->getImage(), 'org::allbinary::math::AngleInfo'->getInstance($self->{angleIncrement}), 'org::allbinary::math::AngleFactory'->getInstance()->{TOTAL_ANGLE}, $self->{animationBehaviorFactory}->getOrCreateInstance());
        }
}


sub getAngleIncrementP {
    my ($self) = @_;
    return $self->SUPER::getAngleIncrementP(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getAngleIncrementP');
        return $self->{angleIncrement};
}

use java::lang::Object ();
use javax::microedition::lcdui::Image ();
use org::allbinary::animation::Animation ();
use org::allbinary::animation::AnimationBehaviorFactory ();
use org::allbinary::game::configuration::GameConfigurationCentral ();
use org::allbinary::logic::math::PrimitiveIntUtil ();
use org::allbinary::math::AngleFactory ();
use org::allbinary::math::AngleInfo ();
use org::allbinary::animation::image::BaseImageAnimationFactory ();
use org::allbinary::animation::image::ImageBaseRotationAnimation ();
use org::allbinary::animation::image::AdjustedImageBaseRotationAnimation ();

1;

