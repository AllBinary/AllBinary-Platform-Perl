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

package org::allbinary::animation::image::AllBinaryHTMLImageRotationAnimationFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::animation::image::BaseImageAnimationFactory';


sub _init_fields {
    my ($self) = @_;
    $self->{angleIncrement} = 0 unless exists $self->{angleIncrement};
}


# throws Exception
sub createFactoryADXY {
    my ($class, $image, $width, $height, $dx, $dy, $angleIncrement, $animationBehaviorFactory) = @_;
        my $htmlImageRotationAnimationFactory = 'org::allbinary::animation::image::AllBinaryHTMLImageRotationAnimationFactory'->new($image, $width, $height, $angleIncrement, $animationBehaviorFactory);
        $htmlImageRotationAnimationFactory->init($dx, $dy);
        return $htmlImageRotationAnimationFactory;
}


sub new {
    my ($class, $image, $width, $height, $angleIncrement, $animationBehaviorFactory) = @_;
    @{$java::lang::Object::jpre{$class}}{'angleIncrement'} = (0); my $self = $class->SUPER::new($image, ($java::lang::Object::jloaded{'org::allbinary::logic::math::PrimitiveIntUtil'} // java::lang::Object::jload('org::allbinary::logic::math::PrimitiveIntUtil'))->getArrayInstance(), $width, $height, 0, 0, $animationBehaviorFactory);
    _init_fields($self);
        # super(...) made $self above
        $self->{angleIncrement} = $angleIncrement;
    return $self;
}


sub init {
    my ($self, $dx, $dy) = @_;
    return $self->SUPER::init(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::init');
        $self->{animationFactoryInitializationVisitor}->{dx} = $dx;
        $self->{animationFactoryInitializationVisitor}->{dy} = $dy;
        $self->{animationFactoryInitializationVisitor}->{originalDx} = $dx;
        $self->{animationFactoryInitializationVisitor}->{originalDy} = $dy;
}


# throws Exception
sub getInstance {
    my ($self, $instanceId) = @_;
    return $self->SUPER::getInstance(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getInstance');
        my $scaledImage = $self->{animationFactoryImageScaleUtil}->createImage($self->getImage(), $self->{animationFactoryInitializationVisitor}->{width}, $self->{animationFactoryInitializationVisitor}->{height}, $self->{scaleProperties}->{scaleWidth}, $self->{scaleProperties}->{scaleHeight});
        my $copyOfScaledImage = ($java::lang::Object::jloaded{'org::allbinary::media::image::ImageCopyUtil'} // java::lang::Object::jload('org::allbinary::media::image::ImageCopyUtil'))->getInstance()->createImage($scaledImage);
        if ($self->{animationFactoryInitializationVisitor}->{dx} != 0 || $self->{animationFactoryInitializationVisitor}->{dy} != 0) {
            $self->{animationFactoryImageScaleUtil}->processAdjust($self);
            return ($java::lang::Object::jloaded{'org::allbinary::animation::image::AllBinaryAdjustedHTMLImageRotationAnimation'} // java::lang::Object::jload('org::allbinary::animation::image::AllBinaryAdjustedHTMLImageRotationAnimation'))->new($scaledImage, $copyOfScaledImage, ($java::lang::Object::jloaded{'org::allbinary::math::AngleInfo'} // java::lang::Object::jload('org::allbinary::math::AngleInfo'))->getInstance($self->getAngleIncrement()), ($java::lang::Object::jloaded{'org::allbinary::math::AngleFactory'} // java::lang::Object::jload('org::allbinary::math::AngleFactory'))->getInstance()->{TOTAL_ANGLE}, $self->{animationFactoryInitializationVisitor}->{dx}, $self->{animationFactoryInitializationVisitor}->{dy}, $self->{animationBehaviorFactory}->getOrCreateInstance());
        } else {
            return ($java::lang::Object::jloaded{'org::allbinary::animation::image::AllBinaryHTMLImageRotationAnimation'} // java::lang::Object::jload('org::allbinary::animation::image::AllBinaryHTMLImageRotationAnimation'))->new($scaledImage, $copyOfScaledImage, ($java::lang::Object::jloaded{'org::allbinary::math::AngleInfo'} // java::lang::Object::jload('org::allbinary::math::AngleInfo'))->getInstance($self->{angleIncrement}), ($java::lang::Object::jloaded{'org::allbinary::math::AngleFactory'} // java::lang::Object::jload('org::allbinary::math::AngleFactory'))->getInstance()->{TOTAL_ANGLE}, $self->{animationBehaviorFactory}->getOrCreateInstance());
        }
}


sub getAngleIncrement {
    my ($self) = @_;
    return $self->SUPER::getAngleIncrement(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getAngleIncrement');
        return $self->{angleIncrement};
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use org::allbinary::animation::Animation ();
# lazy: use org::allbinary::animation::AnimationBehaviorFactory ();
# lazy: use org::allbinary::game::configuration::GameConfigurationCentral ();
# lazy: use org::allbinary::logic::math::PrimitiveIntUtil ();
# lazy: use org::allbinary::media::image::ImageCopyUtil ();
# lazy: use org::allbinary::math::AngleFactory ();
# lazy: use org::allbinary::math::AngleInfo ();
use org::allbinary::animation::image::BaseImageAnimationFactory ();
# lazy: use org::allbinary::animation::image::AllBinaryHTMLImageRotationAnimation ();
# lazy: use org::allbinary::animation::image::AllBinaryAdjustedHTMLImageRotationAnimation ();

1;

