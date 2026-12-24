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

package org::allbinary::media::image::ImageScaleUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::media::image::ImageScaleUtil'->new() };


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::media::image::ImageScaleUtil::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


# throws Exception
sub createImage2 {
    my ($self, $imageCache, $originalImage, $scaleNominatorX, $scaleDenominatorX, $scaleNominatorY, $scaleDenominatorY, $cached) = @_;
        return $self->createImage3($imageCache, $originalImage, $scaleNominatorX, $scaleDenominatorX, $scaleNominatorY, $scaleDenominatorY, $cached, 1);
}


# throws Exception
sub createImage3 {
    my ($self, $imageCache, $originalImage, $scaleNominatorX, $scaleDenominatorX, $scaleNominatorY, $scaleDenominatorY, $cached, $mutable) = @_;
        my $scaleX = do { my $jl = $scaleNominatorX; my $jr = $scaleDenominatorX; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
        my $scaleY = do { my $jl = $scaleNominatorY; my $jr = $scaleDenominatorY; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
        return $self->createImage($imageCache, $originalImage, $scaleX, $scaleY, $cached);
}


# throws Exception
sub createImage {
    my ($self, $imageCache, $originalImage, $scaleX, $scaleY, $cached) = @_;
        return $self->createImageInternal($originalImage, $scaleX, $scaleY);
}


# throws Exception
sub createImageInternal {
    my ($self, $originalImage, $scaleX, $scaleY) = @_;
        my $image = ($java::lang::Object::jloaded{'org::allbinary::media::image::ImageCreationUtil'} // java::lang::Object::jload('org::allbinary::media::image::ImageCreationUtil'))->getInstance()->getInstance(java::lang::Object::jd2i(($originalImage->getWidth() * $scaleX)), java::lang::Object::jd2i(($originalImage->getHeight() * $scaleY)));
        if ($image->isMutable()) {
            my $originalPlayNImage = undef;
            if ($originalImage->isMutable()) {
                my $originalHTMLImage = $originalImage;
                $originalPlayNImage = $originalHTMLImage->getImage();
            } else {
                my $originalHTMLImage = $originalImage;
                $originalPlayNImage = $originalHTMLImage->getImage();
            }
            my $htmlImage = $image;
            my $canvasImage = $htmlImage->getImage();
            my $canvasSurface = $htmlImage->getCanvasSurface($canvasImage);
            $canvasSurface->drawImage($originalPlayNImage, 0, 0, $image->getWidth(), $image->getHeight(), 0, 0, $originalPlayNImage->width(), $originalPlayNImage->height());
            return $image;
        } else {
            die java::lang::Throwable::jnew('java::lang::Exception', "Not Mutable");
        }
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use org::allbinary::graphics::Anchor ();
# lazy: use org::allbinary::image::ImageCache ();
# lazy: use org::allbinary::logic::communication::log::PreLogUtil ();
# lazy: use org::microemu::device::playn::PlaynImmutableImage ();
# lazy: use org::microemu::device::playn::PlaynMutableImage ();
use playn::core::CanvasImage ();
use playn::core::CanvasSurface ();
use playn::core::CoreImage ();
# lazy: use org::allbinary::media::image::ImageCreationUtil ();

1;

