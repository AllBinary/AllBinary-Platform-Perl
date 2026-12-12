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

package org::allbinary::game::layer::special::CollidableCharacterBehavior;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::layer::special::CollidableDestroyableDamageableBehavior';



sub new {
    my ($class, $collidable) = @_;
    my $self = $class->SUPER::new($collidable);
        # super(...) made $self above
    return $self;
}


# throws Exception
sub collide {
    my ($self, $ownerLayer, $collidableInterfaceCompositeInterface) = @_;
    return $self->SUPER::collide(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::CollidableCompositeLayer')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::layer::CollidableCompositeLayer'))) && __PACKAGE__->can('SUPER::collide');
        my $collisionTypeFactory = ($java::lang::Object::jloaded{'org::allbinary::game::collision::CollisionTypeFactory'} // java::lang::Object::jload('org::allbinary::game::collision::CollisionTypeFactory'))->getInstance();
        my $collisionType = $collidableInterfaceCompositeInterface->getCollidableInferface()->getCollisionTypeWith($ownerLayer);
        if (java::lang::Object::jsame($collisionType, $collisionTypeFactory->{PICKUP})
            ) {
            my $collidableDestroyableDamageableLayer = $ownerLayer;
            $collidableDestroyableDamageableLayer->getPickupBehavior()->doPickupLayer($collidableInterfaceCompositeInterface);
        } else {
            $self->SUPER::collide($ownerLayer, $collidableInterfaceCompositeInterface);
        }
}


# throws Exception
sub collideInterface {
    my ($self, $ownerLayer, $collidableInterfaceCompositeInterface) = @_;
    return $self->SUPER::collideInterface(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::CollidableCompositeLayer')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::collision::CollidableInterfaceCompositeInterface'))) && __PACKAGE__->can('SUPER::collideInterface');
        ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::ForcedLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::ForcedLogUtil'))->log($self->{commonStrings}->{NOT_IMPLEMENTED}, $self);
}

use java::lang::Object ();
# lazy: use org::allbinary::game::collision::CollidableInterfaceCompositeInterface ();
# lazy: use org::allbinary::game::collision::CollisionType ();
# lazy: use org::allbinary::game::collision::CollisionTypeFactory ();
# lazy: use org::allbinary::game::layer::CollidableCompositeLayer ();
# lazy: use org::allbinary::game::layer::pickup::PickedUpLayerInterface ();
# lazy: use org::allbinary::logic::communication::log::ForcedLogUtil ();
use org::allbinary::game::layer::special::CollidableDestroyableDamageableBehavior ();

1;

