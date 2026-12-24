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

package org::allbinary::image::AnimationFrameToImageUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::image::AnimationFrameToImageUtil'->new() };

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::image::AnimationFrameToImageUtil::instance;
}


# throws Exception
sub getInstanceTranslate {
    my ($self, $width, $height, $animationInterface) = @_;
        my $image = ($java::lang::Object::jloaded{'org::allbinary::image::GameFeatureImageCacheFactory'} // java::lang::Object::jload('org::allbinary::image::GameFeatureImageCacheFactory'))->getInstance()->get(ref($org::allbinary::image::AnimationFrameToImageUtil::instance), (do { use integer; ((((($width * 3) & 4294967295) ^ 2147483648) - 2147483648)) >> 1 }), (do { use integer; ((((($height * 3) & 4294967295) ^ 2147483648) - 2147483648)) >> 1 }));
        my $graphics = $image->getGraphics();
        my $tranlateX = (do { use integer; $width >> 2 });
        my $tranlateY = (do { use integer; $height >> 2 });
        $graphics->translate($tranlateX, $tranlateY);
        $animationInterface->paintXY($graphics, 0, 0);
        $graphics->translate(((((-($tranlateX)) & 4294967295) ^ 2147483648) - 2147483648), ((((-($tranlateY)) & 4294967295) ^ 2147483648) - 2147483648));
        return $image;
}


# throws Exception
sub getInstanceWH {
    my ($self, $width, $height, $animationInterface) = @_;
        my $image = ($java::lang::Object::jloaded{'org::allbinary::image::GameFeatureImageCacheFactory'} // java::lang::Object::jload('org::allbinary::image::GameFeatureImageCacheFactory'))->getInstance()->get(ref($org::allbinary::image::AnimationFrameToImageUtil::instance), $width, $height);
        my $graphics = $image->getGraphics();
        $animationInterface->paintXY($graphics, 0, 0);
        return $image;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use javax::microedition::lcdui::Image ();
# lazy: use org::allbinary::animation::Animation ();
# lazy: use org::allbinary::image::GameFeatureImageCacheFactory ();

1;

