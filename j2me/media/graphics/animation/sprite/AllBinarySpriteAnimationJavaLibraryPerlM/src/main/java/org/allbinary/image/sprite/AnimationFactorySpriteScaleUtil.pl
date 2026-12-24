# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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

package org::allbinary::image::sprite::AnimationFactorySpriteScaleUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::image::sprite::AnimationFactorySpriteScaleUtil'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{imageCache} = ($java::lang::Object::jloaded{'org::allbinary::image::ImageCacheFactory'} // java::lang::Object::jload('org::allbinary::image::ImageCacheFactory'))->getInstance();
    $self->{imageScaleUtil} = ($java::lang::Object::jloaded{'org::allbinary::media::image::ImageScaleUtil'} // java::lang::Object::jload('org::allbinary::media::image::ImageScaleUtil'))->getInstance();
    $self->{openGLUtil} = ($java::lang::Object::jloaded{'org::allbinary::graphics::opengles::OpenGLUtil'} // java::lang::Object::jload('org::allbinary::graphics::opengles::OpenGLUtil'))->getInstance();
    $self->{j2seMath} = ($java::lang::Object::jloaded{'org::allbinary::logic::math::J2SEMath'} // java::lang::Object::jload('org::allbinary::logic::math::J2SEMath'))->getInstance();
    $self->{openGLESImageExclusionUtil} = ($java::lang::Object::jloaded{'org::allbinary::image::opengles::OpenGLESImageExclusionUtil'} // java::lang::Object::jload('org::allbinary::image::opengles::OpenGLESImageExclusionUtil'))->getInstance();
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::image::sprite::AnimationFactorySpriteScaleUtil::instance;
}


# throws Exception
sub createImage {
    my ($self, $image, $width, $height, $scaleWidth, $scaleHeight) = @_;
        my $spriteFactory = ($java::lang::Object::jloaded{'org::allbinary::game::layer::SpriteFactory'} // java::lang::Object::jload('org::allbinary::game::layer::SpriteFactory'))->getInstance();
        my $sprite = undef;
        my $scaledImage = undef;
        if ($scaleWidth != 0 && $scaleHeight != 0) {
            my $scaleX = do { my $jl = ($scaleWidth); my $jr = ($width); $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
            my $scaleY = do { my $jl = ($scaleHeight); my $jr = ($height); $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
            if (($scaleX == 1.0 && $scaleY == 1.0) || ($scaleX == 0.0 || $scaleY == 0.0)) {
                $scaledImage = $self->{openGLUtil}->addImage($image);
                $sprite = $spriteFactory->createSprite($scaledImage, $width, $height);
            } else {
                if ($self->{openGLESImageExclusionUtil}->isCustomScaling($image)) {
                    my $width2 = $self->{j2seMath}->round(($scaleWidth) - 0.5);
                    my $height2 = $self->{j2seMath}->round(($scaleHeight) - 0.5);
                    my $multiplesOf16Width = int($width2 / 16);
                    my $by16Width = (((($multiplesOf16Width * 16) & 4294967295) ^ 2147483648) - 2147483648);
                    $scaleX = do { my $jl = ($by16Width); my $jr = $width; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
                    my $multiplesOf16Height = int($height2 / 16);
                    my $by16Height = (((($multiplesOf16Height * 16) & 4294967295) ^ 2147483648) - 2147483648);
                    $scaleY = do { my $jl = ($by16Height); my $jr = $height; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
                    if ($scaleWidth < $width) {
                        $scaleX = $scaleX * 2.35;
                    }
                    if ($scaleHeight < $height) {
                        $scaleY = $scaleY * 2.35;
                    }
                }
                $scaledImage = $self->{imageScaleUtil}->createImage2($self->{imageCache}, $image, $scaleX, 1.0, $scaleY, 1.0, 1);
                $sprite = $spriteFactory->createSprite($scaledImage, java::lang::Object::jd2i(($width * $scaleX)), java::lang::Object::jd2i(($height * $scaleY)));
            }
        } else {
            $scaledImage = $self->{openGLUtil}->addImage($image);
            $sprite = $spriteFactory->createSprite($scaledImage, $width, $height);
        }
        return $sprite;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use javax::microedition::lcdui::game::Sprite ();
# lazy: use org::allbinary::game::layer::SpriteFactory ();
# lazy: use org::allbinary::graphics::opengles::OpenGLUtil ();
# lazy: use org::allbinary::image::ImageCache ();
# lazy: use org::allbinary::image::ImageCacheFactory ();
# lazy: use org::allbinary::image::opengles::OpenGLESImageExclusionUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::math::J2SEMath ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::media::image::ImageScaleUtil ();
# lazy: use org::allbinary::string::CommonLabels ();
# lazy: use org::allbinary::string::CommonStrings ();

1;

