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

package org::allbinary::input::media::image::capture::CapturedBufferedImagesCacheSingleton;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $cacheInterface, 'java::lang::LazyStatic', sub { undef }, sub { __PACKAGE__->_static_initializer1(); }, \$org::allbinary::input::media::image::capture::CapturedBufferedImagesCacheSingleton::cacheInterface;

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::input::media::image::capture::CapturedBufferedImagesCacheSingleton::cacheInterface;
}


# Java static initializer
sub _static_initializer1 {
    our $_static_initialized1;
    return if $_static_initialized1;
    $_static_initialized1 = 1;
        my $logUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
        my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
        my $STATIC_BLOCK = "Static Block";
        my $instance = "CapturedBufferedImagesCacheSingleton";
        try {
            $logUtil->putF($commonStrings->{START}, $instance, $STATIC_BLOCK);
            $org::allbinary::input::media::image::capture::CapturedBufferedImagesCacheSingleton::cacheInterface = ($java::lang::Object::jloaded{'org::allbinary::logic::util::cache::CacheInterfaceFactory'} // java::lang::Object::jload('org::allbinary::logic::util::cache::CacheInterfaceFactory'))->getInstance((($java::lang::Object::jloaded{'org::allbinary::logic::util::cache::CacheTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::util::cache::CacheTypeFactory'))->getInstance()->{SET}), (($java::lang::Object::jloaded{'org::allbinary::logic::util::cache::CachePolicyFactory'} // java::lang::Object::jload('org::allbinary::logic::util::cache::CachePolicyFactory'))->getInstance()->{ONE_MINUTE_FIVE_MAX}));
            $logUtil->putF($commonStrings->{END}, $instance, $STATIC_BLOCK);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $logUtil->put($commonStrings->{EXCEPTION}, $instance, $STATIC_BLOCK, $e);
            } else { die $jexception; }}
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::util::cache::AutomaticCacheInterface ();
# lazy: use org::allbinary::logic::util::cache::CacheInterface ();
# lazy: use org::allbinary::logic::util::cache::CacheInterfaceFactory ();
# lazy: use org::allbinary::logic::util::cache::CachePolicyFactory ();
# lazy: use org::allbinary::logic::util::cache::CacheTypeFactory ();
# lazy: use org::allbinary::string::CommonStrings ();

1;

