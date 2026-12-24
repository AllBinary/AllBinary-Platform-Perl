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

package org::allbinary::game::layer::LevelLayersFinder;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::game::layer::LevelLayersFinder'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{enumerationUtil} = ($java::lang::Object::jloaded{'org::allbinary::util::EnumerationUtil'} // java::lang::Object::jload('org::allbinary::util::EnumerationUtil'))->getInstance();
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::layer::LevelLayersFinder::instance;
}


sub get {
    my ($self, $hashtable) = @_;
        my $smallIntegerSingletonFactory = ($java::lang::Object::jloaded{'org::allbinary::logic::math::SmallIntegerSingletonFactory'} // java::lang::Object::jload('org::allbinary::logic::math::SmallIntegerSingletonFactory'))->getInstance();
        my $list = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        my $enumeration = $hashtable->keys();
        my $layerHashtableCanBeNull = undef;
        my $integerCanBeNull = undef;
        my $cachedIntegerCanBeNull = undef;
        while ($self->{enumerationUtil}->hasMoreElements($enumeration)) {
            $layerHashtableCanBeNull = $hashtable->get($self->{enumerationUtil}->nextElement($enumeration));
            $integerCanBeNull = $layerHashtableCanBeNull->get(($org::allbinary::layer::Layer::ID // java::lang::Object::jstatic('org::allbinary::layer::Layer', 'ID')));
            $cachedIntegerCanBeNull = $smallIntegerSingletonFactory->getAt(int($integerCanBeNull // java::lang::Object::jnpe()));
            if (!($list->contains($cachedIntegerCanBeNull))) {
                $list->add($cachedIntegerCanBeNull);
            }
        }
        return $list;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use java::util::Enumeration ();
use org::allbinary::layer::Layer ();
# lazy: use org::allbinary::logic::math::SmallIntegerSingletonFactory ();
# lazy: use org::allbinary::util::ABHashtable ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::util::EnumerationUtil ();

1;

