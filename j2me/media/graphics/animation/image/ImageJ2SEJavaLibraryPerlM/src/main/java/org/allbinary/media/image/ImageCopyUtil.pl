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
    $self->{imageUtil} = ($java::lang::Object::jloaded{'org::allbinary::media::image::ImageUtil'} // java::lang::Object::jload('org::allbinary::media::image::ImageUtil'))->getInstance();
    $self->{imageCreationUtil} = ($java::lang::Object::jloaded{'org::allbinary::media::image::ImageCreationUtil'} // java::lang::Object::jload('org::allbinary::media::image::ImageCreationUtil'))->getInstance();
    $self->{anchor} = ($org::allbinary::graphics::Anchor::TOP_LEFT // java::lang::Object::jstatic('org::allbinary::graphics::Anchor', 'TOP_LEFT'));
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
        return $self->createImage($originalImage);
}


# throws Exception
sub createImage {
    my ($self, $originalImage) = @_;
        my $image = $self->{imageCreationUtil}->createImageWH($originalImage->getWidth(), $originalImage->getHeight());
        if ($image->isMutable()) {
            $image->getGraphics()->drawImage($originalImage, 0, 0, $self->{anchor});
            return $image;
        } else {
            die java::lang::Throwable::jnew('java::lang::Exception', "Not Mutable");
        }
}


# throws Exception
sub createImageScale {
    my ($self, $originalImage, $canvasScale, $resize) = @_;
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
        my $originalBufferedImage = $self->{imageUtil}->getBufferedImage($originalImage);
        my $bufferedImage = $self->{imageUtil}->createBufferedImageWithLargerCanvas($originalBufferedImage, $newWidth, $newHeight);
        my $image = ($java::lang::Object::jloaded{'org::microemu::device::j2se::J2SEImmutableImage'} // java::lang::Object::jload('org::microemu::device::j2se::J2SEImmutableImage'))->new($bufferedImage);
        return $image;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# use java::awt::image::BufferedImage ();
# lazy: use javax::microedition::lcdui::Image ();
use org::allbinary::graphics::Anchor ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::microemu::device::j2se::J2SEImmutableImage ();
# lazy: use org::allbinary::media::image::ImageUtil ();
# lazy: use org::allbinary::media::image::ImageCreationUtil ();

1;

