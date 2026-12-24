# Generated Code Do Not Modify

package org::allbinary::logic::util::cache::PoolTypeFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::logic::util::cache::PoolTypeFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{VECTOR_POOL} = ($java::lang::Object::jloaded{'org::allbinary::logic::util::cache::PoolType'} // java::lang::Object::jload('org::allbinary::logic::util::cache::PoolType'))->new(($java::lang::Object::jloaded{'org::allbinary::logic::util::cache::CacheTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::util::cache::CacheTypeFactory'))->getInstance()->{NO_CACHE});
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::logic::util::cache::PoolTypeFactory::instance;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::logic::util::cache::PoolType ();
# lazy: use org::allbinary::logic::util::cache::CacheTypeFactory ();

1;

