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

package org::allbinary::animation::image::sprite::SpriteIndexedAnimationFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use parent -norequire,'org::allbinary::animation::image::BaseImageAnimationFactory','org::allbinary::animation::ProceduralAnimationInterfaceFactoryInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{animationFactorySpriteScaleUtil} = ($java::lang::Object::jloaded{'org::allbinary::image::sprite::AnimationFactorySpriteScaleUtil'} // java::lang::Object::jload('org::allbinary::image::sprite::AnimationFactorySpriteScaleUtil'))->getInstance();
    $self->{basicColorArray} = ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorUtil'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorUtil'))->getInstance()->{ZERO_ARRAY};
}


# throws Exception
sub createCWHDXY {
    my ($class, $image, $basicColorArray, $width, $height, $dx, $dy, $animationBehaviorFactory) = @_;
        return 'org::allbinary::animation::image::sprite::SpriteIndexedAnimationFactory'->new($image, $basicColorArray, ($java::lang::Object::jloaded{'org::allbinary::logic::math::PrimitiveIntUtil'} // java::lang::Object::jload('org::allbinary::logic::math::PrimitiveIntUtil'))->getArrayInstance(), $width, $height, $dx, $dy, $animationBehaviorFactory);
}


# throws Exception
sub createCWH {
    my ($class, $image, $basicColorArray, $width, $height, $animationBehaviorFactory) = @_;
        my $spriteIndexedAnimationFactory = 'org::allbinary::animation::image::sprite::SpriteIndexedAnimationFactory'->new($image, $basicColorArray, ($java::lang::Object::jloaded{'org::allbinary::logic::math::PrimitiveIntUtil'} // java::lang::Object::jload('org::allbinary::logic::math::PrimitiveIntUtil'))->getArrayInstance(), $width, $height, 0, 0, $animationBehaviorFactory);
        $spriteIndexedAnimationFactory->initHWH();
        return $spriteIndexedAnimationFactory;
}


# throws Exception
sub createWH {
    my ($class, $image, $width, $height, $animationBehaviorFactory) = @_;
        return 'org::allbinary::animation::image::sprite::SpriteIndexedAnimationFactory'->new($image, ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorUtil'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorUtil'))->getInstance()->{ZERO_ARRAY}, ($java::lang::Object::jloaded{'org::allbinary::logic::math::PrimitiveIntUtil'} // java::lang::Object::jload('org::allbinary::logic::math::PrimitiveIntUtil'))->getArrayInstance(), $width, $height, 0, 0, $animationBehaviorFactory);
}


sub new {
    my ($class, $image, $basicColorArray, $sequenceArray, $width, $height, $dx, $dy, $animationBehaviorFactory) = @_;
    my $self = $class->SUPER::new($image, $sequenceArray, $width, $height, $dx, $dy, $animationBehaviorFactory);
    _init_fields($self);
        # super(...) made $self above
        $self->{basicColorArray} = $basicColorArray;
    return $self;
}


sub initHWH {
    my ($self) = @_;
    return $self->SUPER::initHWH(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::initHWH');
        $self->{animationFactoryInitializationVisitor}->{dx} = ((((-((do { use integer; $self->{animationFactoryInitializationVisitor}->{width} >> 2 }))) & 4294967295) ^ 2147483648) - 2147483648);
        $self->{animationFactoryInitializationVisitor}->{dy} = ((((-((do { use integer; $self->{animationFactoryInitializationVisitor}->{height} >> 2 }))) & 4294967295) ^ 2147483648) - 2147483648);
        if (($java::lang::Object::jloaded{'org::allbinary::AndroidUtil'} // java::lang::Object::jload('org::allbinary::AndroidUtil'))->isAndroid()) {
            do { my $jo = $self->{animationFactoryInitializationVisitor}; $jo->{dx} = (((($jo->{dx} + (3)) & 4294967295) ^ 2147483648) - 2147483648) };
        }
}


# throws Exception
sub getInstance {
    my ($self, $instanceId) = @_;
    return $self->SUPER::getInstance(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getInstance');
        my $sprite = $self->{animationFactorySpriteScaleUtil}->createImage($self->getImage(), $self->{animationFactoryInitializationVisitor}->{width}, $self->{animationFactoryInitializationVisitor}->{height}, $self->{scaleProperties}->{scaleWidth}, $self->{scaleProperties}->{scaleHeight});
        if ($self->{animationFactoryInitializationVisitor}->{dx} != 0 || $self->{animationFactoryInitializationVisitor}->{dy} != 0) {
            return ($java::lang::Object::jloaded{'org::allbinary::animation::image::sprite::AdjustedSpriteIndexedAnimation'} // java::lang::Object::jload('org::allbinary::animation::image::sprite::AdjustedSpriteIndexedAnimation'))->new($sprite, $self->getImage(), $self->{basicColorArray}, $self->{animationFactoryInitializationVisitor}->{dx}, $self->{animationFactoryInitializationVisitor}->{dy}, $self->{animationBehaviorFactory}->getOrCreateInstance());
        } else {
            return ($java::lang::Object::jloaded{'org::allbinary::animation::image::sprite::SpriteIndexedAnimation'} // java::lang::Object::jload('org::allbinary::animation::image::sprite::SpriteIndexedAnimation'))->new($sprite, $self->getImage(), $self->{basicColorArray}, $self->{animationBehaviorFactory}->getOrCreateInstance());
        }
}


# throws Exception
sub getInstanceAnimation {
    my ($self, $animationInterface) = @_;
    return $self->SUPER::getInstanceAnimation(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::animation::Animation'))) && __PACKAGE__->can('SUPER::getInstanceAnimation');
        return $self->getInstance(0);
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use javax::microedition::lcdui::game::Sprite ();
# lazy: use org::allbinary::AndroidUtil ();
# lazy: use org::allbinary::animation::Animation ();
# lazy: use org::allbinary::animation::AnimationBehaviorFactory ();
use org::allbinary::animation::ProceduralAnimationInterfaceFactoryInterface ();
use org::allbinary::animation::image::BaseImageAnimationFactory ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::graphics::color::BasicColorUtil ();
# lazy: use org::allbinary::image::sprite::AnimationFactorySpriteScaleUtil ();
# lazy: use org::allbinary::logic::math::PrimitiveIntUtil ();
# lazy: use org::allbinary::animation::image::sprite::SpriteIndexedAnimation ();
# lazy: use org::allbinary::animation::image::sprite::AdjustedSpriteIndexedAnimation ();

1;

