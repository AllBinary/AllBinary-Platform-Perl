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

package org::allbinary::image::AnimationFactoryImageScaleUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::image::AnimationFactoryImageScaleUtil'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{imageScaleUtil} = ($java::lang::Object::jloaded{'org::allbinary::media::image::ImageJ2MEScaleUtil'} // java::lang::Object::jload('org::allbinary::media::image::ImageJ2MEScaleUtil'))->getInstance();
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::image::AnimationFactoryImageScaleUtil::instance;
}


# throws Exception
sub createImage {
    my ($self, $image, $width, $height, $scaleWidth, $scaleHeight) = @_;
        my $scaledImage = undef;
        if ($scaleWidth != 0 && $scaleHeight != 0) {
            my $scaleX = do { my $jl = ($scaleWidth); my $jr = ($width); $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
            my $scaleY = do { my $jl = ($scaleHeight); my $jr = ($height); $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
            if (($scaleX == 1.0 && $scaleY == 1.0) || ($scaleX == 0.0 || $scaleY == 0.0)) {
                $scaledImage = $image;
            } else {
                my $scaledWidth = java::lang::Object::jd2i(($scaleX * $width));
                my $scaledHeight = java::lang::Object::jd2i(($scaleY * $height));
                $scaledImage = $self->{imageScaleUtil}->scale($image, $scaledWidth, $scaledHeight);
            }
        } else {
            $scaledImage = $image;
        }
        return $scaledImage;
}


# throws Exception
sub processAdjust {
    my ($self, $baseImageAnimationFactory) = @_;
        my $scaleProperties = $baseImageAnimationFactory->getScalePropertiesP();
        if ($scaleProperties->{scaleWidth} != 0 && $scaleProperties->{scaleHeight} != 0) {
            my $animationFactoryInitializationVisitor = $baseImageAnimationFactory->getAnimationFactoryInitializationVisitorP();
            my $scaleX = do { my $jl = ($scaleProperties->{scaleWidth}); my $jr = ($animationFactoryInitializationVisitor->{width}); $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
            my $scaleY = do { my $jl = ($scaleProperties->{scaleHeight}); my $jr = ($animationFactoryInitializationVisitor->{height}); $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
            if (($scaleX == 1.0 && $scaleY == 1.0) || ($scaleX == 0.0 || $scaleY == 0.0)) {
            } else {
                $animationFactoryInitializationVisitor->{dx} = java::lang::Object::jd2i(($animationFactoryInitializationVisitor->{originalDx} * $scaleX));
                $animationFactoryInitializationVisitor->{dy} = java::lang::Object::jd2i(($animationFactoryInitializationVisitor->{originalDy} * $scaleY));
            }
        } else {
        }
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use org::allbinary::animation::image::AnimationFactoryInitializationVisitor ();
# lazy: use org::allbinary::animation::image::BaseImageAnimationFactory ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::media::ScaleProperties ();
# lazy: use org::allbinary::media::image::ImageJ2MEScaleUtil ();
# lazy: use org::allbinary::string::CommonLabels ();
# lazy: use org::allbinary::string::CommonStrings ();

1;

