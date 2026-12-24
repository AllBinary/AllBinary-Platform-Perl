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

package org::allbinary::media::image::ImageJ2MEScaleUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::media::image::ImageJ2MEScaleUtil'->new() };


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::media::image::ImageJ2MEScaleUtil::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


# throws Exception
sub scaleArray {
    my ($self, $images, $width, $height) = @_;
        my $scaledImages = [(undef) x (scalar(@{$images}))];
        for (my $index = scalar(@{$images}); (--$index < -2147483648 ? ($index = 2147483647) : $index) >= 0; ) {
            $scaledImages->[$index] = $self->scale($images->[$index], $width, $height);
        }
        return $scaledImages;
}


# throws Exception
sub scale {
    my ($self, $image, $width, $height) = @_;
        my $scaledImage = ($java::lang::Object::jloaded{'org::allbinary::media::image::ImageCopyUtil'} // java::lang::Object::jload('org::allbinary::media::image::ImageCopyUtil'))->getInstance()->createImageWH($image, $width, $height, 1);
        return $scaledImage;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use org::allbinary::media::image::ImageCopyUtil ();

1;

