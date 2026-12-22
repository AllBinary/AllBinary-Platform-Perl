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

package org::allbinary::animation::image::sprite::OneRowSpriteIndexedAnimationFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use parent -norequire,'org::allbinary::animation::image::BaseImageAnimationFactory';


sub _init_fields {
    my ($self) = @_;
    $self->{animationFactorySpriteScaleUtil} = ($java::lang::Object::jloaded{'org::allbinary::image::sprite::AnimationFactorySpriteScaleUtil'} // java::lang::Object::jload('org::allbinary::image::sprite::AnimationFactorySpriteScaleUtil'))->getInstance();
}


# throws Exception
sub createFactoryDX {
    my ($class, $image, $dx, $animationBehaviorFactory) = @_;
        my $oneRowSpriteIndexedAnimationFactory = 'org::allbinary::animation::image::sprite::OneRowSpriteIndexedAnimationFactory'->new($image, ($java::lang::Object::jloaded{'org::allbinary::logic::math::PrimitiveIntUtil'} // java::lang::Object::jload('org::allbinary::logic::math::PrimitiveIntUtil'))->getArrayInstance(), $image->getHeight(), $image->getHeight(), 0, 0, $animationBehaviorFactory);
        $oneRowSpriteIndexedAnimationFactory->initW($dx);
        return $oneRowSpriteIndexedAnimationFactory;
}


# throws Exception
sub createFactoryDXY {
    my ($class, $image, $dx, $dy, $animationBehaviorFactory) = @_;
        my $oneRowSpriteIndexedAnimationFactory = 'org::allbinary::animation::image::sprite::OneRowSpriteIndexedAnimationFactory'->new($image, ($java::lang::Object::jloaded{'org::allbinary::logic::math::PrimitiveIntUtil'} // java::lang::Object::jload('org::allbinary::logic::math::PrimitiveIntUtil'))->getArrayInstance(), $image->getHeight(), $image->getHeight(), 0, 0, $animationBehaviorFactory);
        $oneRowSpriteIndexedAnimationFactory->init($dx, $dy);
        return $oneRowSpriteIndexedAnimationFactory;
}


# throws Exception
sub createFactoryWH {
    my ($class, $image, $width, $height, $animationBehaviorFactory) = @_;
        return 'org::allbinary::animation::image::sprite::OneRowSpriteIndexedAnimationFactory'->new($image, ($java::lang::Object::jloaded{'org::allbinary::logic::math::PrimitiveIntUtil'} // java::lang::Object::jload('org::allbinary::logic::math::PrimitiveIntUtil'))->getArrayInstance(), $width, $height, 0, 0, $animationBehaviorFactory);
}


# throws Exception
sub createFactory {
    my ($class, $image, $animationBehaviorFactory) = @_;
        return 'org::allbinary::animation::image::sprite::OneRowSpriteIndexedAnimationFactory'->new($image, ($java::lang::Object::jloaded{'org::allbinary::logic::math::PrimitiveIntUtil'} // java::lang::Object::jload('org::allbinary::logic::math::PrimitiveIntUtil'))->getArrayInstance(), $image->getHeight(), $image->getHeight(), 0, 0, $animationBehaviorFactory);
}


sub new {
    my ($class, $image, $sequenceArray, $width, $height, $dx, $dy, $animationBehaviorFactory) = @_;
    my $self = $class->SUPER::new($image, $sequenceArray, $width, $height, $dx, $dy, $animationBehaviorFactory);
    _init_fields($self);
        # super(...) made $self above
    return $self;
}


sub init {
    my ($self, $dx, $dy) = @_;
    return $self->SUPER::init(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::init');
        $self->{animationFactoryInitializationVisitor}->{dx} = $dx;
        $self->{animationFactoryInitializationVisitor}->{dy} = $dy;
}


sub initW {
    my ($self, $dx) = @_;
    return $self->SUPER::initW(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::initW');
        $self->init($dx, 0);
        do { my $jo = $self->{animationFactoryInitializationVisitor}; $jo->{dx} = (((($jo->{dx} + (((((-((do { use integer; $self->{animationFactoryInitializationVisitor}->{width} >> 2 }))) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648) };
}


# throws Exception
sub getInstance {
    my ($self, $instanceId) = @_;
    return $self->SUPER::getInstance(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getInstance');
        my $sprite = $self->{animationFactorySpriteScaleUtil}->createImage($self->getImage(), $self->{animationFactoryInitializationVisitor}->{width}, $self->{animationFactoryInitializationVisitor}->{height}, $self->{scaleProperties}->{scaleWidth}, $self->{scaleProperties}->{scaleHeight});
        if ($self->{animationFactoryInitializationVisitor}->{dx} != 0 || $self->{animationFactoryInitializationVisitor}->{dy} != 0) {
            return ($java::lang::Object::jloaded{'org::allbinary::animation::image::sprite::AdjustedSpriteIndexedAnimation'} // java::lang::Object::jload('org::allbinary::animation::image::sprite::AdjustedSpriteIndexedAnimation'))->new($sprite, $self->getImage(), ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorUtil'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorUtil'))->getInstance()->{ZERO_ARRAY}, $self->{animationFactoryInitializationVisitor}->{dx}, $self->{animationFactoryInitializationVisitor}->{dy}, $self->{animationBehaviorFactory}->getOrCreateInstance());
        } else {
            return ($java::lang::Object::jloaded{'org::allbinary::animation::image::sprite::SpriteIndexedAnimation'} // java::lang::Object::jload('org::allbinary::animation::image::sprite::SpriteIndexedAnimation'))->new($sprite, $self->getImage(), ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorUtil'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorUtil'))->getInstance()->{ZERO_ARRAY}, $self->{animationBehaviorFactory}->getOrCreateInstance());
        }
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use javax::microedition::lcdui::game::Sprite ();
# lazy: use org::allbinary::animation::Animation ();
# lazy: use org::allbinary::animation::AnimationBehaviorFactory ();
use org::allbinary::animation::image::BaseImageAnimationFactory ();
# lazy: use org::allbinary::graphics::color::BasicColorUtil ();
# lazy: use org::allbinary::image::sprite::AnimationFactorySpriteScaleUtil ();
# lazy: use org::allbinary::logic::math::PrimitiveIntUtil ();
# lazy: use org::allbinary::animation::image::sprite::SpriteIndexedAnimation ();
# lazy: use org::allbinary::animation::image::sprite::AdjustedSpriteIndexedAnimation ();

1;

