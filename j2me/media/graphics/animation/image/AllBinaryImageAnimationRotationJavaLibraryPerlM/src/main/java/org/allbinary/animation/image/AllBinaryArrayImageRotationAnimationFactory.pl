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

package org::allbinary::animation::image::AllBinaryArrayImageRotationAnimationFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::animation::image::BaseImageAnimationFactory';


sub _init_fields {
    my ($self) = @_;
    $self->{imageArray} = ($javax::microedition::lcdui::NullImage::NULL_IMAGE_ARRAY // java::lang::Object::jstatic('javax::microedition::lcdui::NullImage', 'NULL_IMAGE_ARRAY'));
    $self->{angleIncrement} = 0 unless exists $self->{angleIncrement};
}


# throws Exception
sub createFactory {
    my ($class, $image, $dx, $dy) = @_;
        my $arrayImageRotationAnimationFactory = 'org::allbinary::animation::image::AllBinaryArrayImageRotationAnimationFactory'->new($image, $image->getWidth(), $image->getHeight(), ((((int(($java::lang::Object::jloaded{'org::allbinary::math::AngleFactory'} // java::lang::Object::jload('org::allbinary::math::AngleFactory'))->getInstance()->{TOTAL_ANGLE} / ($java::lang::Object::jloaded{'org::allbinary::game::configuration::GameConfigurationCentral'} // java::lang::Object::jload('org::allbinary::game::configuration::GameConfigurationCentral'))->getInstance()->getGameControlFidelity())) & 4294967295) ^ 2147483648) - 2147483648), ($java::lang::Object::jloaded{'org::allbinary::animation::AnimationBehaviorFactory'} // java::lang::Object::jload('org::allbinary::animation::AnimationBehaviorFactory'))->getInstance());
        $arrayImageRotationAnimationFactory->initDXY($dx, $dy);
        return $arrayImageRotationAnimationFactory;
}


# throws Exception
sub createFactoryA {
    my ($class, $image, $dx, $dy, $angleIncrement) = @_;
        my $arrayImageRotationAnimationFactory = 'org::allbinary::animation::image::AllBinaryArrayImageRotationAnimationFactory'->new($image, $image->getWidth(), $image->getHeight(), $angleIncrement, ($java::lang::Object::jloaded{'org::allbinary::animation::AnimationBehaviorFactory'} // java::lang::Object::jload('org::allbinary::animation::AnimationBehaviorFactory'))->getInstance());
        $arrayImageRotationAnimationFactory->initDXY($dx, $dy);
        return $arrayImageRotationAnimationFactory;
}


sub new {
    my ($class, $image, $width, $height, $angleIncrement, $animationBehaviorFactory) = @_;
    @{$java::lang::Object::jpre{$class}}{'angleIncrement'} = (0); my $self = $class->SUPER::new($image, ($java::lang::Object::jloaded{'org::allbinary::logic::math::PrimitiveIntUtil'} // java::lang::Object::jload('org::allbinary::logic::math::PrimitiveIntUtil'))->getArrayInstance(), $width, $height, 0, 0, $animationBehaviorFactory);
    _init_fields($self);
        # super(...) made $self above
        $self->{angleIncrement} = $angleIncrement;
        $self->init();
    return $self;
}


# throws Exception
sub init {
    my ($self) = @_;
    return $self->SUPER::init(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::init');
        $self->setImageArray(($java::lang::Object::jloaded{'org::allbinary::media::image::ImageToRotationImageArrayUtil'} // java::lang::Object::jload('org::allbinary::media::image::ImageToRotationImageArrayUtil'))->getInstance()->generate($self->getImage(), $self->getAngleIncrement(), ($java::lang::Object::jloaded{'org::allbinary::math::AngleFactory'} // java::lang::Object::jload('org::allbinary::math::AngleFactory'))->getInstance()->{TOTAL_ANGLE}));
}


sub initDXY {
    my ($self, $dx, $dy) = @_;
    return $self->SUPER::initDXY(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::initDXY');
        $self->{animationFactoryInitializationVisitor}->{dx} = $dx;
        $self->{animationFactoryInitializationVisitor}->{dy} = $dy;
        $self->{animationFactoryInitializationVisitor}->{originalDx} = $dx;
        $self->{animationFactoryInitializationVisitor}->{originalDy} = $dy;
}


# throws Exception
sub getInstance {
    my ($self, $instanceId) = @_;
    return $self->SUPER::getInstance(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getInstance');
        my $scaledImageArray = [(undef) x (scalar(@{$self->{imageArray}}))];
        my $size = scalar(@{$scaledImageArray});
        my $image = $self->getImage();
        for (my $index = 0; $index < $size; $index++) {
            $scaledImageArray->[$index] = $self->{animationFactoryImageScaleUtil}->createImage($image, $image->getWidth(), $image->getHeight(), $self->{scaleProperties}->{scaleWidth}, $self->{scaleProperties}->{scaleHeight});
        }
        if ($self->{animationFactoryInitializationVisitor}->{dx} != 0 || $self->{animationFactoryInitializationVisitor}->{dy} != 0) {
            $self->{animationFactoryImageScaleUtil}->processAdjust($self);
            return ($java::lang::Object::jloaded{'org::allbinary::animation::image::AdjustedImageArrayRotationAnimation'} // java::lang::Object::jload('org::allbinary::animation::image::AdjustedImageArrayRotationAnimation'))->new($scaledImageArray, ($java::lang::Object::jloaded{'org::allbinary::math::AngleInfo'} // java::lang::Object::jload('org::allbinary::math::AngleInfo'))->getInstance(((int($self->getAngleIncrement()) + 32768) % 65536 - 32768)), ($java::lang::Object::jloaded{'org::allbinary::math::AngleFactory'} // java::lang::Object::jload('org::allbinary::math::AngleFactory'))->getInstance()->{TOTAL_ANGLE}, $self->{animationFactoryInitializationVisitor}->{dx}, $self->{animationFactoryInitializationVisitor}->{dy}, $self->{animationBehaviorFactory}->getOrCreateInstance());
        } else {
            return ($java::lang::Object::jloaded{'org::allbinary::animation::image::ImageArrayRotationAnimation'} // java::lang::Object::jload('org::allbinary::animation::image::ImageArrayRotationAnimation'))->new($scaledImageArray, ($java::lang::Object::jloaded{'org::allbinary::math::AngleInfo'} // java::lang::Object::jload('org::allbinary::math::AngleInfo'))->getInstance(((int($self->getAngleIncrement()) + 32768) % 65536 - 32768)), ($java::lang::Object::jloaded{'org::allbinary::math::AngleFactory'} // java::lang::Object::jload('org::allbinary::math::AngleFactory'))->getInstance()->{TOTAL_ANGLE}, $self->{animationBehaviorFactory}->getOrCreateInstance());
        }
}


sub setImageArray {
    my ($self, $imageArray) = @_;
    return $self->SUPER::setImageArray(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setImageArray');
        $self->{imageArray} = $imageArray;
}


sub getAngleIncrement {
    my ($self) = @_;
    return $self->SUPER::getAngleIncrement(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getAngleIncrement');
        return $self->{angleIncrement};
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Image ();
use javax::microedition::lcdui::NullImage ();
# lazy: use org::allbinary::animation::Animation ();
# lazy: use org::allbinary::animation::AnimationBehaviorFactory ();
# lazy: use org::allbinary::game::configuration::GameConfigurationCentral ();
# lazy: use org::allbinary::logic::math::PrimitiveIntUtil ();
# lazy: use org::allbinary::math::AngleFactory ();
# lazy: use org::allbinary::math::AngleInfo ();
# lazy: use org::allbinary::media::image::ImageToRotationImageArrayUtil ();
use org::allbinary::animation::image::BaseImageAnimationFactory ();
# lazy: use org::allbinary::animation::image::ImageArrayRotationAnimation ();
# lazy: use org::allbinary::animation::image::AdjustedImageArrayRotationAnimation ();

1;

