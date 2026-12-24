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

package org::allbinary::media::image::ImageRotationUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::media::image::ImageRotationUtil'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{playnUtil} = 'playn::html::HTMLPlaynUtil'->getInstance();
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::media::image::ImageRotationUtil::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub rotateImage {
    my ($self, $originalImage, $image, $totalAngle) = @_;
        if ($image->isMutable()) {
            my $htmlImage = $image;
            my $canvasImage = $htmlImage->getImage();
            my $canvas = $self->{playnUtil}->getCanvas($canvasImage);
            $canvas->save();
            $canvas->clear();
            $canvas->translate(int($originalImage->getWidth() / 2), int($originalImage->getHeight() / 2));
            my $image2 = $self->rotateImageCanvasSurface($originalImage, $image, $canvas, $totalAngle);
            $self->drawImage($originalImage, $image, $canvas);
            $canvas->restore();
            return $image2;
        } else {
            return undef;
        }
}


sub rotateImageCanvasSurfaceClear {
    my ($self, $originalImage, $image, $canvasSurface, $totalAngle) = @_;
        if ($image->isMutable()) {
            $canvasSurface->translate(int(((((-($originalImage->getWidth())) & 4294967295) ^ 2147483648) - 2147483648) / 2), int(((((-($originalImage->getHeight())) & 4294967295) ^ 2147483648) - 2147483648) / 2));
            $canvasSurface->clear();
            $canvasSurface->translate(int($originalImage->getWidth() / 2), int($originalImage->getHeight() / 2));
            return $self->rotateImageCanvasSurface($originalImage, $image, $canvasSurface, $totalAngle);
        } else {
            return undef;
        }
}


sub rotateImageCanvasSurface {
    my ($self, $originalImage, $image, $canvasSurface, $totalAngle) = @_;
        if ($image->isMutable()) {
            $canvasSurface->rotate((($totalAngle) * 3.14159265358979 / 180));
            return $image;
        } else {
            return undef;
        }
}


sub drawImage {
    my ($self, $originalImage, $image, $canvasSurface) = @_;
        my $originalPlayNImage = undef;
        if ($originalImage->isMutable()) {
            my $originalHTMLImage = $originalImage;
            $originalPlayNImage = $originalHTMLImage->getImage();
        } else {
            my $originalHTMLImage = $originalImage;
            $originalPlayNImage = $originalHTMLImage->getImage();
        }
        $canvasSurface->draw($originalPlayNImage, int(((((-($originalImage->getWidth())) & 4294967295) ^ 2147483648) - 2147483648) / 2), int(((((-($originalImage->getHeight())) & 4294967295) ^ 2147483648) - 2147483648) / 2));
}


# throws Exception
sub createRotatedImage {
    my ($self, $originalImage, $rotationInDegrees) = @_;
        my $image = ($java::lang::Object::jloaded{'org::allbinary::media::image::ImageCreationUtil'} // java::lang::Object::jload('org::allbinary::media::image::ImageCreationUtil'))->getInstance()->createImageWH($originalImage->getWidth(), $originalImage->getHeight());
        my $rotatedImage = $self->rotateImage($originalImage, $image, $rotationInDegrees);
        if (!defined($rotatedImage)) {
            die java::lang::Throwable::jnew('java::lang::Exception', "Not Mutable");
        }
        return $rotatedImage;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use org::microemu::device::playn::PlaynImmutableImage ();
# lazy: use org::microemu::device::playn::PlaynMutableImage ();
use playn::core::CoreCanvas ();
use playn::core::CoreImage ();
use playn::core::ImageImpl ();
use playn::html::HTMLPlaynUtil ();
# lazy: use org::allbinary::media::image::ImageCreationUtil ();

1;

