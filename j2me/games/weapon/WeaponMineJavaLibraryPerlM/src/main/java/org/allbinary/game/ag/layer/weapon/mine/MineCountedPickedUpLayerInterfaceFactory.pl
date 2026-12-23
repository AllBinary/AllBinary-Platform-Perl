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

package org::allbinary::game::ag::layer::weapon::mine::MineCountedPickedUpLayerInterfaceFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::layer::pickup::CountedPickedUpLayerInterfaceFactory';

tie our $pickedUpLayerInterfaceFactoryInterface, 'java::lang::LazyStatic', sub { ($org::allbinary::game::layer::pickup::CountedPickedUpLayerInterfaceFactory::NULL_COUNTED_PICKUP_LAYER_FACTORY // java::lang::Object::jstatic('org::allbinary::game::layer::pickup::CountedPickedUpLayerInterfaceFactory', 'NULL_COUNTED_PICKUP_LAYER_FACTORY')) };

sub _init_fields {
    my ($self) = @_;
    $self->{weaponLayerCircularStaticPool} = ($java::lang::Object::jloaded{'org::allbinary::game::ag::layer::weapon::mine::MineLayerCircularStaticPool'} // java::lang::Object::jload('org::allbinary::game::ag::layer::weapon::mine::MineLayerCircularStaticPool'))->getInstance();
    $self->{weaponProperties} = ($java::lang::Object::jloaded{'org::allbinary::game::combat::weapon::WeaponProperties'} // java::lang::Object::jload('org::allbinary::game::combat::weapon::WeaponProperties'))->new(-1, -1, 0, 8000, ((int(10) + 32768) % 65536 - 32768));
    $self->{smallIntegerSingletonFactory} = ($java::lang::Object::jloaded{'org::allbinary::logic::math::SmallIntegerSingletonFactory'} // java::lang::Object::jload('org::allbinary::logic::math::SmallIntegerSingletonFactory'))->getInstance();
}


# throws Exception
sub init {
    my ($class) = @_;
        $org::allbinary::game::ag::layer::weapon::mine::MineCountedPickedUpLayerInterfaceFactory::pickedUpLayerInterfaceFactoryInterface = 'org::allbinary::game::ag::layer::weapon::mine::MineCountedPickedUpLayerInterfaceFactory'->new();
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new(($java::lang::Object::jloaded{'org::allbinary::game::layer::pickup::PickedUpLayerTypeFactory'} // java::lang::Object::jload('org::allbinary::game::layer::pickup::PickedUpLayerTypeFactory'))->getInstance()->{MINE}, ($java::lang::Object::jloaded{'org::allbinary::game::layer::pickup::IconLayerFactory'} // java::lang::Object::jload('org::allbinary::game::layer::pickup::IconLayerFactory'))->getInstance(($java::lang::Object::jloaded{'org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory'} // java::lang::Object::jload('org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory'))->getInstance()->get(($java::lang::Object::jloaded{'org::allbinary::game::ag::layer::weapon::mine::MineWeaponResources'} // java::lang::Object::jload('org::allbinary::game::ag::layer::weapon::mine::MineWeaponResources'))->getInstance()->{DROP_ICON_RESOURCE})->getInstance(0), 10, 10), ($java::lang::Object::jloaded{'org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory'} // java::lang::Object::jload('org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory'))->getInstance()->get(($java::lang::Object::jloaded{'org::allbinary::game::ag::layer::weapon::mine::MineWeaponResources'} // java::lang::Object::jload('org::allbinary::game::ag::layer::weapon::mine::MineWeaponResources'))->getInstance()->{DROP_RESOURCE})->getInstance(0));
    _init_fields($self);
        # super(...) made $self above
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::ag::layer::weapon::mine::MineCountedPickedUpLayerInterfaceFactory::pickedUpLayerInterfaceFactoryInterface;
}


sub getTotal {
    my ($self) = @_;
    return $self->SUPER::getTotal(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTotal');
        return 3;
}


# throws Exception
sub getNextInstance {
    my ($self, $hashtable, $x, $y, $z) = @_;
    return $self->SUPER::getNextInstance(@_[1..$#_]) if (@_ != 5 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::util::ABHashtable'))) && __PACKAGE__->can('SUPER::getNextInstance');
        my $sourceLayerInterface = $hashtable->get($self->{smallIntegerSingletonFactory}->getAt(0));
        my $angle = $hashtable->get($self->{smallIntegerSingletonFactory}->getAt(1));
        my $scoreableInterface = $sourceLayerInterface;
        return $self->{weaponLayerCircularStaticPool}->getInstanceWeaponLayer($sourceLayerInterface, $x, $y, $z, int(int($angle // java::lang::Object::jnpe())), 0, $self->{weaponProperties}, $scoreableInterface);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory ();
# lazy: use org::allbinary::game::combat::weapon::WeaponProperties ();
use org::allbinary::game::layer::pickup::CountedPickedUpLayerInterfaceFactory ();
# lazy: use org::allbinary::game::layer::pickup::IconLayerFactory ();
# lazy: use org::allbinary::game::layer::pickup::PickedUpLayerInterfaceFactoryInterface ();
# lazy: use org::allbinary::game::layer::pickup::PickedUpLayerTypeFactory ();
# lazy: use org::allbinary::game::layer::weapon::WeaponLayerCircularPool ();
# lazy: use org::allbinary::game::score::ScoreableInterface ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();
# lazy: use org::allbinary::logic::math::SmallIntegerSingletonFactory ();
# lazy: use org::allbinary::util::ABHashtable ();
# lazy: use org::allbinary::game::ag::layer::weapon::mine::MineLayerCircularStaticPool ();
# lazy: use org::allbinary::game::ag::layer::weapon::mine::MineWeaponResources ();

1;

