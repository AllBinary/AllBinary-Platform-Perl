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

package org::allbinary::game::ai::ArtificialIntelligenceInterfaceFactoryInterfaceFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $SINGLETON, 'java::lang::LazyStatic', sub { 'org::allbinary::game::ai::ArtificialIntelligenceInterfaceFactoryInterfaceFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{list} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListUtil'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListUtil'))->getInstance()->getImmutableInstance();
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub clear {
    my ($self) = @_;
        $self->{list} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::ai::ArtificialIntelligenceInterfaceFactoryInterfaceFactory::SINGLETON;
}


sub getInstanceFromCollection {
    my ($self, $hashtable) = @_;
        my $typeInteger = $hashtable->get(($org::allbinary::game::ai::BasicAI::ID // java::lang::Object::jstatic('org::allbinary::game::ai::BasicAI', 'ID')));
        my $type = int($typeInteger // java::lang::Object::jnpe());
        my $artificialIntelligenceInterfaceFactoryInterface = $self->{list}->{objectArray}->[$type - 1];
        return $artificialIntelligenceInterfaceFactoryInterface;
}


sub add {
    my ($self, $artificialIntelligenceInterfaceFactoryInterface) = @_;
        $self->{list}->add($artificialIntelligenceInterfaceFactoryInterface);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::util::ABHashtable ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::util::BasicArrayListUtil ();
use org::allbinary::game::ai::BasicAI ();

1;

