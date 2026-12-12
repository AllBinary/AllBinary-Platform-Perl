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

package org::allbinary::game::ag::layer::pickup::health::HealPickedUpLayerInterfaceFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::layer::pickup::PickedUpLayerInterfaceFactory','org::allbinary::game::layer::pickup::PickupProcessorInterface';

tie our $pickedUpLayerInterfaceFactoryInterface, 'java::lang::LazyStatic', sub { ($org::allbinary::game::layer::pickup::CountedPickedUpLayerInterfaceFactory::NULL_COUNTED_PICKUP_LAYER_FACTORY // java::lang::Object::jstatic('org::allbinary::game::layer::pickup::CountedPickedUpLayerInterfaceFactory', 'NULL_COUNTED_PICKUP_LAYER_FACTORY')) };

sub _init_fields {
    my ($self) = @_;
    $self->{pool} = ($java::lang::Object::jloaded{'org::allbinary::game::ag::layer::pickup::health::HealLayerCircularStaticPool'} // java::lang::Object::jload('org::allbinary::game::ag::layer::pickup::health::HealLayerCircularStaticPool'))->new(($java::lang::Object::jloaded{'org::allbinary::game::ag::layer::pickup::health::HealLayerFactory'} // java::lang::Object::jload('org::allbinary::game::ag::layer::pickup::health::HealLayerFactory'))->new(), 1);
}


# throws Exception
sub init {
    my ($class) = @_;
        $org::allbinary::game::ag::layer::pickup::health::HealPickedUpLayerInterfaceFactory::pickedUpLayerInterfaceFactoryInterface = 'org::allbinary::game::ag::layer::pickup::health::HealPickedUpLayerInterfaceFactory'->new();
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new(($java::lang::Object::jloaded{'org::allbinary::game::layer::pickup::PickedUpLayerTypeFactory'} // java::lang::Object::jload('org::allbinary::game::layer::pickup::PickedUpLayerTypeFactory'))->getInstance()->{HEAL}, ($java::lang::Object::jloaded{'org::allbinary::game::layer::pickup::IconLayerFactory'} // java::lang::Object::jload('org::allbinary::game::layer::pickup::IconLayerFactory'))->getInstance(($java::lang::Object::jloaded{'org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory'} // java::lang::Object::jload('org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory'))->getInstance()->get(($java::lang::Object::jloaded{'org::allbinary::game::ag::layer::pickup::health::HealthResources'} // java::lang::Object::jload('org::allbinary::game::ag::layer::pickup::health::HealthResources'))->getInstance()->{RESOURCE})->getInstance(0), 10, 10), ($java::lang::Object::jloaded{'org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory'} // java::lang::Object::jload('org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory'))->getInstance()->get(($java::lang::Object::jloaded{'org::allbinary::game::ag::layer::pickup::health::HealthResources'} // java::lang::Object::jload('org::allbinary::game::ag::layer::pickup::health::HealthResources'))->getInstance()->{RESOURCE})->getInstance(0));
    _init_fields($self);
        # super(...) made $self above
    return $self;
}


sub getTotal {
    my ($self) = @_;
    return $self->SUPER::getTotal(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTotal');
        return 1;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::ag::layer::pickup::health::HealPickedUpLayerInterfaceFactory::pickedUpLayerInterfaceFactoryInterface;
}


# throws Exception
sub process {
    my ($self, $sourceLayerInterface) = @_;
    return $self->SUPER::process(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayer'))) && __PACKAGE__->can('SUPER::process');
        $self->{pool}->visit($sourceLayerInterface);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory ();
use org::allbinary::game::layer::pickup::CountedPickedUpLayerInterfaceFactory ();
# lazy: use org::allbinary::game::layer::pickup::IconLayerFactory ();
use org::allbinary::game::layer::pickup::PickedUpLayerInterfaceFactory ();
# lazy: use org::allbinary::game::layer::pickup::PickedUpLayerInterfaceFactoryInterface ();
# lazy: use org::allbinary::game::layer::pickup::PickedUpLayerTypeFactory ();
use org::allbinary::game::layer::pickup::PickupProcessorInterface ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();
# lazy: use org::allbinary::game::ag::layer::pickup::health::HealLayerCircularStaticPool ();
# lazy: use org::allbinary::game::ag::layer::pickup::health::HealLayerFactory ();
# lazy: use org::allbinary::game::ag::layer::pickup::health::HealthResources ();

1;

