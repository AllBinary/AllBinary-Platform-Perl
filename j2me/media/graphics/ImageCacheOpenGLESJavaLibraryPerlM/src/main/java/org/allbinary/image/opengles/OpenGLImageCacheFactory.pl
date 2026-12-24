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

#ImageCacheOpenGLESJavaLibrary
package org::allbinary::image::opengles::OpenGLImageCacheFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $IMAGE_CACHE, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::image::opengles::OpenGLImageCache'} // java::lang::Object::jload('org::allbinary::image::opengles::OpenGLImageCache'))->new() };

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
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::image::ImageCache ();
# lazy: use org::allbinary::image::opengles::OpenGLImageCache ();

1;

