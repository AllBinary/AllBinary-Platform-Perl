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

package org::allbinary::media::image::comparison::pixel::PixelDeltaFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $cacheInterface, 'java::lang::LazyStatic', sub { undef }, sub { __PACKAGE__->_static_initializer1(); }, \$org::allbinary::media::image::comparison::pixel::PixelDeltaFactory::cacheInterface;

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
}


# Java static initializer
sub _static_initializer1 {
    our $_static_initialized1;
    return if $_static_initialized1;
    $_static_initialized1 = 1;
        my $logUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
        my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
        my $STATIC_BLOCK = "Static Block";
        my $instance = "PixelDeltaFactory";
        try {
            $logUtil->putF($commonStrings->{START}, $instance, $STATIC_BLOCK);
            $org::allbinary::media::image::comparison::pixel::PixelDeltaFactory::cacheInterface = ($java::lang::Object::jloaded{'org::allbinary::logic::util::cache::CacheInterfaceFactory'} // java::lang::Object::jload('org::allbinary::logic::util::cache::CacheInterfaceFactory'))->getInstance(($java::lang::Object::jloaded{'org::allbinary::logic::util::cache::CacheTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::util::cache::CacheTypeFactory'))->getInstance()->{CACHE}, ($java::lang::Object::jloaded{'org::allbinary::logic::util::cache::CachePolicyFactory'} // java::lang::Object::jload('org::allbinary::logic::util::cache::CachePolicyFactory'))->getInstance()->{THIRTY_MINUTES_TEN_THOUSAND_MAX});
            $logUtil->putF($commonStrings->{END}, $instance, $STATIC_BLOCK);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $logUtil->put($commonStrings->{EXCEPTION}, $instance, $STATIC_BLOCK, $e);
            } else { die $jexception; }}
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


# throws Exception
sub getInstance {
    my ($class, $x, $y, $rgb1, $rgb2) = @_;
        my $point = ($java::lang::Object::jloaded{'org::allbinary::graphics::PointFactory'} // java::lang::Object::jload('org::allbinary::graphics::PointFactory'))->getInstance()->createXY($x, $y);
        my $colorDelta = ($java::lang::Object::jloaded{'org::allbinary::media::image::comparison::color::ColorDeltaFactory'} // java::lang::Object::jload('org::allbinary::media::image::comparison::color::ColorDeltaFactory'))->getInstance($rgb1, $rgb2);
        my $pixelDelta = $org::allbinary::media::image::comparison::pixel::PixelDeltaFactory::cacheInterface->get(($java::lang::Object::jloaded{'org::allbinary::media::image::comparison::pixel::PixelDelta'} // java::lang::Object::jload('org::allbinary::media::image::comparison::pixel::PixelDelta'))->getKey($point, $colorDelta));
        if (!defined($pixelDelta)) {
            $pixelDelta = ($java::lang::Object::jloaded{'org::allbinary::media::image::comparison::pixel::PixelDelta'} // java::lang::Object::jload('org::allbinary::media::image::comparison::pixel::PixelDelta'))->new($point, $colorDelta);
        }
        return $pixelDelta;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::graphics::GPoint ();
# lazy: use org::allbinary::graphics::PointFactory ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::util::cache::AutomaticCacheInterface ();
# lazy: use org::allbinary::logic::util::cache::CacheInterfaceFactory ();
# lazy: use org::allbinary::logic::util::cache::CachePolicyFactory ();
# lazy: use org::allbinary::logic::util::cache::CacheTypeFactory ();
# lazy: use org::allbinary::media::image::comparison::color::ColorDelta ();
# lazy: use org::allbinary::media::image::comparison::color::ColorDeltaFactory ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::media::image::comparison::pixel::PixelDelta ();

1;

