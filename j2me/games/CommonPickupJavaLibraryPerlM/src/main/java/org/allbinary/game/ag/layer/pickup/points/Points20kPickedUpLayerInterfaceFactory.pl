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

package org::allbinary::game::ag::layer::pickup::points::Points20kPickedUpLayerInterfaceFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::layer::pickup::PickedUpLayerInterfaceFactory','org::allbinary::game::layer::pickup::PickupProcessorInterface';

tie our $pickedUpLayerInterfaceFactoryInterface, 'java::lang::LazyStatic', sub { ($org::allbinary::game::layer::pickup::CountedPickedUpLayerInterfaceFactory::NULL_COUNTED_PICKUP_LAYER_FACTORY // java::lang::Object::jstatic('org::allbinary::game::layer::pickup::CountedPickedUpLayerInterfaceFactory', 'NULL_COUNTED_PICKUP_LAYER_FACTORY')) };

sub _init_fields {
    my ($self) = @_;
    $self->{pool} = ($java::lang::Object::jloaded{'org::allbinary::game::ag::layer::pickup::points::PointsLayerCircularStaticPool'} // java::lang::Object::jload('org::allbinary::game::ag::layer::pickup::points::PointsLayerCircularStaticPool'))->new(($java::lang::Object::jloaded{'org::allbinary::game::ag::layer::pickup::points::PointsLayerFactory'} // java::lang::Object::jload('org::allbinary::game::ag::layer::pickup::points::PointsLayerFactory'))->new(((((($java::lang::Object::jloaded{'org::allbinary::game::configuration::GameConfigurationUtil'} // java::lang::Object::jload('org::allbinary::game::configuration::GameConfigurationUtil'))->getInstance()->getCompetitionValue() * 20000) & 4294967295) ^ 2147483648) - 2147483648)), 1);
}


# throws Exception
sub init {
    my ($class) = @_;
        $org::allbinary::game::ag::layer::pickup::points::Points20kPickedUpLayerInterfaceFactory::pickedUpLayerInterfaceFactoryInterface = 'org::allbinary::game::ag::layer::pickup::points::Points20kPickedUpLayerInterfaceFactory'->new();
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new(($java::lang::Object::jloaded{'org::allbinary::game::layer::pickup::PickedUpLayerTypeFactory'} // java::lang::Object::jload('org::allbinary::game::layer::pickup::PickedUpLayerTypeFactory'))->getInstance()->{POINTS}, ($java::lang::Object::jloaded{'org::allbinary::game::layer::pickup::IconLayerFactory'} // java::lang::Object::jload('org::allbinary::game::layer::pickup::IconLayerFactory'))->getInstance(($java::lang::Object::jloaded{'org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory'} // java::lang::Object::jload('org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory'))->getInstance()->get(($java::lang::Object::jloaded{'org::allbinary::game::ag::layer::pickup::points::PointsResources'} // java::lang::Object::jload('org::allbinary::game::ag::layer::pickup::points::PointsResources'))->getInstance()->{RESOURCE_2})->getInstance(0), 10, 10), ($java::lang::Object::jloaded{'org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory'} // java::lang::Object::jload('org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory'))->getInstance()->get(($java::lang::Object::jloaded{'org::allbinary::game::ag::layer::pickup::points::PointsResources'} // java::lang::Object::jload('org::allbinary::game::ag::layer::pickup::points::PointsResources'))->getInstance()->{RESOURCE_2})->getInstance(0));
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
        return $org::allbinary::game::ag::layer::pickup::points::Points20kPickedUpLayerInterfaceFactory::pickedUpLayerInterfaceFactoryInterface;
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
# lazy: use org::allbinary::game::configuration::GameConfigurationUtil ();
use org::allbinary::game::layer::pickup::CountedPickedUpLayerInterfaceFactory ();
# lazy: use org::allbinary::game::layer::pickup::IconLayerFactory ();
use org::allbinary::game::layer::pickup::PickedUpLayerInterfaceFactory ();
# lazy: use org::allbinary::game::layer::pickup::PickedUpLayerInterfaceFactoryInterface ();
# lazy: use org::allbinary::game::layer::pickup::PickedUpLayerTypeFactory ();
use org::allbinary::game::layer::pickup::PickupProcessorInterface ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();
# lazy: use org::allbinary::game::ag::layer::pickup::points::PointsLayerCircularStaticPool ();
# lazy: use org::allbinary::game::ag::layer::pickup::points::PointsLayerFactory ();
# lazy: use org::allbinary::game::ag::layer::pickup::points::PointsResources ();

1;

