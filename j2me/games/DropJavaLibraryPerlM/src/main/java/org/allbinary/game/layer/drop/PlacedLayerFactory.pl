# Generated Code Do Not Modify

package org::allbinary::game::layer::drop::PlacedLayerFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::game::layer::drop::PlacedLayerFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{list} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    $self->{basicArrayListUtil} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListUtil'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListUtil'))->getInstance();
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub clear {
    my ($self) = @_;
        $self->{list}->clear();
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::layer::drop::PlacedLayerFactory::instance;
}


sub getSize {
    my ($self) = @_;
        return $self->{list}->size();
}


sub getRandomInstance {
    my ($self) = @_;
        return $self->{basicArrayListUtil}->getRandom($self->{list});
}


sub add {
    my ($self, $layerInterfaceFactoryInterface) = @_;
        $self->{list}->add($layerInterfaceFactoryInterface);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::layer::AllBinaryLayerFactoryInterface ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::util::BasicArrayListUtil ();

1;

