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

package org::allbinary::media::image::ImageCopyUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::media::image::ImageCopyUtil'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{gameFeatureFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::GameFeatureFactory'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::GameFeatureFactory'))->getInstance();
    $self->{features} = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::Features'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::Features'))->getInstance();
    $self->{openGLFeatureFactory} = ($java::lang::Object::jloaded{'org::allbinary::graphics::opengles::OpenGLFeatureFactory'} // java::lang::Object::jload('org::allbinary::graphics::opengles::OpenGLFeatureFactory'))->getInstance();
    $self->{openGLUtil} = ($java::lang::Object::jloaded{'org::allbinary::graphics::opengles::OpenGLUtil'} // java::lang::Object::jload('org::allbinary::graphics::opengles::OpenGLUtil'))->getInstance();
    $self->{openGLESImageExclusionUtil} = ($java::lang::Object::jloaded{'org::allbinary::image::opengles::OpenGLESImageExclusionUtil'} // java::lang::Object::jload('org::allbinary::image::opengles::OpenGLESImageExclusionUtil'))->getInstance();
    $self->{NO_COPY} = "SWT should not copy images after initial loading as the alpha is not honored";
    $self->{UNABLE} = "Unable to scale image without dimensions";
    $self->{INFORMATION} = "about_";
    $self->{LEADERBOARD} = "leaderboard";
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::media::image::ImageCopyUtil::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


# throws Exception
sub createImageForRotation {
    my ($self, $originalImage) = @_;
        if ($self->{features}->isFeature($self->{openGLFeatureFactory}->{OPENGL})) {
            my $image = $originalImage;
            $image = ($java::lang::Object::jloaded{'org::allbinary::media::image::SwtOpenGLESImageBridge'} // java::lang::Object::jload('org::allbinary::media::image::SwtOpenGLESImageBridge'))->addImage($self->{openGLUtil}, $image);
            return $image;
        } else {
            return $self->createImage($originalImage);
        }
}


# throws Exception
sub createImage {
    my ($self, $originalImage) = @_;
        if (!($self->{features}->isFeature($self->{gameFeatureFactory}->{POST_IMAGE_LOADING_MODIFICATION}))) {
            $self->{logUtil}->putF($self->{NO_COPY}, $self, $self->{commonStrings}->{CONSTRUCTOR});
            return $originalImage;
        }
        my $originalImage2 = $originalImage;
        if ($self->{features}->isFeature($self->{openGLFeatureFactory}->{OPENGL})) {
            if ($originalImage->getType() >= ($org::allbinary::image::opengles::OpenGLESImage::TYPE // java::lang::Object::jstatic('org::allbinary::image::opengles::OpenGLESImage', 'TYPE'))) {
                my $openGLESImage = ($java::lang::Object::jloaded{'org::allbinary::media::image::SwtOpenGLESImageBridge'} // java::lang::Object::jload('org::allbinary::media::image::SwtOpenGLESImageBridge'))->getOpenGLESImage($originalImage);
                $originalImage2 = ($java::lang::Object::jloaded{'org::allbinary::media::image::SwtOpenGLESImageBridge'} // java::lang::Object::jload('org::allbinary::media::image::SwtOpenGLESImageBridge'))->getBitmapImage($openGLESImage);
            }
        }
        my $image = undef;
        if ($originalImage2->isMutable()) {
            my $originalMutableImage = $originalImage2;
            $image = ($java::lang::Object::jloaded{'org::microemu::device::swt::SwtMutableImage'} // java::lang::Object::jload('org::microemu::device::swt::SwtMutableImage'))->new(($java::lang::Object::jloaded{'org::microemu::app::ui::swt::SwtDeviceComponent'} // java::lang::Object::jload('org::microemu::app::ui::swt::SwtDeviceComponent'))->createImage($originalMutableImage->{image}->getImageData()));
        } else {
            my $originalImmutableImage = $originalImage2;
            $image = ($java::lang::Object::jloaded{'org::microemu::device::swt::SwtMutableImage'} // java::lang::Object::jload('org::microemu::device::swt::SwtMutableImage'))->new(($java::lang::Object::jloaded{'org::microemu::app::ui::swt::SwtDeviceComponent'} // java::lang::Object::jload('org::microemu::app::ui::swt::SwtDeviceComponent'))->createImage($originalImmutableImage->{image}->getImageData()));
        }
        $image = ($java::lang::Object::jloaded{'org::allbinary::media::image::SwtOpenGLESImageBridge'} // java::lang::Object::jload('org::allbinary::media::image::SwtOpenGLESImageBridge'))->addImage($self->{openGLUtil}, $image);
        return $image;
}


# throws Exception
sub createImageWH {
    my ($self, $originalImage, $width, $height, $mutable) = @_;
        my $originalImage2 = $originalImage;
        if (!($self->{features}->isFeature($self->{gameFeatureFactory}->{POST_IMAGE_LOADING_MODIFICATION}))) {
            $self->{logUtil}->putF($self->{NO_COPY}, $self, $self->{commonStrings}->{CONSTRUCTOR});
            return $originalImage;
        }
        if ($self->{features}->isFeature($self->{openGLFeatureFactory}->{OPENGL})) {
            if (($java::lang::Object::jloaded{'org::allbinary::media::image::SwtOpenGLESImageBridge'} // java::lang::Object::jload('org::allbinary::media::image::SwtOpenGLESImageBridge'))->isCustomScaling($self->{openGLESImageExclusionUtil}, $originalImage)) {
                return $self->createImage2($originalImage, $width, $height, $mutable);
            }
            if ($originalImage->getType() >= ($org::allbinary::image::opengles::OpenGLESImage::TYPE // java::lang::Object::jstatic('org::allbinary::image::opengles::OpenGLESImage', 'TYPE'))) {
                my $openGLESImage = ($java::lang::Object::jloaded{'org::allbinary::media::image::SwtOpenGLESImageBridge'} // java::lang::Object::jload('org::allbinary::media::image::SwtOpenGLESImageBridge'))->getOpenGLESImage($originalImage);
                $originalImage2 = ($java::lang::Object::jloaded{'org::allbinary::media::image::SwtOpenGLESImageBridge'} // java::lang::Object::jload('org::allbinary::media::image::SwtOpenGLESImageBridge'))->getBitmapImage($openGLESImage);
            }
        }
        my $image = undef;
        if ($originalImage2->isMutable() && $mutable) {
            my $originalMutableImage = $originalImage2;
            if (defined($originalMutableImage->getImage())) {
                my $imageData2 = $originalMutableImage->{image}->getImageData();
                my $imageData = $imageData2->scaledTo($width, $height);
                $image = ($java::lang::Object::jloaded{'org::microemu::device::swt::SwtMutableImage'} // java::lang::Object::jload('org::microemu::device::swt::SwtMutableImage'))->new(($java::lang::Object::jloaded{'org::microemu::app::ui::swt::SwtDeviceComponent'} // java::lang::Object::jload('org::microemu::app::ui::swt::SwtDeviceComponent'))->createImage($imageData));
            } else {
                $image = ($java::lang::Object::jloaded{'org::microemu::device::swt::SwtMutableImage'} // java::lang::Object::jload('org::microemu::device::swt::SwtMutableImage'))->new($originalMutableImage->getName(), ($java::lang::Object::jloaded{'org::microemu::device::swt::PostLoadSwtMutableImageProcessor'} // java::lang::Object::jload('org::microemu::device::swt::PostLoadSwtMutableImageProcessor'))->new($originalMutableImage));
            }
        } else {
            my $originalImmutableImage = $originalImage2;
            if (defined($originalImmutableImage->getImage())) {
                my $imageData2 = $originalImmutableImage->{image}->getImageData();
                if ($width > 0 && $height > 0) {
                    my $imageData = $imageData2->scaledTo($width, $height);
                    $image = ($java::lang::Object::jloaded{'org::microemu::device::swt::SwtImmutableImage'} // java::lang::Object::jload('org::microemu::device::swt::SwtImmutableImage'))->new($originalImage->getName(), ($java::lang::Object::jloaded{'org::microemu::app::ui::swt::SwtDeviceComponent'} // java::lang::Object::jload('org::microemu::app::ui::swt::SwtDeviceComponent'))->createImage($imageData));
                } else {
                    $self->{logUtil}->putF($self->{UNABLE}, $self, $self->{commonStrings}->{CONSTRUCTOR});
                    $image = ($java::lang::Object::jloaded{'org::microemu::device::swt::SwtImmutableImage'} // java::lang::Object::jload('org::microemu::device::swt::SwtImmutableImage'))->new($originalImmutableImage->getName(), ($java::lang::Object::jloaded{'org::microemu::device::swt::PostLoadSwtImmutableImageProcessor'} // java::lang::Object::jload('org::microemu::device::swt::PostLoadSwtImmutableImageProcessor'))->new($originalImmutableImage));
                }
            } else {
                $image = ($java::lang::Object::jloaded{'org::microemu::device::swt::SwtImmutableImage'} // java::lang::Object::jload('org::microemu::device::swt::SwtImmutableImage'))->new($originalImmutableImage->getName(), ($java::lang::Object::jloaded{'org::microemu::device::swt::PostLoadSwtImmutableImageProcessor'} // java::lang::Object::jload('org::microemu::device::swt::PostLoadSwtImmutableImageProcessor'))->new($originalImmutableImage));
            }
        }
        $image = ($java::lang::Object::jloaded{'org::allbinary::media::image::SwtOpenGLESImageBridge'} // java::lang::Object::jload('org::allbinary::media::image::SwtOpenGLESImageBridge'))->addImage($self->{openGLUtil}, $image);
        return $image;
}


# throws Exception
sub createImage2 {
    my ($self, $originalImage, $width, $height, $mutable) = @_;
        my $originalImage2 = $originalImage;
        if (!($self->{features}->isFeature($self->{gameFeatureFactory}->{POST_IMAGE_LOADING_MODIFICATION}))) {
            $self->{logUtil}->putF($self->{NO_COPY}, $self, $self->{commonStrings}->{CONSTRUCTOR});
            return $originalImage;
        }
        my $image = undef;
        if ($self->{features}->isFeature($self->{openGLFeatureFactory}->{OPENGL})) {
            my $displayInfoSingleton = ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::DisplayInfoSingleton'} // java::lang::Object::jload('org::allbinary::graphics::displayable::DisplayInfoSingleton'))->getInstance();
            if ($originalImage->getType() >= ($org::allbinary::image::opengles::OpenGLESImage::TYPE // java::lang::Object::jstatic('org::allbinary::image::opengles::OpenGLESImage', 'TYPE'))) {
                my $openGLESImage = ($java::lang::Object::jloaded{'org::allbinary::media::image::SwtOpenGLESImageBridge'} // java::lang::Object::jload('org::allbinary::media::image::SwtOpenGLESImageBridge'))->getOpenGLESImage($originalImage);
                my $openGLESImageProperties = $openGLESImage->{openGLESImageProperties};
                my $openGLWidth = $openGLESImage->{openGLBitmap}->getWidth();
                my $openGLHeight = $openGLESImage->{openGLBitmap}->getHeight();
                $openGLESImageProperties->{scaleX2} = (do { my $jl = ($width); my $jr = $openGLWidth; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) });
                $openGLESImageProperties->{scaleX} = $openGLESImageProperties->{scaleX2};
                $openGLESImageProperties->{scaleY2} = (do { my $jl = ($height); my $jr = $openGLHeight; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) });
                $openGLESImageProperties->{scaleY} = $openGLESImageProperties->{scaleY2};
                $openGLESImageProperties->{scaleX} = $openGLESImageProperties->{scaleX} * 0.75;
                $openGLESImageProperties->{scaleY} = $openGLESImageProperties->{scaleY} * 0.75;
                if (do { use integer; $originalImage->getHeight() % 2 } != 0) {
                    $openGLESImageProperties->{scaleX2} += do { my $jl = 1.0; my $jr = $openGLWidth; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
                    $openGLESImageProperties->{scaleY2} += do { my $jl = 1.0; my $jr = $openGLHeight; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
                }
                $image = ($java::lang::Object::jloaded{'org::allbinary::media::image::SwtOpenGLESImageBridge'} // java::lang::Object::jload('org::allbinary::media::image::SwtOpenGLESImageBridge'))->asImage($openGLESImage);
            } else {
                $image = $originalImage;
                my $openGLESImage = ($java::lang::Object::jloaded{'org::allbinary::media::image::SwtOpenGLESImageBridge'} // java::lang::Object::jload('org::allbinary::media::image::SwtOpenGLESImageBridge'))->getOpenGLESImage(($java::lang::Object::jloaded{'org::allbinary::media::image::SwtOpenGLESImageBridge'} // java::lang::Object::jload('org::allbinary::media::image::SwtOpenGLESImageBridge'))->addImage($self->{openGLUtil}, $image));
                my $openGLESImageProperties = $openGLESImage->{openGLESImageProperties};
                $openGLESImageProperties->{scaleX2} = (do { my $jl = ($width); my $jr = $openGLESImage->getWidth(); $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) });
                $openGLESImageProperties->{scaleX} = $openGLESImageProperties->{scaleX2};
                $openGLESImageProperties->{scaleY2} = (do { my $jl = ($height); my $jr = $openGLESImage->getHeight(); $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) });
                $openGLESImageProperties->{scaleY} = $openGLESImageProperties->{scaleY2};
                if ((index($image->getName(), $self->{INFORMATION}) == 0)) {
                    $openGLESImage->{openGLESImageTranslate} = ($java::lang::Object::jloaded{'org::allbinary::image::opengles::OpenGLESDeviceImageTranslate'} // java::lang::Object::jload('org::allbinary::image::opengles::OpenGLESDeviceImageTranslate'))->new();
                    my $openGLESDeviceImageTranslate = $openGLESImage->{openGLESImageTranslate};
                    $openGLESDeviceImageTranslate->{translateX} = do { my $jl = $displayInfoSingleton->getLastWidth() / 1.4; my $jr = $openGLESImageProperties->{scaleX}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
                    $openGLESDeviceImageTranslate->{translateY} = do { my $jl = int($displayInfoSingleton->getLastHeight() / 4); my $jr = $openGLESImageProperties->{scaleY}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
                    $openGLESImageProperties->{scaleX} = $openGLESImageProperties->{scaleX} * 0.25;
                    $openGLESImageProperties->{scaleY} = $openGLESImageProperties->{scaleY} * 0.25;
                } else {
                    $openGLESImageProperties->{scaleX} = $openGLESImageProperties->{scaleX} * 0.75;
                    $openGLESImageProperties->{scaleY} = $openGLESImageProperties->{scaleY} * 0.75;
                    if ((index($image->getName(), $self->{LEADERBOARD}) == 0)) {
                        $openGLESImage->{openGLESImageTranslate} = ($java::lang::Object::jloaded{'org::allbinary::image::opengles::OpenGLESDeviceImageTranslate'} // java::lang::Object::jload('org::allbinary::image::opengles::OpenGLESDeviceImageTranslate'))->new();
                        my $openGLESDeviceImageTranslate = $openGLESImage->{openGLESImageTranslate};
                        $openGLESDeviceImageTranslate->{translateX} = do { my $jl = int(((((-($displayInfoSingleton->getLastWidth())) & 4294967295) ^ 2147483648) - 2147483648) / 40); my $jr = $openGLESImageProperties->{scaleX}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
                    }
                    if ((index($image->getName(), $self->{LEADERBOARD}) == 0)) {
                    } else {
                        $openGLESImageProperties->{scaleX} = 1.0;
                        $openGLESImageProperties->{scaleY} = 1.0;
                    }
                }
                $image = ($java::lang::Object::jloaded{'org::allbinary::media::image::SwtOpenGLESImageBridge'} // java::lang::Object::jload('org::allbinary::media::image::SwtOpenGLESImageBridge'))->asImage($openGLESImage);
            }
        } else {
            if ($originalImage2->isMutable() && $mutable) {
                my $originalMutableImage = $originalImage2;
                if (defined($originalMutableImage->getImage())) {
                    my $imageData2 = $originalMutableImage->{image}->getImageData();
                    my $imageData = $imageData2->scaledTo($width, $height);
                    $image = ($java::lang::Object::jloaded{'org::microemu::device::swt::SwtMutableImage'} // java::lang::Object::jload('org::microemu::device::swt::SwtMutableImage'))->new(($java::lang::Object::jloaded{'org::microemu::app::ui::swt::SwtDeviceComponent'} // java::lang::Object::jload('org::microemu::app::ui::swt::SwtDeviceComponent'))->createImage($imageData));
                } else {
                    $image = ($java::lang::Object::jloaded{'org::microemu::device::swt::SwtMutableImage'} // java::lang::Object::jload('org::microemu::device::swt::SwtMutableImage'))->new($originalMutableImage->getName(), ($java::lang::Object::jloaded{'org::microemu::device::swt::PostLoadSwtMutableImageProcessor'} // java::lang::Object::jload('org::microemu::device::swt::PostLoadSwtMutableImageProcessor'))->new($originalMutableImage));
                }
            } else {
                my $originalImmutableImage = $originalImage2;
                if (defined($originalImmutableImage->getImage())) {
                    my $imageData2 = $originalImmutableImage->{image}->getImageData();
                    my $imageData = $imageData2->scaledTo($width, $height);
                    $image = ($java::lang::Object::jloaded{'org::microemu::device::swt::SwtImmutableImage'} // java::lang::Object::jload('org::microemu::device::swt::SwtImmutableImage'))->new($originalImage->getName(), ($java::lang::Object::jloaded{'org::microemu::app::ui::swt::SwtDeviceComponent'} // java::lang::Object::jload('org::microemu::app::ui::swt::SwtDeviceComponent'))->createImage($imageData));
                } else {
                    $image = ($java::lang::Object::jloaded{'org::microemu::device::swt::SwtImmutableImage'} // java::lang::Object::jload('org::microemu::device::swt::SwtImmutableImage'))->new($originalImmutableImage->getName(), ($java::lang::Object::jloaded{'org::microemu::device::swt::PostLoadSwtImmutableImageProcessor'} // java::lang::Object::jload('org::microemu::device::swt::PostLoadSwtImmutableImageProcessor'))->new($originalImmutableImage));
                }
            }
            $image = ($java::lang::Object::jloaded{'org::allbinary::media::image::SwtOpenGLESImageBridge'} // java::lang::Object::jload('org::allbinary::media::image::SwtOpenGLESImageBridge'))->addImage($self->{openGLUtil}, $image);
        }
        return $image;
}


# throws Exception
sub createImageScale {
    my ($self, $originalImage, $canvasScale, $resize) = @_;
        if (!($self->{features}->isFeature($self->{gameFeatureFactory}->{POST_IMAGE_LOADING_MODIFICATION}))) {
            $self->{logUtil}->putF($self->{NO_COPY}, $self, $self->{commonStrings}->{CONSTRUCTOR});
            return $originalImage;
        }
        my $newWidth = java::lang::Object::jd2i(($originalImage->getWidth() * $canvasScale));
        my $newHeight = java::lang::Object::jd2i(($originalImage->getHeight() * $canvasScale));
        if ($resize) {
            if ($newWidth < $newHeight) {
                $newWidth = $newHeight;
            }
            if ($newHeight < $newWidth) {
                $newHeight = $newWidth;
            }
        }
        my $image = $self->createImageWH($originalImage, $newWidth, $newHeight, 1);
        if ($image->isMutable()) {
            my $originalImageData = ($originalImage->getImage())->getImageData();
            my $mutableImage2 = $image;
            my $halfWidthDelta = int(((((($newWidth - $originalImage->getWidth()) & 4294967295) ^ 2147483648) - 2147483648)) / 2);
            my $halfHeightDelta = int(((((($newHeight - $originalImage->getHeight()) & 4294967295) ^ 2147483648) - 2147483648)) / 2);
            my $originalPixelArray = [(0) x ((((($originalImage->getWidth() * $originalImage->getHeight()) & 4294967295) ^ 2147483648) - 2147483648))];
            my $newPixelArray = [(0) x ((((($image->getWidth() * $image->getHeight()) & 4294967295) ^ 2147483648) - 2147483648))];
            my $width = $originalImage->getWidth();
            my $height = $originalImage->getHeight();
            for (my $i = 0; $i < $height; $i++) {
                $originalImageData->getPixels(0, $i, $width, $originalPixelArray, ((((($i * $width) & 4294967295) ^ 2147483648) - 2147483648)));
            }
            for (my $index = $halfWidthDelta; $index < $width; $index++) {
                for (my $index2 = $halfHeightDelta; $index2 < $height; $index2++) {
                    $newPixelArray->[$index + ((((($index2 * $width) & 4294967295) ^ 2147483648) - 2147483648))] = $originalPixelArray->[($index - $halfWidthDelta) + (((((((((($index2 - $halfHeightDelta) & 4294967295) ^ 2147483648) - 2147483648)) * $width) & 4294967295) ^ 2147483648) - 2147483648))];
                }
            }
            ($mutableImage2->getImage())->getImageData()->setPixels(0, 0, $image->getWidth(), $newPixelArray, 0);
            return $image;
        } else {
            my $originalImmutableImage = $image;
            my $originalImageData = ($originalImage->getImage())->getImageData();
            my $halfWidthDelta = int(((((($newWidth - $originalImage->getWidth()) & 4294967295) ^ 2147483648) - 2147483648)) / 2);
            my $halfHeightDelta = int(((((($newHeight - $originalImage->getHeight()) & 4294967295) ^ 2147483648) - 2147483648)) / 2);
            my $originalPixelArray = [(0) x ((((($originalImage->getWidth() * $originalImage->getHeight()) & 4294967295) ^ 2147483648) - 2147483648))];
            my $newPixelArray = [(0) x ((((($image->getWidth() * $image->getHeight()) & 4294967295) ^ 2147483648) - 2147483648))];
            my $width = $originalImage->getWidth();
            my $height = $originalImage->getHeight();
            for (my $i = 0; $i < $height; $i++) {
                $originalImageData->getPixels(0, $i, $width, $originalPixelArray, ((((($i * $width) & 4294967295) ^ 2147483648) - 2147483648)));
            }
            for (my $index = $halfWidthDelta; $index < $width; $index++) {
                for (my $index2 = $halfHeightDelta; $index2 < $height; $index2++) {
                    $newPixelArray->[$index + ((((($index2 * $width) & 4294967295) ^ 2147483648) - 2147483648))] = $originalPixelArray->[($index - $halfWidthDelta) + (((((((((($index2 - $halfHeightDelta) & 4294967295) ^ 2147483648) - 2147483648)) * $width) & 4294967295) ^ 2147483648) - 2147483648))];
                }
            }
            ($originalImmutableImage->getImage())->getImageData()->setPixels(0, 0, $image->getWidth(), $newPixelArray, 0);
            return $image;
        }
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use org::allbinary::game::configuration::feature::Features ();
# lazy: use org::allbinary::game::configuration::feature::GameFeatureFactory ();
# lazy: use org::allbinary::graphics::displayable::DisplayInfoSingleton ();
# lazy: use org::allbinary::graphics::opengles::OpenGLFeatureFactory ();
# lazy: use org::allbinary::graphics::opengles::OpenGLUtil ();
# lazy: use org::allbinary::image::opengles::OpenGLESDeviceImageTranslate ();
use org::allbinary::image::opengles::OpenGLESImage ();
# lazy: use org::allbinary::image::opengles::OpenGLESImageExclusionUtil ();
# lazy: use org::allbinary::image::opengles::OpenGLESImageProperties ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::eclipse::swt::graphics::ImageData ();
# lazy: use org::microemu::app::ui::swt::SwtDeviceComponent ();
# lazy: use org::microemu::device::swt::PostLoadSwtImmutableImageProcessor ();
# lazy: use org::microemu::device::swt::PostLoadSwtMutableImageProcessor ();
# lazy: use org::microemu::device::swt::SwtImmutableImage ();
# lazy: use org::microemu::device::swt::SwtMutableImage ();
# lazy: use org::allbinary::media::image::SwtOpenGLESImageBridge ();

1;

