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

package org::allbinary::animation::image::AllBinaryAndroidImageRotationAnimationFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use parent -norequire,'org::allbinary::animation::image::BaseImageAnimationFactory';


sub _init_fields {
    my ($self) = @_;
    $self->{angleIncrement} = 0 unless exists $self->{angleIncrement};
    $self->{resizeCanvasForRotation} = 0 unless exists $self->{resizeCanvasForRotation};
}


# throws Exception
sub createFactory {
    my ($class, $image, $width, $height, $animationBehaviorFactory) = @_;
        return 'org::allbinary::animation::image::AllBinaryAndroidImageRotationAnimationFactory'->new($image, $width, $height, ((int((((((int(($java::lang::Object::jloaded{'org::allbinary::math::AngleFactory'} // java::lang::Object::jload('org::allbinary::math::AngleFactory'))->getInstance()->{TOTAL_ANGLE} / ($java::lang::Object::jloaded{'org::allbinary::game::configuration::GameConfigurationCentral'} // java::lang::Object::jload('org::allbinary::game::configuration::GameConfigurationCentral'))->getInstance()->getGameControlFidelity())) & 4294967295) ^ 2147483648) - 2147483648))) + 32768) % 65536 - 32768), $animationBehaviorFactory, 0);
}


# throws Exception
sub createFactoryA {
    my ($class, $image, $width, $height, $angleIncrement, $animationBehaviorFactory) = @_;
        return 'org::allbinary::animation::image::AllBinaryAndroidImageRotationAnimationFactory'->new($image, $width, $height, $angleIncrement, $animationBehaviorFactory, 0);
}


# throws Exception
sub createFactoryU {
    my ($class, $image, $animationBehaviorFactory) = @_;
        my $androidImageRotationAnimationFactory = 'org::allbinary::animation::image::AllBinaryAndroidImageRotationAnimationFactory'->new($image, $image->getWidth(), $image->getHeight(), ((int((((((int(($java::lang::Object::jloaded{'org::allbinary::math::AngleFactory'} // java::lang::Object::jload('org::allbinary::math::AngleFactory'))->getInstance()->{TOTAL_ANGLE} / ($java::lang::Object::jloaded{'org::allbinary::game::configuration::GameConfigurationCentral'} // java::lang::Object::jload('org::allbinary::game::configuration::GameConfigurationCentral'))->getInstance()->getGameControlFidelity())) & 4294967295) ^ 2147483648) - 2147483648))) + 32768) % 65536 - 32768), $animationBehaviorFactory, 0);
        $androidImageRotationAnimationFactory->init(((((-((do { use integer; $image->getWidth() >> 2 }))) & 4294967295) ^ 2147483648) - 2147483648), ((((-((do { use integer; $image->getHeight() >> 2 }))) & 4294967295) ^ 2147483648) - 2147483648));
        return $androidImageRotationAnimationFactory;
}


# throws Exception
sub createFactoryDXYU {
    my ($class, $image, $dx, $dy, $animationBehaviorFactory) = @_;
        my $androidImageRotationAnimationFactory = 'org::allbinary::animation::image::AllBinaryAndroidImageRotationAnimationFactory'->new($image, $image->getWidth(), $image->getHeight(), ((int((((((int(($java::lang::Object::jloaded{'org::allbinary::math::AngleFactory'} // java::lang::Object::jload('org::allbinary::math::AngleFactory'))->getInstance()->{TOTAL_ANGLE} / ($java::lang::Object::jloaded{'org::allbinary::game::configuration::GameConfigurationCentral'} // java::lang::Object::jload('org::allbinary::game::configuration::GameConfigurationCentral'))->getInstance()->getGameControlFidelity())) & 4294967295) ^ 2147483648) - 2147483648))) + 32768) % 65536 - 32768), $animationBehaviorFactory, 0);
        $androidImageRotationAnimationFactory->init($dx, $dy);
        return $androidImageRotationAnimationFactory;
}


# throws Exception
sub createFactoryADXY {
    my ($class, $image, $width, $height, $dx, $dy, $angleIncrement, $animationBehaviorFactory, $resizeCanvasForRotation) = @_;
        my $androidImageRotationAnimationFactory = 'org::allbinary::animation::image::AllBinaryAndroidImageRotationAnimationFactory'->new($image, $width, $height, $angleIncrement, $animationBehaviorFactory, $resizeCanvasForRotation);
        $androidImageRotationAnimationFactory->init($dx, $dy);
        return $androidImageRotationAnimationFactory;
}


sub init {
    my ($self, $dx, $dy) = @_;
    return $self->SUPER::init(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::init');
        $self->{animationFactoryInitializationVisitor}->{dx} = $dx;
        $self->{animationFactoryInitializationVisitor}->{dy} = $dy;
        $self->{animationFactoryInitializationVisitor}->{originalDx} = $dx;
        $self->{animationFactoryInitializationVisitor}->{originalDy} = $dy;
}


sub new {
    my ($class, $image, $width, $height, $angleIncrement, $animationBehaviorFactory, $resizeCanvasForRotation) = @_;
    @{$java::lang::Object::jpre{$class}}{'angleIncrement', 'resizeCanvasForRotation'} = (0, 0); my $self = $class->SUPER::new($image, ($java::lang::Object::jloaded{'org::allbinary::logic::math::PrimitiveIntUtil'} // java::lang::Object::jload('org::allbinary::logic::math::PrimitiveIntUtil'))->getArrayInstance(), $width, $height, 0, 0, $animationBehaviorFactory);
    _init_fields($self);
        # super(...) made $self above
        $self->{angleIncrement} = $angleIncrement;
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
        my $canvasImage = $self->getCanvasImage();
        my $scaledImage = $self->{animationFactoryImageScaleUtil}->createImage($canvasImage, $self->{animationFactoryInitializationVisitor}->{width}, $self->{animationFactoryInitializationVisitor}->{height}, $self->{scaleProperties}->{scaleWidth}, $self->{scaleProperties}->{scaleHeight});
        my $copyOfScaledImage = ($java::lang::Object::jloaded{'org::allbinary::media::image::ImageCopyUtil'} // java::lang::Object::jload('org::allbinary::media::image::ImageCopyUtil'))->getInstance()->createImage($scaledImage);
        if ($self->{animationFactoryInitializationVisitor}->{dx} != 0 || $self->{animationFactoryInitializationVisitor}->{dy} != 0) {
            $self->{animationFactoryImageScaleUtil}->processAdjust($self);
            return ($java::lang::Object::jloaded{'org::allbinary::animation::image::AllBinaryAdjustedAndroidImageRotationAnimation'} // java::lang::Object::jload('org::allbinary::animation::image::AllBinaryAdjustedAndroidImageRotationAnimation'))->new($scaledImage, $copyOfScaledImage, ($java::lang::Object::jloaded{'org::allbinary::math::AngleInfo'} // java::lang::Object::jload('org::allbinary::math::AngleInfo'))->getInstance($self->{angleIncrement}), ($java::lang::Object::jloaded{'org::allbinary::math::AngleFactory'} // java::lang::Object::jload('org::allbinary::math::AngleFactory'))->getInstance()->{TOTAL_ANGLE}, $self->{animationFactoryInitializationVisitor}->{dx}, $self->{animationFactoryInitializationVisitor}->{dy}, $self->{animationBehaviorFactory}->getOrCreateInstance());
        } else {
            return ($java::lang::Object::jloaded{'org::allbinary::animation::image::AllBinaryFlickerAndroidImageRotationAnimation'} // java::lang::Object::jload('org::allbinary::animation::image::AllBinaryFlickerAndroidImageRotationAnimation'))->new($scaledImage, $copyOfScaledImage, ($java::lang::Object::jloaded{'org::allbinary::math::AngleInfo'} // java::lang::Object::jload('org::allbinary::math::AngleInfo'))->getInstance($self->{angleIncrement}), ($java::lang::Object::jloaded{'org::allbinary::math::AngleFactory'} // java::lang::Object::jload('org::allbinary::math::AngleFactory'))->getInstance()->{TOTAL_ANGLE}, $self->{animationBehaviorFactory}->getOrCreateInstance());
        }
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use org::allbinary::animation::Animation ();
# lazy: use org::allbinary::animation::AnimationBehaviorFactory ();
# lazy: use org::allbinary::game::configuration::GameConfigurationCentral ();
# lazy: use org::allbinary::game::configuration::feature::Features ();
# lazy: use org::allbinary::graphics::opengles::OpenGLFeatureFactory ();
# lazy: use org::allbinary::logic::math::PrimitiveIntUtil ();
# lazy: use org::allbinary::media::image::ImageCopyUtil ();
# lazy: use org::allbinary::math::AngleFactory ();
# lazy: use org::allbinary::math::AngleInfo ();
use org::allbinary::animation::image::BaseImageAnimationFactory ();
# lazy: use org::allbinary::animation::image::AllBinaryFlickerAndroidImageRotationAnimation ();
# lazy: use org::allbinary::animation::image::AllBinaryAdjustedAndroidImageRotationAnimation ();

1;

