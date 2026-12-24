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

package org::allbinary::game::layer::pickup::PickupBehavior;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::game::layer::pickup::PickupBehaviorInterface';

tie our $NULL_PICKUP_BEHAVIOR, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT} };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{countedIndex} = 0 unless exists $self->{countedIndex};
    $self->{ownerLayerInterface} = undef unless exists $self->{ownerLayerInterface};
}


sub getNullInstance {
    my ($class) = @_;
        if (java::lang::Object::jsame($org::allbinary::game::layer::pickup::PickupBehavior::NULL_PICKUP_BEHAVIOR, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT})
            ) {
            $org::allbinary::game::layer::pickup::PickupBehavior::NULL_PICKUP_BEHAVIOR = 'org::allbinary::game::layer::pickup::PickupBehavior'->new(($java::lang::Object::jloaded{'org::allbinary::game::layer::CollidableCompositeLayer'} // java::lang::Object::jload('org::allbinary::game::layer::CollidableCompositeLayer'))->getNullInstance(), 0);
        }
        return $org::allbinary::game::layer::pickup::PickupBehavior::NULL_PICKUP_BEHAVIOR;
}


sub new {
    my ($class, $ownerLayerInterface, $countedIndex) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{ownerLayerInterface} = $ownerLayerInterface;
        $self->{countedIndex} = $countedIndex;
    return $self;
}


sub doPickup {
    my ($self, $pickupProcessorInterface) = @_;
        try {
            my $healthInterfaceCompositeInterface = $self->{ownerLayerInterface};
            if ($healthInterfaceCompositeInterface->getHealthInterface()->isAlive()) {
                $pickupProcessorInterface->process($self->{ownerLayerInterface});
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            $self->{logUtil}->put($commonStrings->{EXCEPTION}, $self, "doPickup", $e);
            } else { die $jexception; }}
}


sub doPickupLayer {
    my ($self, $pickupLayerInterface) = @_;
        try {
            my $pickedUpLayerInterfaceFactoryInterface = $pickupLayerInterface->getPickedUpLayerInterfaceFactoryInterface();
            my $pickedUpLayerType = $pickedUpLayerInterfaceFactoryInterface->getPickedUpLayerType();
            my $pickedUpLayerTypeFactory = ($java::lang::Object::jloaded{'org::allbinary::game::layer::pickup::PickedUpLayerTypeFactory'} // java::lang::Object::jload('org::allbinary::game::layer::pickup::PickedUpLayerTypeFactory'))->getInstance();
            if (java::lang::Object::jsame($pickedUpLayerType, $pickedUpLayerTypeFactory->{BEAM})
             || java::lang::Object::jsame($pickedUpLayerType, $pickedUpLayerTypeFactory->{MINE})
             || java::lang::Object::jsame($pickedUpLayerType, $pickedUpLayerTypeFactory->{PROJECTILE})
             || java::lang::Object::jsame($pickedUpLayerType, $pickedUpLayerTypeFactory->{ENHANCEMENT})
            ) {
                $self->add($pickedUpLayerInterfaceFactoryInterface);
            } elsif (java::lang::Object::jsame($pickedUpLayerInterfaceFactoryInterface->getPickedUpLayerType(), $pickedUpLayerTypeFactory->{PART})
            ) {
                my $collidableDestroyableDamageableLayer = $self->{ownerLayerInterface};
                $collidableDestroyableDamageableLayer->addPart($pickedUpLayerInterfaceFactoryInterface);
            } elsif (java::lang::Object::jsame($pickedUpLayerType, $pickedUpLayerTypeFactory->{NONE})
            ) {
            } else {
                my $pickupProcessorInterface = $pickedUpLayerInterfaceFactoryInterface;
                $self->doPickup($pickupProcessorInterface);
            }
            $pickupLayerInterface->setPickedUp();
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->putOE($commonStrings->{EXCEPTION}, $self, "doPickup", $e);
            } else { die $jexception; }}
}


sub add {
    my ($self, $countedPickedUpLayerInterfaceFactoryInterface) = @_;
        my $partIndex = (((($countedPickedUpLayerInterfaceFactoryInterface->getId() + $self->{countedIndex}) & 4294967295) ^ 2147483648) - 2147483648);
        $self->addAt($countedPickedUpLayerInterfaceFactoryInterface, $partIndex);
}


sub addAt {
    my ($self, $countedPickedUpLayerInterfaceFactoryInterface, $partIndex) = @_;
        my $collidableDestroyableDamageableLayer = $self->{ownerLayerInterface};
        my $countedLayerInterfaceFactory = $collidableDestroyableDamageableLayer->getPartInterfaceArray()->[$partIndex];
        $countedLayerInterfaceFactory->setTotal((((($countedLayerInterfaceFactory->getTotal() + $countedPickedUpLayerInterfaceFactoryInterface->getTotal()) & 4294967295) ^ 2147483648) - 2147483648));
}


sub getFirstAvailableCountedLayerInterfaceFactory {
    my ($self, $pickedUpLayerTypeArray) = @_;
        my $collidableDestroyableDamageableLayer = $self->{ownerLayerInterface};
        my $partInterfaceArray = $collidableDestroyableDamageableLayer->getPartInterfaceArray();
        my $size = scalar(@{$partInterfaceArray});
        my $nextCountedLayerInterfaceFactory = undef;
        my $countedPickedUpLayerInterfaceFactory = undef;
        for (my $index = $self->{countedIndex}; $index < $size; $index++) {
            $nextCountedLayerInterfaceFactory = $collidableDestroyableDamageableLayer->getPartInterfaceArray()->[$index];
            $countedPickedUpLayerInterfaceFactory = $nextCountedLayerInterfaceFactory->getCountedPickedUpLayerInterfaceFactory();
            for (my $index2 = scalar(@{$pickedUpLayerTypeArray}); (--$index2 < -2147483648 ? ($index2 = 2147483647) : $index2) >= 0; ) {
                if (java::lang::Object::jsame($countedPickedUpLayerInterfaceFactory->getPickedUpLayerType(), $pickedUpLayerTypeArray->[$index2])
            ) {
                    if ($nextCountedLayerInterfaceFactory->getTotal() > 0) {
                        return $nextCountedLayerInterfaceFactory;
                    }
                }
            }
        }
        return ($org::allbinary::game::part::CountedLayerInterfaceFactoryPart::NULL_COUNTED_LAYER_INTERFACE_FACTORY // java::lang::Object::jstatic('org::allbinary::game::part::CountedLayerInterfaceFactoryPart', 'NULL_COUNTED_LAYER_INTERFACE_FACTORY'));
}


# throws Exception
sub getCountedLayerInterfaceFactoryForSlot {
    my ($self, $slotIndex) = @_;
        my $currentSlot = 0;
        my $collidableDestroyableDamageableLayer = $self->{ownerLayerInterface};
        my $partInterfaceArray = $collidableDestroyableDamageableLayer->getPartInterfaceArray();
        my $size = scalar(@{$partInterfaceArray});
        my $nextCountedLayerInterfaceFactory = undef;
        for (my $index = $self->{countedIndex}; $index < $size; $index++) {
            $nextCountedLayerInterfaceFactory = $collidableDestroyableDamageableLayer->getPartInterfaceArray()->[$index];
            if ($nextCountedLayerInterfaceFactory->getTotal() > 0) {
                if ($currentSlot == $slotIndex) {
                    return $nextCountedLayerInterfaceFactory;
                } else {
                    (++$currentSlot > 2147483647 && ($currentSlot = -2147483648));
                }
            }
        }
        return ($org::allbinary::game::part::CountedLayerInterfaceFactoryPart::NULL_COUNTED_LAYER_INTERFACE_FACTORY // java::lang::Object::jstatic('org::allbinary::game::part::CountedLayerInterfaceFactoryPart', 'NULL_COUNTED_LAYER_INTERFACE_FACTORY'));
}


sub getCountedIndex {
    my ($self) = @_;
        return $self->{countedIndex};
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::game::health::HealthInterfaceCompositeInterface ();
# lazy: use org::allbinary::game::layer::CollidableCompositeLayer ();
# lazy: use org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer ();
use org::allbinary::game::part::CountedLayerInterfaceFactoryPart ();
# lazy: use org::allbinary::game::part::PartInterface ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::communication::log::PreLogUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
use org::allbinary::game::layer::pickup::PickupBehaviorInterface ();
# lazy: use org::allbinary::game::layer::pickup::PickedUpLayerTypeFactory ();

1;

