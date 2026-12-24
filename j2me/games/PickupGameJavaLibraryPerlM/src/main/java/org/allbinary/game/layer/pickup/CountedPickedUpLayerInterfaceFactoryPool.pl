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

package org::allbinary::game::layer::pickup::CountedPickedUpLayerInterfaceFactoryPool;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $SINGLETON, 'java::lang::LazyStatic', sub { 'org::allbinary::game::layer::pickup::CountedPickedUpLayerInterfaceFactoryPool'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{list} = undef unless exists $self->{list};
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{list} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    return $self;
}


sub getList {
    my ($self) = @_;
        return $self->{list};
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::layer::pickup::CountedPickedUpLayerInterfaceFactoryPool::SINGLETON;
}


sub init {
    my ($class) = @_;
        $org::allbinary::game::layer::pickup::CountedPickedUpLayerInterfaceFactoryPool::SINGLETON = 'org::allbinary::game::layer::pickup::CountedPickedUpLayerInterfaceFactoryPool'->new();
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();

1;

