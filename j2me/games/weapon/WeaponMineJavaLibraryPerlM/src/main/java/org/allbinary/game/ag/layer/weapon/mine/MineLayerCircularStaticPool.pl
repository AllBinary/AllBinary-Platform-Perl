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

package org::allbinary::game::ag::layer::weapon::mine::MineLayerCircularStaticPool;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $WEAPON_LAYER_CIRCULAR_STATIC_POOL, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::game::layer::weapon::WeaponLayerCircularPool'} // java::lang::Object::jload('org::allbinary::game::layer::weapon::WeaponLayerCircularPool'))->new() };

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


# throws Exception
sub init {
    my ($class, $viewPositionFactoryInterface) = @_;
        ($java::lang::Object::jloaded{'org::allbinary::game::ag::layer::weapon::mine::MineCountedPickedUpLayerInterfaceFactory'} // java::lang::Object::jload('org::allbinary::game::ag::layer::weapon::mine::MineCountedPickedUpLayerInterfaceFactory'))->init();
        $org::allbinary::game::ag::layer::weapon::mine::MineLayerCircularStaticPool::WEAPON_LAYER_CIRCULAR_STATIC_POOL->initAllBinaryLayerCircularPool(($java::lang::Object::jloaded{'org::allbinary::game::ag::layer::weapon::mine::MineLayerFactory'} // java::lang::Object::jload('org::allbinary::game::ag::layer::weapon::mine::MineLayerFactory'))->new($viewPositionFactoryInterface), 20);
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::ag::layer::weapon::mine::MineLayerCircularStaticPool::WEAPON_LAYER_CIRCULAR_STATIC_POOL;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::game::layer::weapon::WeaponLayerCircularPool ();
# lazy: use org::allbinary::view::ViewPositionFactoryInterface ();
# lazy: use org::allbinary::game::ag::layer::weapon::mine::MineCountedPickedUpLayerInterfaceFactory ();
# lazy: use org::allbinary::game::ag::layer::weapon::mine::MineLayerFactory ();

1;

