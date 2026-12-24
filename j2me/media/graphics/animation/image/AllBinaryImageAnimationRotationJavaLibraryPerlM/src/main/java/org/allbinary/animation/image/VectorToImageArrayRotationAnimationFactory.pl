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

package org::allbinary::animation::image::VectorToImageArrayRotationAnimationFactory;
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


sub new {
    my ($class, $vectorInfo, $basicColor, $animationBehaviorFactory) = @_;
    @{$java::lang::Object::jpre{$class}}{'angleIncrement'} = (0); my $self = $class->SUPER::new(($java::lang::Object::jloaded{'org::allbinary::image::AnimationFrameToImageUtil'} // java::lang::Object::jload('org::allbinary::image::AnimationFrameToImageUtil'))->getInstance()->getInstanceTranslate($vectorInfo->getWidth(), $vectorInfo->getHeight(), ($java::lang::Object::jloaded{'org::allbinary::animation::VectorAnimation'} // java::lang::Object::jload('org::allbinary::animation::VectorAnimation'))->createVectorAnimation($vectorInfo->getPoints(), $basicColor, $animationBehaviorFactory->getOrCreateInstance())), ($java::lang::Object::jloaded{'org::allbinary::logic::math::PrimitiveIntUtil'} // java::lang::Object::jload('org::allbinary::logic::math::PrimitiveIntUtil'))->getArrayInstance(), 0, 0, 0, 0, $animationBehaviorFactory);
    _init_fields($self);
        # super(...) made $self above
        $self->init();
    return $self;
}


# throws Exception
sub init {
    my ($self) = @_;
    return $self->SUPER::init(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::init');
        my $angleFactory = ($java::lang::Object::jloaded{'org::allbinary::math::AngleFactory'} // java::lang::Object::jload('org::allbinary::math::AngleFactory'))->getInstance();
        $self->{angleIncrement} = ((((int($angleFactory->{TOTAL_ANGLE} / ($java::lang::Object::jloaded{'org::allbinary::game::configuration::GameConfigurationCentral'} // java::lang::Object::jload('org::allbinary::game::configuration::GameConfigurationCentral'))->getInstance()->getGameControlFidelity())) & 4294967295) ^ 2147483648) - 2147483648);
        $self->{imageArray} = ($java::lang::Object::jloaded{'org::allbinary::media::image::ImageToRotationImageArrayUtil'} // java::lang::Object::jload('org::allbinary::media::image::ImageToRotationImageArrayUtil'))->getInstance()->generate($self->getImage(), $self->getAngleIncrement(), $angleFactory->{TOTAL_ANGLE});
}


# throws Exception
sub getInstance {
    my ($self, $instanceId) = @_;
    return $self->SUPER::getInstance(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getInstance');
        if ($self->{animationFactoryInitializationVisitor}->{dx} != 0 || $self->{animationFactoryInitializationVisitor}->{dy} != 0) {
            return ($java::lang::Object::jloaded{'org::allbinary::animation::image::AdjustedImageArrayRotationAnimation'} // java::lang::Object::jload('org::allbinary::animation::image::AdjustedImageArrayRotationAnimation'))->new(do { my $jc = $self->{imageArray}; $jc }, ($java::lang::Object::jloaded{'org::allbinary::math::AngleInfo'} // java::lang::Object::jload('org::allbinary::math::AngleInfo'))->getInstance(((int($self->getAngleIncrement()) + 32768) % 65536 - 32768)), ($java::lang::Object::jloaded{'org::allbinary::math::AngleFactory'} // java::lang::Object::jload('org::allbinary::math::AngleFactory'))->getInstance()->{TOTAL_ANGLE}, $self->{animationFactoryInitializationVisitor}->{dx}, $self->{animationFactoryInitializationVisitor}->{dy}, $self->{animationBehaviorFactory}->getOrCreateInstance());
        } else {
            return ($java::lang::Object::jloaded{'org::allbinary::animation::image::AdjustedImageArrayRotationAnimation'} // java::lang::Object::jload('org::allbinary::animation::image::AdjustedImageArrayRotationAnimation'))->createAnimation(do { my $jc = $self->{imageArray}; $jc }, ($java::lang::Object::jloaded{'org::allbinary::math::AngleInfo'} // java::lang::Object::jload('org::allbinary::math::AngleInfo'))->getInstance(((int($self->{angleIncrement}) + 32768) % 65536 - 32768)), ($java::lang::Object::jloaded{'org::allbinary::math::AngleFactory'} // java::lang::Object::jload('org::allbinary::math::AngleFactory'))->getInstance()->{TOTAL_ANGLE}, $self->{animationBehaviorFactory}->getOrCreateInstance());
        }
}


sub getAngleIncrement {
    my ($self) = @_;
    return $self->SUPER::getAngleIncrement(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getAngleIncrement');
        return $self->{angleIncrement};
}


sub setInitialScale {
    my ($self, $scaleProperties) = @_;
    return $self->SUPER::setInitialScale(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::media::ScaleProperties'))) && __PACKAGE__->can('SUPER::setInitialScale');
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Image ();
use javax::microedition::lcdui::NullImage ();
# lazy: use org::allbinary::animation::Animation ();
# lazy: use org::allbinary::animation::AnimationBehaviorFactory ();
# lazy: use org::allbinary::animation::VectorAnimation ();
# lazy: use org::allbinary::game::configuration::GameConfigurationCentral ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::image::AnimationFrameToImageUtil ();
# lazy: use org::allbinary::logic::math::PrimitiveIntUtil ();
# lazy: use org::allbinary::math::AngleFactory ();
# lazy: use org::allbinary::math::AngleInfo ();
# lazy: use org::allbinary::media::ScaleProperties ();
# lazy: use org::allbinary::media::image::ImageToRotationImageArrayUtil ();
# lazy: use org::allbinary::vector::VectorInfo ();
use org::allbinary::animation::image::BaseImageAnimationFactory ();
# lazy: use org::allbinary::animation::image::AdjustedImageArrayRotationAnimation ();

1;

