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

package org::allbinary::media::image::ImageToRotationImageArrayUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::media::image::ImageToRotationImageArrayUtil'->new() };


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::media::image::ImageToRotationImageArrayUtil::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


# throws Exception
sub generate {
    my ($self, $image, $angleIncrement, $totalAngle) = @_;
        my $imageRotationUtil = ($java::lang::Object::jloaded{'org::allbinary::media::image::ImageRotationUtil'} // java::lang::Object::jload('org::allbinary::media::image::ImageRotationUtil'))->getInstance();
        my $totalFrames = ((((int($totalAngle / $angleIncrement)) & 4294967295) ^ 2147483648) - 2147483648);
        my $imageArray = [(undef) x ($totalFrames)];
        $imageArray->[0] = $image;
        for (my $index = 1; $index < $totalFrames; $index++) {
            $imageArray->[$index] = $imageRotationUtil->createRotatedImage($image, (((($index * $angleIncrement) & 4294967295) ^ 2147483648) - 2147483648));
        }
        return $imageArray;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use org::allbinary::media::image::ImageRotationUtil ();

1;

