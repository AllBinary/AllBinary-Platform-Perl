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

package org::allbinary::graphics::color::BasicColorCacheFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::graphics::color::BasicColorCacheFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{hashtable} = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashtable();
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::graphics::color::BasicColorCacheFactory::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub add {
    my ($self, $basicDefaultColor) = @_;
        $self->{hashtable}->put(int($basicDefaultColor // java::lang::Object::jnpe()), $basicDefaultColor);
}


sub getAndOrCreate {
    my ($self, $integer) = @_;
        my $basicColor = $self->{hashtable}->get($integer);
        if (!defined($basicColor)) {
            $basicColor = ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->createInstance(int($integer // java::lang::Object::jnpe()));
            $self->{hashtable}->put($integer, $basicColor);
        }
        return $basicColor;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::util::ABHashtable ();
# lazy: use org::allbinary::graphics::color::BasicColorFactory ();

1;

