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
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::media::image::ImageRotationUtil'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{imageJ2SERotationUtil} = ($java::lang::Object::jloaded{'org::allbinary::media::image::ImageJ2SERotationUtil'} // java::lang::Object::jload('org::allbinary::media::image::ImageJ2SERotationUtil'))->getInstance();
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
            my $j2seImage = $image;
            my $newBufferedImage = $j2seImage->getImage();
            my $originalAwtImage = undef;
            if ($originalImage->isMutable()) {
                my $originalJ2SEImage = $originalImage;
                $originalAwtImage = $originalJ2SEImage->getImage();
            } else {
                my $originalJ2SEImage = $originalImage;
                $originalAwtImage = $originalJ2SEImage->getImage();
            }
            $self->{imageJ2SERotationUtil}->rotateImage($originalAwtImage, $newBufferedImage, $totalAngle);
        } else {
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->putOE("Not Mutable", $self, "getRotatedImage", java::lang::Throwable::jnew('java::lang::Exception'));
        }
}


# throws Exception
sub createRotatedImage {
    my ($self, $originalImage, $rotationInDegrees) = @_;
        my $image = ($java::lang::Object::jloaded{'org::allbinary::media::image::ImageCreationUtil'} // java::lang::Object::jload('org::allbinary::media::image::ImageCreationUtil'))->getInstance()->createImageWH($originalImage->getWidth(), $originalImage->getHeight());
        if ($image->isMutable()) {
            my $originalAwtImage = undef;
            if ($originalImage->isMutable()) {
                my $originalJ2SEImage = $originalImage;
                $originalAwtImage = $originalJ2SEImage->getImage();
            } else {
                my $originalJ2SEImage = $originalImage;
                $originalAwtImage = $originalJ2SEImage->getImage();
            }
            my $j2seImage = $image;
            my $newBufferedImage = $j2seImage->getImage();
            my $bufferedImage = $self->{imageJ2SERotationUtil}->createRotatedImage($originalAwtImage, $newBufferedImage, $rotationInDegrees);
            return $image;
        } else {
            die java::lang::Throwable::jnew('java::lang::Exception', "Not Mutable");
        }
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# use java::awt::image::BufferedImage ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use org::allbinary::logic::communication::log::PreLogUtil ();
# lazy: use org::microemu::device::j2se::J2SEImmutableImage ();
# lazy: use org::microemu::device::j2se::J2SEMutableImage ();
# lazy: use org::allbinary::media::image::ImageJ2SERotationUtil ();
# lazy: use org::allbinary::media::image::ImageCreationUtil ();

1;

