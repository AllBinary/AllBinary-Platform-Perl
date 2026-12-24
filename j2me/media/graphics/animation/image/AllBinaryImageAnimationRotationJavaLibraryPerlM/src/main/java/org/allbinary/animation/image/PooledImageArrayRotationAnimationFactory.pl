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

#TWB - Adjustments should be done in the resource creation and not at the animation level
package org::allbinary::animation::image::PooledImageArrayRotationAnimationFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use parent -norequire,'java::lang::Object','org::allbinary::animation::AnimationInterfaceFactoryInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{allBinaryImageRotationAnimationInfo} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT};
    $self->{animationBehaviorFactory} = undef unless exists $self->{animationBehaviorFactory};
}


# throws Exception
sub createFactory {
    my ($class, $image, $animationBehaviorFactory) = @_;
        my $totalAngle = ($java::lang::Object::jloaded{'org::allbinary::math::AngleFactory'} // java::lang::Object::jload('org::allbinary::math::AngleFactory'))->getInstance()->{TOTAL_ANGLE};
        my $angleIncrement = (((((int($totalAngle / ($java::lang::Object::jloaded{'org::allbinary::game::configuration::GameConfigurationCentral'} // java::lang::Object::jload('org::allbinary::game::configuration::GameConfigurationCentral'))->getInstance()->getGameControlFidelity())) & 4294967295) ^ 2147483648) - 2147483648));
        return 'org::allbinary::animation::image::PooledImageArrayRotationAnimationFactory'->new($image, $image->getWidth(), $image->getHeight(), ((((-((do { use integer; $image->getWidth() >> 2 }))) & 4294967295) ^ 2147483648) - 2147483648), ((((-((do { use integer; $image->getHeight() >> 2 }))) & 4294967295) ^ 2147483648) - 2147483648), $angleIncrement, $animationBehaviorFactory);
}


# throws Exception
sub createDXY {
    my ($class, $image, $dx, $dy, $animationBehaviorFactory) = @_;
        my $totalAngle = ($java::lang::Object::jloaded{'org::allbinary::math::AngleFactory'} // java::lang::Object::jload('org::allbinary::math::AngleFactory'))->getInstance()->{TOTAL_ANGLE};
        my $angleIncrement = (((((int($totalAngle / ($java::lang::Object::jloaded{'org::allbinary::game::configuration::GameConfigurationCentral'} // java::lang::Object::jload('org::allbinary::game::configuration::GameConfigurationCentral'))->getInstance()->getGameControlFidelity())) & 4294967295) ^ 2147483648) - 2147483648));
        return 'org::allbinary::animation::image::PooledImageArrayRotationAnimationFactory'->new($image, $image->getWidth(), $image->getHeight(), $dx, $dy, $angleIncrement, $animationBehaviorFactory);
}


sub new {
    my ($class, $image, $width, $height, $dx, $dy, $angleIncrement, $animationBehaviorFactory) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{animationBehaviorFactory} = $animationBehaviorFactory;
        my $totalAngle = ($java::lang::Object::jloaded{'org::allbinary::math::AngleFactory'} // java::lang::Object::jload('org::allbinary::math::AngleFactory'))->getInstance()->{TOTAL_ANGLE};
        my $imageArray = ($java::lang::Object::jloaded{'org::allbinary::media::image::ImageToRotationImageArrayUtil'} // java::lang::Object::jload('org::allbinary::media::image::ImageToRotationImageArrayUtil'))->getInstance()->generate($image, $angleIncrement, $totalAngle);
        $self->{allBinaryImageRotationAnimationInfo} = ($java::lang::Object::jloaded{'org::allbinary::animation::image::ImageArrayRotationAnimationInfo'} // java::lang::Object::jload('org::allbinary::animation::image::ImageArrayRotationAnimationInfo'))->new($imageArray, $angleIncrement, $totalAngle, $dx, $dy);
    return $self;
}


# throws Exception
sub getInstance {
    my ($self, $instanceId) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::animation::image::AdjustedImageArrayRotationAnimation'} // java::lang::Object::jload('org::allbinary::animation::image::AdjustedImageArrayRotationAnimation'))->createAdjustedImageArrayRotationAnimationInfo($self->{allBinaryImageRotationAnimationInfo}, $self->{animationBehaviorFactory}->getOrCreateInstance());
}


sub setInitialScale {
    my ($self, $scaleProperties) = @_;
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use org::allbinary::animation::Animation ();
# lazy: use org::allbinary::animation::AnimationBehaviorFactory ();
use org::allbinary::animation::AnimationInterfaceFactoryInterface ();
# lazy: use org::allbinary::game::configuration::GameConfigurationCentral ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::math::AngleFactory ();
# lazy: use org::allbinary::media::ScaleProperties ();
# lazy: use org::allbinary::media::image::ImageToRotationImageArrayUtil ();
# lazy: use org::allbinary::animation::image::ImageArrayRotationAnimationInfo ();
# lazy: use org::allbinary::animation::image::AdjustedImageArrayRotationAnimation ();

1;

