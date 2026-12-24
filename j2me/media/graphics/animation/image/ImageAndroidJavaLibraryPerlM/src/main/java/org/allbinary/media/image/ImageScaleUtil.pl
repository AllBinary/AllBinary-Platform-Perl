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
    $self->{anchor} = ($org::allbinary::graphics::Anchor::TOP_LEFT // java::lang::Object::jstatic('org::allbinary::graphics::Anchor', 'TOP_LEFT'));
    $self->{imageBasicArrayList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    $self->{scaledImageBasicArrayList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    $self->{scaleXBasicArrayList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    $self->{scaleYBasicArrayList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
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
        my $scaleX = do { my $jl = $scaleNominatorX; my $jr = $scaleDenominatorX; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
        my $scaleY = do { my $jl = $scaleNominatorY; my $jr = $scaleDenominatorY; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
        return $self->createImage($imageCache, $originalImage, $scaleX, $scaleY, $cached);
}


# throws Exception
sub createImage {
    my ($self, $imageCache, $originalImage, $scaleX, $scaleY, $cached) = @_;
        my $originalAndroidImage = $originalImage;
        my $originalBitmap = $originalAndroidImage->getBitmap();
        my $width = int(($originalBitmap->getWidth() * $scaleX));
        my $height = int(($originalBitmap->getHeight() * $scaleY));
        my $index = $self->{imageBasicArrayList}->indexOf($originalImage);
        my $alreadyAvailable = 0;
        if ($index >= 0) {
            my $scaleX2Float = $self->{scaleXBasicArrayList}->get($index);
            my $scaleX2 = ($scaleX2Float // java::lang::Object::jnpe());
            my $scaleY2Float = $self->{scaleYBasicArrayList}->get($index);
            my $scaleY2 = ($scaleY2Float // java::lang::Object::jnpe());
            if ($scaleX2 == $scaleX && $scaleY2 == $scaleY) {
                $alreadyAvailable = 1;
            }
        }
        if ($alreadyAvailable) {
            return $self->{scaledImageBasicArrayList}->get($index);
        } else {
            my $scaledImage = $self->getScaledImage($imageCache, $originalImage, $scaleX, $scaleY, $width, $height, $cached);
            $self->{imageBasicArrayList}->add($originalImage);
            $self->{scaledImageBasicArrayList}->add($scaledImage);
            $self->{scaleXBasicArrayList}->add($scaleX);
            $self->{scaleYBasicArrayList}->add($scaleY);
            return $scaledImage;
        }
}


# throws Exception
sub getScaledImage {
    my ($self, $imageCache, $originalImage, $scaleX, $scaleY, $width, $height, $cached) = @_;
        my $image = ($javax::microedition::lcdui::NullImage::NULL_IMAGE // java::lang::Object::jstatic('javax::microedition::lcdui::NullImage', 'NULL_IMAGE'));
        if ($cached) {
            $image = $imageCache->get(ref($self), $width, $height);
        } else {
            $image = $imageCache->get($self->{commonStrings}->{CREATE_IMAGE}, $width, $height);
        }
        if ($image->isMutable()) {
            my $matrix = 'android::graphics::Matrix'->new();
            $self->scale($image, $matrix, $scaleX, $scaleY);
            $image->getGraphics()->drawImage($originalImage, 0, 0, $self->{anchor});
            return $image;
        } else {
            die java::lang::Throwable::jnew('java::lang::Exception', "Not Mutable");
        }
}


sub scale {
    my ($self, $image, $matrix, $scaleX, $scaleY) = @_;
        $matrix->setScale($scaleX, $scaleY);
        my $canvas = ($image)->getCanvas();
        $canvas->concat($matrix);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# use android::graphics::Bitmap ();
# use android::graphics::Canvas ();
# use android::graphics::Matrix ();
# lazy: use javax::microedition::lcdui::Image ();
use javax::microedition::lcdui::NullImage ();
use org::allbinary::graphics::Anchor ();
# lazy: use org::allbinary::image::ImageCache ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::microemu::android::device::AndroidImageInterface ();

1;

