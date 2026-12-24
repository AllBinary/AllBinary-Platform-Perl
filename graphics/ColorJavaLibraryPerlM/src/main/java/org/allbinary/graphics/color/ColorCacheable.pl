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

package org::allbinary::graphics::color::ColorCacheable;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::logic::util::cache::CacheableInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{key} = undef unless exists $self->{key};
    $self->{color} = undef unless exists $self->{color};
}


sub new {
    my ($class, $key) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{key} = $key;
        $self->{color} = 'java::awt::Color'->new(int(($key) // java::lang::Object::jnpe()));
    return $self;
}


sub getKey {
    my ($self) = @_;
        return $self->{key};
}


sub getColor {
    my ($self) = @_;
        return $self->{color};
}


sub setColor {
    my ($self, $color) = @_;
        $self->{color} = $color;
}

use java::lang::Object ();
# use java::awt::Color ();
use org::allbinary::logic::util::cache::CacheableInterface ();

1;

