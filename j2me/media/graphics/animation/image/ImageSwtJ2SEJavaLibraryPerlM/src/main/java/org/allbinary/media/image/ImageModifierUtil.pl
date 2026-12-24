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

package org::allbinary::media::image::ImageModifierUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::media::image::ImageModifierUtil'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{imageCopyUtil} = ($java::lang::Object::jloaded{'org::allbinary::media::image::ImageCopyUtil'} // java::lang::Object::jload('org::allbinary::media::image::ImageCopyUtil'))->getInstance();
    $self->{features} = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::Features'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::Features'))->getInstance();
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstanceOrCreate {
    my ($class) = @_;
        return $org::allbinary::media::image::ImageModifierUtil::instance;
}


sub setBasicColorP {
    my ($self, $basicColor) = @_;
}


sub setColor {
    my ($self, $unusedOriginalImage, $image, $imageIndex, $basicColor) = @_;
        my $newBufferedImage = undef;
        if ($image->isMutable()) {
            my $swtImage = $image;
            $newBufferedImage = $swtImage->getImage();
        } else {
            my $swtImage = $image;
            $newBufferedImage = $swtImage->getImage();
        }
        my $r = $basicColor->{red};
        my $g = $basicColor->{green};
        my $b = $basicColor->{blue};
        my $width = $image->getWidth();
        my $height = $image->getHeight();
        my $imageData = $newBufferedImage->getImageData();
        if ($imageData->{depth} == 24) {
            my $rx = 0;
            my $gx = 0;
            my $bx = 0;
            my $index3 = 0;
            for (my $index = 0; $index < $width; $index++) {
                for (my $index2 = 0; $index2 < $height; $index2++) {
                    $index3 = ((((((((($index2 * $imageData->{bytesPerLine}) & 4294967295) ^ 2147483648) - 2147483648)) + ((((($index * 4) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648);
                    $rx = ((((((((($imageData->{data}->[$index3] & 0xFF) & 4294967295) ^ 2147483648) - 2147483648)) << 16) & 4294967295) ^ 2147483648) - 2147483648);
                    $gx = ((((((((($imageData->{data}->[$index3 + 1] & 0xFF) & 4294967295) ^ 2147483648) - 2147483648)) << 8) & 4294967295) ^ 2147483648) - 2147483648);
                    $bx = ((((($imageData->{data}->[$index3 + 2] & 0xFF) & 4294967295) ^ 2147483648) - 2147483648));
                    if ($rx != 0 || $gx != 0 || $bx != 0) {
                        $imageData->{data}->[$index3] = ((int($r) + 128) % 256 - 128);
                        $imageData->{data}->[$index3 + 1] = ((int($g) + 128) % 256 - 128);
                        $imageData->{data}->[$index3 + 2] = ((int($b) + 128) % 256 - 128);
                    }
                }
            }
        }
}


sub changeColor {
    my ($self, $unusedOriginalImage, $image, $imageIndex, $basicColor) = @_;
        if ($self->{features}->isFeature(($java::lang::Object::jloaded{'org::allbinary::graphics::opengles::OpenGLFeatureFactory'} // java::lang::Object::jload('org::allbinary::graphics::opengles::OpenGLFeatureFactory'))->getInstance()->{OPENGL})) {
            if ($image->getType() >= ($org::allbinary::image::opengles::OpenGLESImage::TYPE // java::lang::Object::jstatic('org::allbinary::image::opengles::OpenGLESImage', 'TYPE'))) {
                my $openGLESImage = ($java::lang::Object::jloaded{'org::allbinary::media::image::SwtOpenGLESImageBridge'} // java::lang::Object::jload('org::allbinary::media::image::SwtOpenGLESImageBridge'))->getOpenGLESImage($image);
                $openGLESImage->{imageProcessor} = ($java::lang::Object::jloaded{'org::allbinary::image::opengles::ModifierOpenGLESImageProcessor'} // java::lang::Object::jload('org::allbinary::image::opengles::ModifierOpenGLESImageProcessor'))->getInstance();
                do { my $jo = $openGLESImage->{openGLESImageProperties}; $jo->{redf} = $basicColor->getRedComponent() };
                do { my $jo = $openGLESImage->{openGLESImageProperties}; $jo->{greenf} = $basicColor->getGreenComponent() };
                do { my $jo = $openGLESImage->{openGLESImageProperties}; $jo->{bluef} = $basicColor->getBlueComponent() };
                return;
            }
        }
        my $newBufferedImage = undef;
        if ($image->isMutable()) {
            my $swtImage = $image;
            $newBufferedImage = $swtImage->getImage();
        } else {
            my $swtImage = $image;
            $newBufferedImage = $swtImage->getImage();
        }
        my $MAX = 255.0;
        my $r = do { my $jl = ($basicColor->{red}); my $jr = $MAX; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
        my $g = do { my $jl = ($basicColor->{green}); my $jr = $MAX; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
        my $b = do { my $jl = ($basicColor->{blue}); my $jr = $MAX; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
        my $rx = 0;
        my $gx = 0;
        my $bx = 0;
        my $imageData = $newBufferedImage->getImageData();
        if ($imageData->{depth} == 24) {
            my $size = scalar(@{$imageData->{data}});
            for (my $index = 0; $index < $size; $index = (((($index + (4)) & 4294967295) ^ 2147483648) - 2147483648)) {
                $rx = ((((((((($imageData->{data}->[$index] & 0xFF) & 4294967295) ^ 2147483648) - 2147483648)) << 16) & 4294967295) ^ 2147483648) - 2147483648);
                $gx = ((((((((($imageData->{data}->[$index + 1] & 0xFF) & 4294967295) ^ 2147483648) - 2147483648)) << 8) & 4294967295) ^ 2147483648) - 2147483648);
                $bx = ((((($imageData->{data}->[$index + 2] & 0xFF) & 4294967295) ^ 2147483648) - 2147483648));
                $rx = java::lang::Object::jd2i($rx * $r);
                $gx = java::lang::Object::jd2i($gx * $g);
                $bx = java::lang::Object::jd2i($bx * $b);
                $imageData->{data}->[$index] = ((int($rx) + 128) % 256 - 128);
                $imageData->{data}->[$index + 1] = ((int($gx) + 128) % 256 - 128);
                $imageData->{data}->[$index + 2] = ((int($bx) + 128) % 256 - 128);
            }
        }
}


sub setAlpha {
    my ($self, $unusedOriginalImage, $image, $imageIndex, $alphaInt) = @_;
        if ($self->{features}->isFeature(($java::lang::Object::jloaded{'org::allbinary::graphics::opengles::OpenGLFeatureFactory'} // java::lang::Object::jload('org::allbinary::graphics::opengles::OpenGLFeatureFactory'))->getInstance()->{OPENGL})) {
            if ($image->getType() >= ($org::allbinary::image::opengles::OpenGLESImage::TYPE // java::lang::Object::jstatic('org::allbinary::image::opengles::OpenGLESImage', 'TYPE'))) {
                my $openGLESImage = ($java::lang::Object::jloaded{'org::allbinary::media::image::SwtOpenGLESImageBridge'} // java::lang::Object::jload('org::allbinary::media::image::SwtOpenGLESImageBridge'))->getOpenGLESImage($image);
                $openGLESImage->{imageProcessor} = ($java::lang::Object::jloaded{'org::allbinary::image::opengles::ModifierOpenGLESImageProcessor'} // java::lang::Object::jload('org::allbinary::image::opengles::ModifierOpenGLESImageProcessor'))->getInstance();
                $openGLESImage->{openGLESImageProperties}->{alphaf} = do { my $jl = ($alphaInt); my $jr = 255; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
                return;
            }
        }
        $self->setAlphaSWT($image, $alphaInt);
}


sub setAlphaSWT {
    my ($self, $image, $alphaInt) = @_;
        my $alpha = ((int($alphaInt) + 128) % 256 - 128);
        my $newBufferedImage = undef;
        if ($image->isMutable()) {
            my $swtImage = $image;
            $newBufferedImage = $swtImage->getImage();
        } else {
            my $swtImage = $image;
            $newBufferedImage = $swtImage->getImage();
        }
        $newBufferedImage->getImageData()->{alpha} = $alpha;
}


sub getImageArray {
    my ($self, $originalImageArray) = @_;
        try {
            my $newImageArray = [(undef) x (scalar(@{$originalImageArray}))];
            my $size = scalar(@{$newImageArray});
            my $originalImage = undef;
            for (my $index = 0; $index < $size; $index++) {
                $originalImage = $originalImageArray->[$index];
                my $image = $self->{imageCopyUtil}->createImage($originalImage);
                $newImageArray->[$index] = $image;
            }
            return $newImageArray;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->putOE($commonStrings->{EXCEPTION}, $self, "getImageArray", $e);
            return $originalImageArray;
            } else { die $jexception; }}
}


sub handleImage {
    my ($self, $imageArray, $index, $image) = @_;
}


sub reset {
    my ($self) = @_;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use org::allbinary::game::configuration::feature::Features ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::graphics::opengles::OpenGLFeatureFactory ();
# lazy: use org::allbinary::image::opengles::ModifierOpenGLESImageProcessor ();
use org::allbinary::image::opengles::OpenGLESImage ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::communication::log::PreLogUtil ();
# lazy: use org::eclipse::swt::graphics::ImageData ();
# lazy: use org::microemu::device::swt::SwtImmutableImage ();
# lazy: use org::microemu::device::swt::SwtMutableImage ();
# lazy: use org::allbinary::media::image::ImageCopyUtil ();
# lazy: use org::allbinary::media::image::SwtOpenGLESImageBridge ();

1;

