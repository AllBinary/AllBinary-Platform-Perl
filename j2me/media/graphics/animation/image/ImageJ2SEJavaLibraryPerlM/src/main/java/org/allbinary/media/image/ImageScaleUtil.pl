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

sub _init_fields {
    my ($self) = @_;
    $self->{imageUtil} = ($java::lang::Object::jloaded{'org::allbinary::media::image::ImageUtil'} // java::lang::Object::jload('org::allbinary::media::image::ImageUtil'))->getInstance();
    $self->{imageJ2SEUtil} = ($java::lang::Object::jloaded{'org::allbinary::media::image::ImageJ2SEUtil'} // java::lang::Object::jload('org::allbinary::media::image::ImageJ2SEUtil'))->getInstance();
    $self->{imageCreationUtil} = ($java::lang::Object::jloaded{'org::allbinary::media::image::ImageCreationUtil'} // java::lang::Object::jload('org::allbinary::media::image::ImageCreationUtil'))->getInstance();
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::media::image::ImageScaleUtil::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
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
        my $width = $originalImage->getWidth();
        my $height = $originalImage->getHeight();
        my $scaleX = do { my $jl = $scaleNominatorX; my $jr = $scaleDenominatorX; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
        my $scaleY = do { my $jl = $scaleNominatorY; my $jr = $scaleDenominatorY; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
        my $image = undef;
        if ($cached) {
            $image = $imageCache->get(ref($self), java::lang::Object::jd2i(($width * $scaleX)), java::lang::Object::jd2i(($height * $scaleY)));
        } else {
            $image = $imageCache->get("createImage", java::lang::Object::jd2i(($width * $scaleX)), java::lang::Object::jd2i(($height * $scaleY)));
        }
        $self->scale($originalImage, $image, $scaleX, $scaleY, 1);
        return $image;
}


# throws Exception
sub scale2 {
    my ($self, $originalImage, $originalImageArray, $ximageToShowArray, $unused, $scaleX, $scaleY, $maxScaleX, $maxScaleY) = @_;
        if ($maxScaleX * $originalImage->getWidth() > $originalImageArray->[0]->getWidth() || $maxScaleY * $originalImage->getHeight() > $originalImageArray->[0]->getHeight()) {
            $originalImageArray->[0] = $self->{imageCreationUtil}->createImage($originalImage->getWidth(), $originalImage->getHeight(), $maxScaleX, $maxScaleY);
        }
        $self->scale($originalImage, $originalImageArray->[0], $scaleX, $scaleY, 0);
}


sub scale {
    my ($self, $originalImage, $newMaxSizeImage, $scaleX, $scaleY, $clear) = @_;
        my $bufferedImage = $self->{imageUtil}->getBufferedImage($originalImage);
        my $newBufferedImage = $self->{imageUtil}->getBufferedImage($newMaxSizeImage);
        my $at = 'java::awt::geom::AffineTransform'->getScaleInstance($scaleX, $scaleY);
        my $g = $newBufferedImage->createGraphics();
        if ($clear) {
            $g->setBackground($self->{imageJ2SEUtil}->{TRANSPARENT_COLOR});
            $g->clearRect(0, 0, $newBufferedImage->getWidth(), $newBufferedImage->getHeight());
        }
        $g->drawRenderedImage($bufferedImage, $at);
        $g->dispose();
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# use java::awt::Graphics2D ();
# use java::awt::geom::AffineTransform ();
# use java::awt::image::BufferedImage ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use org::allbinary::image::ImageCache ();
# lazy: use org::allbinary::media::image::ImageUtil ();
# lazy: use org::allbinary::media::image::ImageJ2SEUtil ();
# lazy: use org::allbinary::media::image::ImageCreationUtil ();

1;

