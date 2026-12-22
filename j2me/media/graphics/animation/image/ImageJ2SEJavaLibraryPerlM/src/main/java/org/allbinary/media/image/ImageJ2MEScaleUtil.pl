#
# AllBinary Open License Version 1
# Copyright (c) 2023 AllBinary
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
use POSIX ();
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::media::image::ImageJ2MEScaleUtil'->new() };


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::media::image::ImageJ2MEScaleUtil::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless({}, $class);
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
        my $sourceWidth = $image->getWidth();
        my $sourceHeight = $image->getHeight();
        my $originalData = [(0) x ((((($image->getWidth() * $image->getHeight()) & 4294967295) ^ 2147483648) - 2147483648))];
        $image->getRGB($originalData, 0, $image->getWidth(), 0, 0, $image->getWidth(), $image->getHeight());
        my $scaledData = [(0) x ((((($width * $height) & 4294967295) ^ 2147483648) - 2147483648))];
        my $heightRatioFactor = ((((int((((((8 * $sourceHeight) & 4294967295) ^ 2147483648) - 2147483648)) / $height)) & 4294967295) ^ 2147483648) - 2147483648);
        my $widthRatioFactor = ((((int((((((8 * $sourceWidth) & 4294967295) ^ 2147483648) - 2147483648)) / $width)) & 4294967295) ^ 2147483648) - 2147483648);
        my $scaledIndex = ((((scalar(@{$scaledData}) - 1) & 4294967295) ^ 2147483648) - 2147483648);
        my $dx = 0;
        my $dy = 0;
        for (my $index = $height; (--$index < -2147483648 ? ($index = 2147483647) : $index) >= 0; ) {
            $dy = do { use integer; ((((($index * $heightRatioFactor) & 4294967295) ^ 2147483648) - 2147483648)) >> 3 };
            for (my $index2 = $width; (--$index2 < -2147483648 ? ($index2 = 2147483647) : $index2) >= 0; ) {
                $dx = do { use integer; ((((($index2 * $widthRatioFactor) & 4294967295) ^ 2147483648) - 2147483648)) >> 3 };
                $scaledData->[($scaledIndex-- + 0 * ($scaledIndex < -2147483648 && ($scaledIndex = 2147483647)))] = $originalData->[((((($sourceWidth * $dy) & 4294967295) ^ 2147483648) - 2147483648)) + $dx];
            }
        }
        my $scaledImage = ($java::lang::Object::jloaded{'javax::microedition::lcdui::Image'} // java::lang::Object::jload('javax::microedition::lcdui::Image'))->createRGBImage($scaledData, $width, $height, 1);
        return $scaledImage;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Image ();

1;

