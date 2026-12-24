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
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{imageCopyUtil} = ($java::lang::Object::jloaded{'org::allbinary::media::image::ImageCopyUtil'} // java::lang::Object::jload('org::allbinary::media::image::ImageCopyUtil'))->getInstance();
    $self->{gameFeatureFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::GameFeatureFactory'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::GameFeatureFactory'))->getInstance();
    $self->{features} = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::Features'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::Features'))->getInstance();
    $self->{NO_COPY} = "SWT should not copy images after initial loading as the alpha is not honored";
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
        if (!($self->{features}->isFeature($self->{gameFeatureFactory}->{POST_IMAGE_LOADING_MODIFICATION}))) {
            $self->{logUtil}->putF($self->{NO_COPY}, $self, $self->{commonStrings}->{CONSTRUCTOR});
            return $originalImage;
        }
        my $width = $originalImage->getWidth();
        my $height = $originalImage->getHeight();
        my $scaleX = do { my $jl = $scaleNominatorX; my $jr = $scaleDenominatorX; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
        my $scaleY = do { my $jl = $scaleNominatorY; my $jr = $scaleDenominatorY; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
        my $scaledImage = $self->{imageCopyUtil}->createImageWH($originalImage, java::lang::Object::jd2i(($scaleX * $width)), java::lang::Object::jd2i(($scaleY * $height)), $mutable);
        return $scaledImage;
}


# throws Exception
sub scale2 {
    my ($self, $originalImage, $originalImageArray, $ximageToShowArray, $unused, $scaleX, $scaleY, $maxScaleX, $maxScaleY) = @_;
        $self->scale($originalImage, $originalImageArray, $ximageToShowArray, $unused, $scaleX, $scaleY, $maxScaleX, $maxScaleY, 1);
}


# throws Exception
sub scale {
    my ($self, $originalImage, $originalImageArray, $ximageToShowArray, $unused, $scaleX, $scaleY, $maxScaleX, $maxScaleY, $mutable) = @_;
        my $width = $originalImage->getWidth();
        my $height = $originalImage->getHeight();
        my $scaledImage = $self->{imageCopyUtil}->createImageWH($originalImage, java::lang::Object::jd2i(($scaleX * $width)), java::lang::Object::jd2i(($scaleY * $height)), $mutable);
        $originalImageArray->[0] = $scaledImage;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use org::allbinary::game::configuration::feature::Features ();
# lazy: use org::allbinary::game::configuration::feature::GameFeatureFactory ();
# lazy: use org::allbinary::image::ImageCache ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::media::image::ImageCopyUtil ();

1;

