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

package org::allbinary::animation::image::AllBinaryJ2SEImageRotationAnimationFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::animation::image::BaseImageAnimationFactory';


sub _init_fields {
    my ($self) = @_;
    $self->{angleIncrementP} = 0 unless exists $self->{angleIncrementP};
    $self->{resizeCanvasForRotation} = 0 unless exists $self->{resizeCanvasForRotation};
}


# throws Exception
sub createDXY {
    my ($class, $image, $width, $height, $dx, $dy, $angleIncrement, $animationBehaviorFactory, $resizeCanvasForRotation) = @_;
        my $imageRotationAnimationFactory = 'org::allbinary::animation::image::AllBinaryJ2SEImageRotationAnimationFactory'->new($image, $width, $height, $angleIncrement, $animationBehaviorFactory, $resizeCanvasForRotation);
        $imageRotationAnimationFactory->{animationFactoryInitializationVisitor}->{dx} = $dx;
        $imageRotationAnimationFactory->{animationFactoryInitializationVisitor}->{dy} = $dy;
        $imageRotationAnimationFactory->{animationFactoryInitializationVisitor}->{originalDx} = $dx;
        $imageRotationAnimationFactory->{animationFactoryInitializationVisitor}->{originalDy} = $dy;
        return $imageRotationAnimationFactory;
}


sub new {
    my ($class, $image, $width, $height, $angleIncrement, $animationBehaviorFactory, $resizeCanvasForRotation) = @_;
    @{$java::lang::Object::jpre{$class}}{'angleIncrementP', 'resizeCanvasForRotation'} = (0, 0); my $self = $class->SUPER::new($image, ($java::lang::Object::jloaded{'org::allbinary::logic::math::PrimitiveIntUtil'} // java::lang::Object::jload('org::allbinary::logic::math::PrimitiveIntUtil'))->getArrayInstance(), $width, $height, 0, 0, $animationBehaviorFactory);
    _init_fields($self);
        # super(...) made $self above
        $self->{angleIncrementP} = $angleIncrement;
        $self->{resizeCanvasForRotation} = $resizeCanvasForRotation;
    return $self;
}


# throws Exception
sub getCanvasImage {
    my ($self) = @_;
    return $self->SUPER::getCanvasImage(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getCanvasImage');
        my $features = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::Features'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::Features'))->getInstance();
        if ($self->{resizeCanvasForRotation} && !($features->isDefault(($java::lang::Object::jloaded{'org::allbinary::graphics::opengles::OpenGLFeatureFactory'} // java::lang::Object::jload('org::allbinary::graphics::opengles::OpenGLFeatureFactory'))->getInstance()->{OPENGL}))) {
            return ($java::lang::Object::jloaded{'org::allbinary::media::image::ImageCopyUtil'} // java::lang::Object::jload('org::allbinary::media::image::ImageCopyUtil'))->getInstance()->createImageScale($self->getImage(), 1.44, 0);
        } else {
            return $self->getImage();
        }
}


# throws Exception
sub getInstance {
    my ($self, $instanceId) = @_;
    return $self->SUPER::getInstance(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getInstance');
        my $imageCopyUtil = ($java::lang::Object::jloaded{'org::allbinary::media::image::ImageCopyUtil'} // java::lang::Object::jload('org::allbinary::media::image::ImageCopyUtil'))->getInstance();
        my $canvasImage = $self->getCanvasImage();
        my $scaledImage = $self->{animationFactoryImageScaleUtil}->createImage($canvasImage, $self->{animationFactoryInitializationVisitor}->{width}, $self->{animationFactoryInitializationVisitor}->{height}, $self->{scaleProperties}->{scaleWidth}, $self->{scaleProperties}->{scaleHeight});
        my $openGLUtil = ($java::lang::Object::jloaded{'org::allbinary::graphics::opengles::OpenGLUtil'} // java::lang::Object::jload('org::allbinary::graphics::opengles::OpenGLUtil'))->getInstance();
        $scaledImage = $openGLUtil->addImage($scaledImage);
        my $copyOfScaledImage = $imageCopyUtil->createImageForRotation($scaledImage);
        if ($self->{animationFactoryInitializationVisitor}->{dx} != 0 || $self->{animationFactoryInitializationVisitor}->{dy} != 0) {
            $self->{animationFactoryImageScaleUtil}->processAdjust($self);
            return ($java::lang::Object::jloaded{'org::allbinary::animation::image::AllBinaryAdjustedJ2SEImageRotationAnimation'} // java::lang::Object::jload('org::allbinary::animation::image::AllBinaryAdjustedJ2SEImageRotationAnimation'))->new($scaledImage, $copyOfScaledImage, ($java::lang::Object::jloaded{'org::allbinary::math::AngleInfo'} // java::lang::Object::jload('org::allbinary::math::AngleInfo'))->getInstance($self->{angleIncrementP}), ($java::lang::Object::jloaded{'org::allbinary::math::AngleFactory'} // java::lang::Object::jload('org::allbinary::math::AngleFactory'))->getInstance()->{TOTAL_ANGLE}, $self->{animationFactoryInitializationVisitor}->{dx}, $self->{animationFactoryInitializationVisitor}->{dy}, $self->{animationBehaviorFactory}->getOrCreateInstance());
        } else {
            return ($java::lang::Object::jloaded{'org::allbinary::animation::image::AllBinaryJ2SEImageRotationAnimation'} // java::lang::Object::jload('org::allbinary::animation::image::AllBinaryJ2SEImageRotationAnimation'))->new($scaledImage, $copyOfScaledImage, ($java::lang::Object::jloaded{'org::allbinary::math::AngleInfo'} // java::lang::Object::jload('org::allbinary::math::AngleInfo'))->getInstance($self->{angleIncrementP}), ($java::lang::Object::jloaded{'org::allbinary::math::AngleFactory'} // java::lang::Object::jload('org::allbinary::math::AngleFactory'))->getInstance()->{TOTAL_ANGLE}, $self->{animationBehaviorFactory}->getOrCreateInstance());
        }
}


sub getAngleIncrement {
    my ($self) = @_;
    return $self->SUPER::getAngleIncrement(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getAngleIncrement');
        return $self->{angleIncrementP};
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use org::allbinary::animation::Animation ();
# lazy: use org::allbinary::animation::AnimationBehaviorFactory ();
# lazy: use org::allbinary::game::configuration::feature::Features ();
# lazy: use org::allbinary::graphics::opengles::OpenGLFeatureFactory ();
# lazy: use org::allbinary::graphics::opengles::OpenGLUtil ();
# lazy: use org::allbinary::logic::math::PrimitiveIntUtil ();
# lazy: use org::allbinary::math::AngleFactory ();
# lazy: use org::allbinary::math::AngleInfo ();
# lazy: use org::allbinary::media::image::ImageCopyUtil ();
use org::allbinary::animation::image::BaseImageAnimationFactory ();
# lazy: use org::allbinary::animation::image::AllBinaryJ2SEImageRotationAnimation ();
# lazy: use org::allbinary::animation::image::AllBinaryAdjustedJ2SEImageRotationAnimation ();

1;

