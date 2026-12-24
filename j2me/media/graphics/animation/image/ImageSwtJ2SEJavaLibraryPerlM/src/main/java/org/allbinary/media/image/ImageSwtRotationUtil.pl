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

package org::allbinary::media::image::ImageSwtRotationUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::media::image::ImageSwtRotationUtil'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{imageUtil} = ($java::lang::Object::jloaded{'org::allbinary::media::image::ImageUtil'} // java::lang::Object::jload('org::allbinary::media::image::ImageUtil'))->getInstance();
    $self->{gameFeatureFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::GameFeatureFactory'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::GameFeatureFactory'))->getInstance();
    $self->{features} = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::Features'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::Features'))->getInstance();
    $self->{NO_COPY} = "SWT should not copy images after initial loading as the alpha is not honored";
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::media::image::ImageSwtRotationUtil::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getRotatedImage {
    my ($self, $bufferedImage, $totalAngle) = @_;
        if (!($self->{features}->isFeature($self->{gameFeatureFactory}->{POST_IMAGE_LOADING_MODIFICATION}))) {
            $self->{logUtil}->putF($self->{NO_COPY}, $self, $self->{commonStrings}->{CONSTRUCTOR});
            return $bufferedImage;
        }
        return $bufferedImage;
}


sub getRotatedImage2 {
    my ($self, $bufferedImage, $newBufferedImage, $gc, $angle) = @_;
        if (!($self->{features}->isFeature($self->{gameFeatureFactory}->{POST_IMAGE_LOADING_MODIFICATION}))) {
            $self->{logUtil}->putF($self->{NO_COPY}, $self, $self->{commonStrings}->{CONSTRUCTOR});
            return $bufferedImage;
        }
        return $bufferedImage;
}


sub rotateImage {
    my ($self, $originalSwtImage, $newSwtImage, $gc, $totalAngle) = @_;
        return $self->getRotatedImage2($originalSwtImage, $newSwtImage, $gc, $totalAngle);
}


sub getRotatedImageSWT {
    my ($self, $bufferedImage, $newSwtImage, $gc, $totalAngle) = @_;
        return $self->getRotatedImage2($bufferedImage, $newSwtImage, $gc, $totalAngle);
}


sub getRotatedImages {
    my ($self, $bufferedImage, $numberOfFrames, $totalAngle) = @_;
        my $bufferedImageArray = [(undef) x ($numberOfFrames)];
        my $angle = 0;
        my $size = scalar(@{$bufferedImageArray});
        for (my $index = 0; $index < $size; $index++) {
            $angle = (((((((((int($totalAngle / $size)) & 4294967295) ^ 2147483648) - 2147483648)) * $index) & 4294967295) ^ 2147483648) - 2147483648);
            $bufferedImageArray->[$index] = $self->getRotatedImage($bufferedImage, $angle);
        }
        return $bufferedImageArray;
}


sub createSpriteImage {
    my ($self, $bufferedImageArray) = @_;
        my $columns = 9;
        my $rows = 0;
        my $size = scalar(@{$bufferedImageArray});
        if ($size < $columns) {
            $columns = $size;
        }
        $rows = (((((int($size / $columns)) & 4294967295) ^ 2147483648) - 2147483648));
        if (do { use integer; $size % $columns } != 0) {
            (++$rows > 2147483647 && ($rows = -2147483648));
        }
        my $firstBufferedImage = $bufferedImageArray->[0];
        my $imageData = $firstBufferedImage->getImageData();
        my $bufferedImage = $self->{imageUtil}->create((((($imageData->{width} * $columns) & 4294967295) ^ 2147483648) - 2147483648), (((($imageData->{height} * $rows) & 4294967295) ^ 2147483648) - 2147483648));
        my $gc = ($java::lang::Object::jloaded{'org::eclipse::swt::graphics::GC'} // java::lang::Object::jload('org::eclipse::swt::graphics::GC'))->new($bufferedImage);
        $gc->setAntialias(($org::eclipse::swt::SWT::ON // java::lang::Object::jstatic('org::eclipse::swt::SWT', 'ON')));
        $gc->setInterpolation(($org::eclipse::swt::SWT::HIGH // java::lang::Object::jstatic('org::eclipse::swt::SWT', 'HIGH')));
        my $columnIndex = 0;
        my $rowIndex = 0;
        my $nextBufferedImage = undef;
        for (my $index = 0; $index < $size; $index++) {
            if (int($index / 9) != 0 && do { use integer; $index % 9 } == 0) {
                (++$rowIndex > 2147483647 && ($rowIndex = -2147483648));
                $columnIndex = 0;
            }
            $nextBufferedImage = $bufferedImageArray->[$index];
            $imageData = $nextBufferedImage->getImageData();
            $gc->drawImage($bufferedImage, 0, 0, $bufferedImage->getBounds()->{width}, $bufferedImage->getBounds()->{height}, (((($imageData->{width} * $columnIndex) & 4294967295) ^ 2147483648) - 2147483648), (((($imageData->{height} * $rowIndex) & 4294967295) ^ 2147483648) - 2147483648), $imageData->{width}, $imageData->{height});
            (++$columnIndex > 2147483647 && ($columnIndex = -2147483648));
        }
        $gc->dispose();
        return $bufferedImage;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::game::configuration::feature::Features ();
# lazy: use org::allbinary::game::configuration::feature::GameFeatureFactory ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
BEGIN { require org::eclipse::swt::SWT if grep { !ref($_) && -f "$_/org/eclipse/swt/SWT.pm" } @INC; }
# lazy: use org::eclipse::swt::graphics::GC ();
# lazy: use org::eclipse::swt::graphics::ImageData ();
# lazy: use org::eclipse::swt::graphics::Image ();
# lazy: use org::allbinary::media::image::ImageUtil ();

1;

