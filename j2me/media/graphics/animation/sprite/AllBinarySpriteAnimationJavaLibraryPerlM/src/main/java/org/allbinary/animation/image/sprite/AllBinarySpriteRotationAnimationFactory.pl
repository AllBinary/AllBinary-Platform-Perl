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

package org::allbinary::animation::image::sprite::AllBinarySpriteRotationAnimationFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use parent -norequire,'org::allbinary::animation::image::BaseImageAnimationFactory','org::allbinary::animation::ProceduralAnimationInterfaceFactoryInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{animationFactorySpriteScaleUtil} = ($java::lang::Object::jloaded{'org::allbinary::image::sprite::AnimationFactorySpriteScaleUtil'} // java::lang::Object::jload('org::allbinary::image::sprite::AnimationFactorySpriteScaleUtil'))->getInstance();
}


# throws Exception
sub createWHDY {
    my ($class, $image, $dx, $dy, $animationBehaviorFactory) = @_;
        my $spriteRotationAnimationFactory = 'org::allbinary::animation::image::sprite::AllBinarySpriteRotationAnimationFactory'->new($image, ($java::lang::Object::jloaded{'org::allbinary::logic::math::PrimitiveIntUtil'} // java::lang::Object::jload('org::allbinary::logic::math::PrimitiveIntUtil'))->getArrayInstance(), (do { use integer; $image->getHeight() >> 2 }), (do { use integer; $image->getHeight() >> 2 }), 0, 0, $animationBehaviorFactory);
        $spriteRotationAnimationFactory->initWH($dx, $dy);
        return $spriteRotationAnimationFactory;
}


# throws Exception
sub createWH {
    my ($class, $image, $animationBehaviorFactory) = @_;
        return 'org::allbinary::animation::image::sprite::AllBinarySpriteRotationAnimationFactory'->createWHDY($image, 0, 0, $animationBehaviorFactory);
}


# throws Exception
sub createDXY {
    my ($class, $image, $dx, $dy, $animationBehaviorFactory) = @_;
        my $spriteRotationAnimationFactory = 'org::allbinary::animation::image::sprite::AllBinarySpriteRotationAnimationFactory'->new($image, ($java::lang::Object::jloaded{'org::allbinary::logic::math::PrimitiveIntUtil'} // java::lang::Object::jload('org::allbinary::logic::math::PrimitiveIntUtil'))->getArrayInstance(), $image->getHeight(), $image->getHeight(), 0, 0, $animationBehaviorFactory);
        $spriteRotationAnimationFactory->init($dx, $dy);
        return $spriteRotationAnimationFactory;
}


# throws Exception
sub createDXYQ {
    my ($class, $image, $dx, $dy, $animationBehaviorFactory) = @_;
        my $spriteRotationAnimationFactory = 'org::allbinary::animation::image::sprite::AllBinarySpriteRotationAnimationFactory'->new($image, ($java::lang::Object::jloaded{'org::allbinary::logic::math::PrimitiveIntUtil'} // java::lang::Object::jload('org::allbinary::logic::math::PrimitiveIntUtil'))->getArrayInstance(), (do { use integer; $image->getHeight() >> 2 }), (do { use integer; $image->getHeight() >> 2 }), 0, 0, $animationBehaviorFactory);
        $spriteRotationAnimationFactory->init($dx, $dy);
        return $spriteRotationAnimationFactory;
}


# throws Exception
sub createQ {
    my ($class, $image, $animationBehaviorFactory) = @_;
        return 'org::allbinary::animation::image::sprite::AllBinarySpriteRotationAnimationFactory'->new($image, ($java::lang::Object::jloaded{'org::allbinary::logic::math::PrimitiveIntUtil'} // java::lang::Object::jload('org::allbinary::logic::math::PrimitiveIntUtil'))->getArrayInstance(), (do { use integer; $image->getHeight() >> 2 }), (do { use integer; $image->getHeight() >> 2 }), 0, 0, $animationBehaviorFactory);
}


# throws Exception
sub createWHF {
    my ($class, $image, $animationBehaviorFactory) = @_;
        return 'org::allbinary::animation::image::sprite::AllBinarySpriteRotationAnimationFactory'->new($image, ($java::lang::Object::jloaded{'org::allbinary::logic::math::PrimitiveIntUtil'} // java::lang::Object::jload('org::allbinary::logic::math::PrimitiveIntUtil'))->getArrayInstance(), $image->getHeight(), $image->getHeight(), 0, 0, $animationBehaviorFactory);
}


sub new {
    my ($class, $image, $sequenceArray, $width, $height, $dx, $dy, $animationBehaviorFactory) = @_;
    my $self = $class->SUPER::new($image, $sequenceArray, $width, $height, $dx, $dy, $animationBehaviorFactory);
    _init_fields($self);
        # super(...) made $self above
        if (java::lang::Object::jsame($animationBehaviorFactory, ($java::lang::Object::jloaded{'org::allbinary::animation::AnimationBehaviorFactory'} // java::lang::Object::jload('org::allbinary::animation::AnimationBehaviorFactory'))->getInstance())
            ) {
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::ForcedLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::ForcedLogUtil'))->log("Using default AnimationBehaviorFactory with IndexedAnimationFactory", $self);
        }
    return $self;
}


sub init {
    my ($self, $dx, $dy) = @_;
    return $self->SUPER::init(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::init');
        $self->{animationFactoryInitializationVisitor}->{dx} = $dx;
        $self->{animationFactoryInitializationVisitor}->{dy} = $dy;
}


sub initWH {
    my ($self, $dx, $dy) = @_;
    return $self->SUPER::initWH(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::initWH');
        $self->init($dx, $dy);
        do { my $jo = $self->{animationFactoryInitializationVisitor}; $jo->{dx} = (((($jo->{dx} + (int(((((-($self->{animationFactoryInitializationVisitor}->{width})) & 4294967295) ^ 2147483648) - 2147483648) / 5))) & 4294967295) ^ 2147483648) - 2147483648) };
        do { my $jo = $self->{animationFactoryInitializationVisitor}; $jo->{dy} = (((($jo->{dy} + (int(((((-($self->{animationFactoryInitializationVisitor}->{height})) & 4294967295) ^ 2147483648) - 2147483648) / 5))) & 4294967295) ^ 2147483648) - 2147483648) };
}


# throws Exception
sub getInstance {
    my ($self, $instanceId) = @_;
    return $self->SUPER::getInstance(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getInstance');
        my $sprite = $self->{animationFactorySpriteScaleUtil}->createImage($self->getImage(), $self->{animationFactoryInitializationVisitor}->{width}, $self->{animationFactoryInitializationVisitor}->{height}, $self->{scaleProperties}->{scaleWidth}, $self->{scaleProperties}->{scaleHeight});
        if ($self->{animationFactoryInitializationVisitor}->{dx} != 0 || $self->{animationFactoryInitializationVisitor}->{dy} != 0) {
            return ($java::lang::Object::jloaded{'org::allbinary::animation::image::sprite::AllBinaryAdjustedSpriteRotationAnimation'} // java::lang::Object::jload('org::allbinary::animation::image::sprite::AllBinaryAdjustedSpriteRotationAnimation'))->new($sprite, $self->getImage(), $self->{animationFactoryInitializationVisitor}->{dx}, $self->{animationFactoryInitializationVisitor}->{dy}, $self->{animationBehaviorFactory}->getOrCreateInstance());
        } else {
            return ($java::lang::Object::jloaded{'org::allbinary::animation::image::sprite::AllBinarySpriteRotationAnimation'} // java::lang::Object::jload('org::allbinary::animation::image::sprite::AllBinarySpriteRotationAnimation'))->new($sprite, $self->getImage(), $self->{animationBehaviorFactory}->getOrCreateInstance());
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
# lazy: use org::allbinary::animation::Animation ();
# lazy: use org::allbinary::animation::AnimationBehaviorFactory ();
use org::allbinary::animation::ProceduralAnimationInterfaceFactoryInterface ();
use org::allbinary::animation::image::BaseImageAnimationFactory ();
# lazy: use org::allbinary::image::sprite::AnimationFactorySpriteScaleUtil ();
# lazy: use org::allbinary::logic::communication::log::ForcedLogUtil ();
# lazy: use org::allbinary::logic::math::PrimitiveIntUtil ();
# lazy: use org::allbinary::animation::image::sprite::AllBinarySpriteRotationAnimation ();
# lazy: use org::allbinary::animation::image::sprite::AllBinaryAdjustedSpriteRotationAnimation ();

1;

