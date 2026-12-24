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

package org::allbinary::game::layer::CollidableVehicleBehavior;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use parent -norequire,'org::allbinary::game::layer::special::CollidableDestroyableDamageableBehavior';


sub _init_fields {
    my ($self) = @_;
    $self->{totalImpactVelocity} = 0;
    $self->{halfImpactVelocityX} = 0 unless exists $self->{halfImpactVelocityX};
    $self->{halfImpactVelocityY} = 0 unless exists $self->{halfImpactVelocityY};
}


sub new {
    my ($class, $collidable) = @_;
    @{$java::lang::Object::jpre{$class}}{'totalImpactVelocity', 'halfImpactVelocityX', 'halfImpactVelocityY'} = (0, 0, 0); my $self = $class->SUPER::new($collidable);
    _init_fields($self);
        # super(...) made $self above
    return $self;
}


# throws Exception
sub collide {
    my ($self, $ownerLayer, $collidableInterfaceCompositeInterface) = @_;
    return $self->SUPER::collide(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::collide');
        my $collisionTypeFactory = ($java::lang::Object::jloaded{'org::allbinary::game::collision::CollisionTypeFactory'} // java::lang::Object::jload('org::allbinary::game::collision::CollisionTypeFactory'))->getInstance();
        my $collisionType = $collidableInterfaceCompositeInterface->getCollidableInferface()->getCollisionTypeWith($ownerLayer);
        if (java::lang::Object::jsame($collisionType, $collisionTypeFactory->{PICKUP})
            ) {
            my $collidableDestroyableDamageableLayer = ($ownerLayer);
            $collidableDestroyableDamageableLayer->getPickupBehavior()->doPickupLayer($collidableInterfaceCompositeInterface);
        } elsif (java::lang::Object::jsame($collisionType, $collisionTypeFactory->{COLLISION})
            ) {
            $self->SUPER::collide($ownerLayer, $collidableInterfaceCompositeInterface);
        } else {
            $self->collideVehicle($ownerLayer, $collidableInterfaceCompositeInterface);
        }
}


sub collideInterface {
    my ($self, $ownerLayer, $collidableInterfaceCompositeInterface) = @_;
    return $self->SUPER::collideInterface(@_[1..$#_]) if (@_ != 3 || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::collision::CollidableInterfaceCompositeInterface'))) && __PACKAGE__->can('SUPER::collideInterface');
        ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::ForcedLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::ForcedLogUtil'))->log("Don't Use Interface Version It Is Slower", $self);
}


sub collideVehicle {
    my ($self, $ownerLayer, $vehiclePropertiesCompositeInterface) = @_;
    return $self->SUPER::collideVehicle(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::collideVehicle');
        my $ownerVehicleLayerInterface = ($ownerLayer);
        my $ownerVehicleProperties = $ownerVehicleLayerInterface->getVehicleProperties();
        my $vehicleProperties = $vehiclePropertiesCompositeInterface->getVehicleProperties();
        my $impactVelocityX = $ownerVehicleProperties->getVelocityProperties()->getVelocityXBasicDecimalP()->getUnscaled() - $vehicleProperties->getVelocityProperties()->getVelocityXBasicDecimalP()->getUnscaled();
        my $impactVelocityY = $ownerVehicleProperties->getVelocityProperties()->getVelocityYBasicDecimalP()->getUnscaled() - $vehicleProperties->getVelocityProperties()->getVelocityYBasicDecimalP()->getUnscaled();
        if ($impactVelocityX != 0) {
            $self->{halfImpactVelocityX} = (do { use integer; $impactVelocityX >> ((1) & 63) });
            $ownerVehicleProperties->getVelocityProperties()->getVelocityXBasicDecimalP()->addlong($self->{halfImpactVelocityX});
            $vehicleProperties->getVelocityProperties()->getVelocityXBasicDecimalP()->addlong($self->{halfImpactVelocityX});
        } else {
        }
        if ($impactVelocityY != 0) {
            $self->{halfImpactVelocityY} = (do { use integer; $impactVelocityY >> ((1) & 63) });
            $ownerVehicleProperties->getVelocityProperties()->getVelocityYBasicDecimalP()->addlong($self->{halfImpactVelocityY});
            $vehicleProperties->getVelocityProperties()->getVelocityXBasicDecimalP()->addlong($self->{halfImpactVelocityY});
        } else {
        }
        $self->collideFriction($ownerVehicleLayerInterface);
        $self->collideFriction($vehiclePropertiesCompositeInterface);
        $self->{totalImpactVelocity} = do { use integer; $impactVelocityX + $impactVelocityY };
}


sub collideFriction {
    my ($self, $vehiclePropertiesCompositeInterface) = @_;
    return $self->SUPER::collideFriction(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::collideFriction');
        my $vehicleFrictionProperties = $vehiclePropertiesCompositeInterface->getVehicleProperties()->getVehicleFrictionProperties();
        $vehiclePropertiesCompositeInterface->getVehicleProperties()->getVehicleFrictionProperties()->friction($vehiclePropertiesCompositeInterface->getVehicleProperties()->getVelocityProperties(), $vehicleFrictionProperties->getCrashFrictionNominator());
}

use java::lang::Object ();
# lazy: use org::allbinary::game::layer::pickup::PickedUpLayerInterface ();
# lazy: use org::allbinary::logic::communication::log::ForcedLogUtil ();
# lazy: use org::allbinary::game::collision::CollidableInterfaceCompositeInterface ();
# lazy: use org::allbinary::game::collision::CollisionType ();
# lazy: use org::allbinary::game::collision::CollisionTypeFactory ();
use org::allbinary::game::layer::special::CollidableDestroyableDamageableBehavior ();
# lazy: use org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer ();

1;

