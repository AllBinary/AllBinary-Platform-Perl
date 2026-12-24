# Generated Code Do Not Modify

package org::allbinary::logic::util::cache::CacheTypeFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::logic::util::cache::CacheTypeFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{NO_CACHE} = ($java::lang::Object::jloaded{'org::allbinary::logic::util::cache::CacheType'} // java::lang::Object::jload('org::allbinary::logic::util::cache::CacheType'))->new(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING});
    $self->{CACHE} = ($java::lang::Object::jloaded{'org::allbinary::logic::util::cache::CacheType'} // java::lang::Object::jload('org::allbinary::logic::util::cache::CacheType'))->new(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING});
    $self->{SET} = ($java::lang::Object::jloaded{'org::allbinary::logic::util::cache::CacheType'} // java::lang::Object::jload('org::allbinary::logic::util::cache::CacheType'))->new(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, "Set");
    $self->{CACHE_VECTOR} = ($java::lang::Object::jloaded{'org::allbinary::logic::util::cache::CacheType'} // java::lang::Object::jload('org::allbinary::logic::util::cache::CacheType'))->new(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING});
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::logic::util::cache::CacheTypeFactory::instance;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::util::cache::CacheType ();

1;

