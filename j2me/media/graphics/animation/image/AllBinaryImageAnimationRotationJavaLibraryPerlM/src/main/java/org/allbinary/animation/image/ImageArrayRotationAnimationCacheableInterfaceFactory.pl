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

package org::allbinary::animation::image::ImageArrayRotationAnimationCacheableInterfaceFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::logic::util::cache::CacheableInterfaceFactoryInterface';


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


# throws Exception
sub getInstance {
    my ($self, $key) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::animation::image::ImageArrayRotationAnimationCacheable'} // java::lang::Object::jload('org::allbinary::animation::image::ImageArrayRotationAnimationCacheable'))->new($key, ($java::lang::Object::jloaded{'org::allbinary::animation::AnimationBehavior'} // java::lang::Object::jload('org::allbinary::animation::AnimationBehavior'))->getInstance());
}

use java::lang::Object ();
# lazy: use org::allbinary::animation::AnimationBehavior ();
# lazy: use org::allbinary::logic::util::cache::CacheableInterface ();
use org::allbinary::logic::util::cache::CacheableInterfaceFactoryInterface ();
# lazy: use org::allbinary::animation::image::ImageArrayRotationAnimationCacheable ();

1;

