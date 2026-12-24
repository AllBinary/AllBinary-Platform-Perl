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

package org::allbinary::media::image::comparison::ImageComparator;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{imageComparatorConstraintsInterface} = undef unless exists $self->{imageComparatorConstraintsInterface};
}


sub new {
    my ($class, $imageComparatorConstraintsInterface) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{imageComparatorConstraintsInterface} = $imageComparatorConstraintsInterface;
    return $self;
}


# throws Exception
sub process {
    my ($self, $imageComparisonInfo, $point) = @_;
        my $isCollsionWithAvoidRectangles = $self->{imageComparatorConstraintsInterface}->isCollisionWithAvoidRectangles($point);
        if (!($isCollsionWithAvoidRectangles)) {
            my $rgb1 = $imageComparisonInfo->getBufferedImages()->[0]->getRGB($point->getX(), $point->getY());
            my $rgb2 = $imageComparisonInfo->getBufferedImages()->[1]->getRGB($point->getX(), $point->getY());
            my $automaticCacheInterface = ($java::lang::Object::jloaded{'org::allbinary::graphics::color::ColorCacheFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::ColorCacheFactory'))->getInstance();
            my $colorInteger = ("" . ($rgb1));
            my $colorCacheable = $automaticCacheInterface->get($colorInteger);
            my $color = $colorCacheable->getColor();
            my $colorInteger2 = ("" . ($rgb2));
            my $colorCacheable2 = $automaticCacheInterface->get($colorInteger);
            my $color2 = $colorCacheable->getColor();
            if ($self->{imageComparatorConstraintsInterface}->isColorAllowed(0, $point, $color) || $self->{imageComparatorConstraintsInterface}->isColorAllowed(1, $point, $color2)) {
                if (((((abs((((($rgb1 - $rgb2) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648) <= $imageComparisonInfo->getTolerance()) {
                    (++$imageComparisonInfo->{pixelsThatMatch} > 2147483647 && ($imageComparisonInfo->{pixelsThatMatch} = -2147483648));
                } else {
                    $imageComparisonInfo->add(($java::lang::Object::jloaded{'org::allbinary::media::image::comparison::pixel::PixelDeltaFactory'} // java::lang::Object::jload('org::allbinary::media::image::comparison::pixel::PixelDeltaFactory'))->getInstance($point->getX(), $point->getY(), $rgb1, $rgb2));
                }
            }
        } else {
            (++$imageComparisonInfo->{pixelsIgnored} > 2147483647 && ($imageComparisonInfo->{pixelsIgnored} = -2147483648));
        }
}


# throws Exception
sub compare_j5 {
    my ($self, $bufferedImage1, $bufferedImage2, $frameOne, $frameTwo, $tolerance) = @_;
        return $self->compare($bufferedImage1, $bufferedImage2, $frameOne, $frameTwo, $tolerance, ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING});
}


# throws Exception
sub compare_j6 {
    my ($self, $bufferedImage1, $bufferedImage2, $frameOne, $frameTwo, $tolerance, $name) = @_;
        if (!defined($bufferedImage1) || !defined($bufferedImage2)) {
            die java::lang::Throwable::jnew('java::lang::Exception', "Input images must not be null.");
        }
        my $imageComparisonInfo = ($java::lang::Object::jloaded{'org::allbinary::media::image::comparison::ImageComparisonResult'} // java::lang::Object::jload('org::allbinary::media::image::comparison::ImageComparisonResult'))->new($name, $bufferedImage1, $bufferedImage2, $frameOne, $frameTwo, $tolerance);
        for (my $indexY = 0; $indexY < $imageComparisonInfo->{imageHeight}; $indexY++) {
            for (my $indexX = 0; $indexX < $imageComparisonInfo->{imageWidth}; $indexX++) {
                $self->process($imageComparisonInfo, ($java::lang::Object::jloaded{'org::allbinary::graphics::PointFactory'} // java::lang::Object::jload('org::allbinary::graphics::PointFactory'))->getInstance()->createXY($indexX, $indexY));
                if ($imageComparisonInfo->getNonMatchingPixelVector()->size() > $self->{imageComparatorConstraintsInterface}->getMaxNonMatchingPixelDeltas()) {
                    last;
                }
            }
        }
        return $imageComparisonInfo;
}

sub compare {
    my ($invocant, @arguments) = @_;
    return compare_j5($invocant, @arguments) if scalar(@arguments) == 5;
    return compare_j6($invocant, @arguments) if scalar(@arguments) == 6;
    die "No method compare takes " . scalar(@arguments) . " arguments";
}

use java::lang::Object ();
# use java::awt::Color ();
# use java::awt::image::BufferedImage ();
# lazy: use org::allbinary::graphics::GPoint ();
# lazy: use org::allbinary::graphics::PointFactory ();
# lazy: use org::allbinary::graphics::color::ColorCacheFactory ();
# lazy: use org::allbinary::graphics::color::ColorCacheable ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::util::cache::AutomaticCacheInterface ();
# lazy: use org::allbinary::media::image::comparison::pixel::PixelDeltaFactory ();
# lazy: use org::allbinary::media::image::comparison::ImageComparisonResult ();

1;

