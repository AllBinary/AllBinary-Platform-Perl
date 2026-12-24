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

#OpenGLESNullImageJavaLibrary
package org::allbinary::image::opengles::OpenGLImageCacheFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $IMAGE_CACHE, 'java::lang::LazyStatic', sub { ($org::allbinary::image::ImageCache::NULL_IMAGE_CACHE // java::lang::Object::jstatic('org::allbinary::image::ImageCache', 'NULL_IMAGE_CACHE')) };

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::image::opengles::OpenGLImageCacheFactory::IMAGE_CACHE;
}


sub init {
    my ($class) = @_;
        if (!defined($org::allbinary::image::opengles::OpenGLImageCacheFactory::IMAGE_CACHE)) {
        }
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use org::allbinary::image::ImageCache ();

1;

