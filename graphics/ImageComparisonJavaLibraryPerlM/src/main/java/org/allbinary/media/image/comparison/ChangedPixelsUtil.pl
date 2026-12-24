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

package org::allbinary::media::image::comparison::ChangedPixelsUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

our $START_X = 0;
our $START_Y = 0;
our $OFFSET = 0;
our $SCAN_SIZE = 0;
our $CLEAR_INT_ARRAY = [(0) x (((((1800 * 1600) & 4294967295) ^ 2147483648) - 2147483648))];


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


# throws Exception
sub generateBufferedImageChacheables {
    my ($class, $imageComparisonInfo) = @_;
        my $bufferedImageCacheables = undef;
        my $originalBufferedImage = $imageComparisonInfo->getBufferedImages()->[0];
        $bufferedImageCacheables = [(undef) x (2)];
        my $bufferedImageInfo = ($java::lang::Object::jloaded{'org::allbinary::media::image::cache::BufferedImageInfoFactory'} // java::lang::Object::jload('org::allbinary::media::image::cache::BufferedImageInfoFactory'))->getInstance($imageComparisonInfo->{imageWidth}, $imageComparisonInfo->{imageHeight}, $originalBufferedImage->getType());
        my $poolInterface = ($java::lang::Object::jloaded{'org::allbinary::media::image::cache::BufferedImagePoolSingleton'} // java::lang::Object::jload('org::allbinary::media::image::cache::BufferedImagePoolSingleton'))->getInstance();
        for (my $index = 0; $index < scalar(@{$bufferedImageCacheables}); $index++) {
            my $bufferedImageCacheable = $poolInterface->remove($bufferedImageInfo);
            $bufferedImageCacheables->[$index] = $bufferedImageCacheable;
            $bufferedImageCacheables->[$index]->getBufferedImage()->setRGB($org::allbinary::media::image::comparison::ChangedPixelsUtil::START_X, $org::allbinary::media::image::comparison::ChangedPixelsUtil::START_Y, $bufferedImageInfo->getWidth(), $bufferedImageInfo->getHeight(), $org::allbinary::media::image::comparison::ChangedPixelsUtil::CLEAR_INT_ARRAY, $org::allbinary::media::image::comparison::ChangedPixelsUtil::OFFSET, $org::allbinary::media::image::comparison::ChangedPixelsUtil::SCAN_SIZE);
        }
        my $vector = $imageComparisonInfo->getNonMatchingPixelVector();
        my $size = $vector->size();
        for (my $index = 0; $index < $size; $index++) {
            my $pixelDelta = $vector->get($index);
            if (!defined($pixelDelta->getColorDelta())) {
                print("ColorDelta");
                'java::lang::System'->exit(0);
            }
            $bufferedImageCacheables->[0]->getBufferedImage()->setRGB($pixelDelta->getPoint()->getX(), $pixelDelta->getPoint()->getY(), $pixelDelta->getColorDelta()->getRgb1());
            $bufferedImageCacheables->[1]->getBufferedImage()->setRGB($pixelDelta->getPoint()->getX(), $pixelDelta->getPoint()->getY(), $pixelDelta->getColorDelta()->getRgb2());
        }
        return $bufferedImageCacheables;
}

use java::lang::Object ();
# use java::awt::image::BufferedImage ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::logic::util::cache::PoolInterface ();
# lazy: use org::allbinary::media::image::cache::BufferedImageCacheable ();
# lazy: use org::allbinary::media::image::cache::BufferedImageInfo ();
# lazy: use org::allbinary::media::image::cache::BufferedImageInfoFactory ();
# lazy: use org::allbinary::media::image::cache::BufferedImagePoolSingleton ();
# lazy: use org::allbinary::media::image::comparison::pixel::PixelDelta ();
use java::lang::System ();

1;

