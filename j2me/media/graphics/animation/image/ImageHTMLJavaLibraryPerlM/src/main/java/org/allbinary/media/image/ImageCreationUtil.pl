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

package org::allbinary::media::image::ImageCreationUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::media::image::ImageCreationUtil'->new() };


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::media::image::ImageCreationUtil::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


# throws Exception
sub createImageWH {
    my ($self, $width, $height) = @_;
        my $image = ($java::lang::Object::jloaded{'org::allbinary::image::GameFeatureImageCacheFactory'} // java::lang::Object::jload('org::allbinary::image::GameFeatureImageCacheFactory'))->getInstance()->get(ref($self), $width, $height);
        return $image;
}


# throws Exception
sub createImage {
    my ($self, $width, $height, $maxScaleX, $maxScaleY) = @_;
        my $image = ($java::lang::Object::jloaded{'org::allbinary::image::GameFeatureImageCacheFactory'} // java::lang::Object::jload('org::allbinary::image::GameFeatureImageCacheFactory'))->getInstance()->get(ref($self), ((((java::lang::Object::jd2i(($width * $maxScaleX)) + 1) & 4294967295) ^ 2147483648) - 2147483648), ((((java::lang::Object::jd2i(($height * $maxScaleY)) + 1) & 4294967295) ^ 2147483648) - 2147483648));
        return $image;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use org::allbinary::image::GameFeatureImageCacheFactory ();

1;

