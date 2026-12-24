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

package org::allbinary::animation::image::sprite::ImageCaptionIndexedAnimationFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::animation::AnimationInterfaceFactoryInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{animationFactoryImageScaleUtil} = ($java::lang::Object::jloaded{'org::allbinary::image::AnimationFactoryImageScaleUtil'} // java::lang::Object::jload('org::allbinary::image::AnimationFactoryImageScaleUtil'))->getInstance();
    $self->{animationFactorySpriteScaleUtil} = ($java::lang::Object::jloaded{'org::allbinary::image::sprite::AnimationFactorySpriteScaleUtil'} // java::lang::Object::jload('org::allbinary::image::sprite::AnimationFactorySpriteScaleUtil'))->getInstance();
    $self->{captionImage} = undef unless exists $self->{captionImage};
    $self->{spriteMovieImage} = undef unless exists $self->{spriteMovieImage};
    $self->{frameWidth} = 0 unless exists $self->{frameWidth};
    $self->{frameHeight} = 0 unless exists $self->{frameHeight};
    $self->{captionDx} = 0 unless exists $self->{captionDx};
    $self->{captionDy} = 0 unless exists $self->{captionDy};
    $self->{dx} = 0 unless exists $self->{dx};
    $self->{dy} = 0 unless exists $self->{dy};
    $self->{time} = 0 unless exists $self->{time};
    $self->{soundInterface} = undef unless exists $self->{soundInterface};
    $self->{scaleProperties} = ($org::allbinary::media::ScaleProperties::instance // java::lang::Object::jstatic('org::allbinary::media::ScaleProperties', 'instance'));
    $self->{animationBehaviorFactory} = undef unless exists $self->{animationBehaviorFactory};
}


sub new {
    my ($class, $captionImage, $spriteMovieImage, $soundInterface, $frameWidth, $frameHeight, $captionDx, $captionDy, $dx, $dy, $time, $animationBehaviorFactory) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        if (java::lang::Object::jsame($animationBehaviorFactory, ($java::lang::Object::jloaded{'org::allbinary::animation::AnimationBehaviorFactory'} // java::lang::Object::jload('org::allbinary::animation::AnimationBehaviorFactory'))->getInstance())
            ) {
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::ForcedLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::ForcedLogUtil'))->log("Using default AnimationBehaviorFactory with IndexedAnimationFactory", $self);
        }
        $self->{captionImage} = $captionImage;
        $self->{spriteMovieImage} = $spriteMovieImage;
        $self->{frameWidth} = $frameWidth;
        $self->{frameHeight} = $frameHeight;
        $self->{captionDx} = $captionDx;
        $self->{captionDy} = $captionDy;
        $self->{dx} = $dx;
        $self->{dy} = $dy;
        $self->{time} = $time;
        $self->{soundInterface} = $soundInterface;
        $self->{animationBehaviorFactory} = $animationBehaviorFactory;
    return $self;
}


# throws Exception
sub getInstance {
    my ($self, $instanceId) = @_;
        my $scaledImage = $self->{animationFactoryImageScaleUtil}->createImage($self->{captionImage}, $self->{captionImage}->getWidth(), $self->{captionImage}->getHeight(), $self->{scaleProperties}->{scaleWidth}, $self->{scaleProperties}->{scaleHeight});
        my $animationInterface = ($java::lang::Object::jloaded{'org::allbinary::animation::image::ImageAnimation'} // java::lang::Object::jload('org::allbinary::animation::image::ImageAnimation'))->new($scaledImage, $self->{animationBehaviorFactory}->getOrCreateInstance());
        my $sprite = $self->{animationFactorySpriteScaleUtil}->createImage($self->{spriteMovieImage}, $self->{frameWidth}, $self->{frameHeight}, $self->{scaleProperties}->{scaleWidth}, $self->{scaleProperties}->{scaleHeight});
        my $movieIndexedAnimationInterface = ($java::lang::Object::jloaded{'org::allbinary::animation::image::sprite::SpriteIndexedAnimation'} // java::lang::Object::jload('org::allbinary::animation::image::sprite::SpriteIndexedAnimation'))->new($sprite, $self->{spriteMovieImage}, ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorUtil'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorUtil'))->getInstance()->{ZERO_ARRAY}, $self->{animationBehaviorFactory}->getOrCreateInstance());
        my $player = $self->{soundInterface}->getPlayerP();
        if (!defined($player)) {
            die java::lang::Throwable::jnew('java::lang::Exception', "Sound Was not Initialized");
        }
        return ($java::lang::Object::jloaded{'org::allbinary::animation::caption::CaptionIndexedAnimation'} // java::lang::Object::jload('org::allbinary::animation::caption::CaptionIndexedAnimation'))->new($animationInterface, $movieIndexedAnimationInterface, $player, $self->{captionDx}, $self->{captionDy}, $self->{dx}, $self->{dy}, $self->{time}, $self->{animationBehaviorFactory}->getOrCreateInstance());
}


sub setInitialScale {
    my ($self, $scaleProperties) = @_;
        $self->{scaleProperties} = $scaleProperties;
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use javax::microedition::lcdui::game::Sprite ();
# lazy: use javax::microedition::media::Player ();
# lazy: use org::allbinary::animation::Animation ();
# lazy: use org::allbinary::animation::AnimationBehaviorFactory ();
use org::allbinary::animation::AnimationInterfaceFactoryInterface ();
# lazy: use org::allbinary::animation::IndexedAnimation ();
# lazy: use org::allbinary::animation::caption::CaptionIndexedAnimation ();
# lazy: use org::allbinary::animation::image::ImageAnimation ();
# lazy: use org::allbinary::graphics::color::BasicColorUtil ();
# lazy: use org::allbinary::image::AnimationFactoryImageScaleUtil ();
# lazy: use org::allbinary::image::sprite::AnimationFactorySpriteScaleUtil ();
# lazy: use org::allbinary::logic::communication::log::ForcedLogUtil ();
use org::allbinary::media::ScaleProperties ();
# lazy: use org::allbinary::media::audio::Sound ();
# lazy: use org::allbinary::animation::image::sprite::SpriteIndexedAnimation ();

1;

