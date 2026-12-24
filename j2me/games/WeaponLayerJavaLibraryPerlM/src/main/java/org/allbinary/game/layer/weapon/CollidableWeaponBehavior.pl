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

package org::allbinary::game::layer::weapon::CollidableWeaponBehavior;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::layer::special::CollidableDestroyableDamageableBehavior';

tie our $NULL_COLLIDABLE_WEAPON_BEHAVIOR, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT} };

sub _init_fields {
    my ($self) = @_;
    $self->{collided} = 0 unless exists $self->{collided};
    $self->{collisionHelper} = undef unless exists $self->{collisionHelper};
}


sub getNullInstance {
    my ($class) = @_;
        if (java::lang::Object::jsame($org::allbinary::game::layer::weapon::CollidableWeaponBehavior::NULL_COLLIDABLE_WEAPON_BEHAVIOR, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT})
            ) {
            $org::allbinary::game::layer::weapon::CollidableWeaponBehavior::NULL_COLLIDABLE_WEAPON_BEHAVIOR = 'org::allbinary::game::layer::weapon::CollidableWeaponBehavior'->new(0);
        }
        return $org::allbinary::game::layer::weapon::CollidableWeaponBehavior::NULL_COLLIDABLE_WEAPON_BEHAVIOR;
}


sub new {
    my ($class, $collidable) = @_;
    @{$java::lang::Object::jpre{$class}}{'collided'} = (0); my $self = $class->SUPER::new($collidable);
    _init_fields($self);
        # super(...) made $self above
        $self->setCollided(0);
        $self->setCollidable(1);
        $self->{collisionHelper} = ($java::lang::Object::jloaded{'org::allbinary::game::collision::CollidableHelperFactory'} // java::lang::Object::jload('org::allbinary::game::collision::CollidableHelperFactory'))->getInstance();
    return $self;
}


sub init {
    my ($self, $sourceLayerInterface) = @_;
    return $self->SUPER::init(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayer'))) && __PACKAGE__->can('SUPER::init');
        $self->setCollided(0);
        $self->{collisionHelper}->setOwnerLayerInterface($sourceLayerInterface);
}


sub isCollision {
    my ($self, $ownerLayer, $collisionLayer) = @_;
    return $self->SUPER::isCollision(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::CollidableCompositeLayer')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::layer::CollidableCompositeLayer'))) && __PACKAGE__->can('SUPER::isCollision');
        if ($self->{collisionHelper}->isCollidable($collisionLayer)) {
            if (!java::lang::Object::jsame(do { my $jc = $ownerLayer->getGroupInterface()->[0]; $jc }, $collisionLayer->getGroupInterface()->[0])
            ) {
                return $self->SUPER::isCollision($ownerLayer, $collisionLayer);
            }
        }
        return 0;
}


# throws Exception
sub collide {
    my ($self, $ownerLayer, $collisionLayer) = @_;
    return $self->SUPER::collide(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::CollidableCompositeLayer')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::layer::CollidableCompositeLayer'))) && __PACKAGE__->can('SUPER::collide');
        $self->SUPER::collide($ownerLayer, $collisionLayer);
        $self->{collided} = 1;
}


sub isCollisionInterface {
    my ($self, $ownerLayer, $collidableInterfaceCompositeInterface) = @_;
    return $self->SUPER::isCollisionInterface(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::CollidableCompositeLayer')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::collision::CollidableInterfaceCompositeInterface'))) && __PACKAGE__->can('SUPER::isCollisionInterface');
        if ($self->{collisionHelper}->isCollidable($collidableInterfaceCompositeInterface)) {
            my $layerInterface = $collidableInterfaceCompositeInterface;
            if (!java::lang::Object::jsame(do { my $jc = $ownerLayer->getGroupInterface()->[0]; $jc }, $layerInterface->getGroupInterface()->[0])
            ) {
                if ($self->{layerCollisionUtil}->isCollision($ownerLayer, $layerInterface)) {
                    return 1;
                }
            }
        }
        return 0;
}


# throws Exception
sub collideInterface {
    my ($self, $ownerLayer, $collidableInterfaceCompositeInterface) = @_;
    return $self->SUPER::collideInterface(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::CollidableCompositeLayer')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::collision::CollidableInterfaceCompositeInterface'))) && __PACKAGE__->can('SUPER::collideInterface');
        my $ownerDamageableInterface = $ownerLayer;
        my $damageableInterface = $collidableInterfaceCompositeInterface;
        $self->{damageUtil}->process($ownerDamageableInterface, $damageableInterface);
        $self->{collided} = 1;
}


sub getCollisionTypeWith {
    my ($self, $layerInterface) = @_;
    return $self->SUPER::getCollisionTypeWith(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayer'))) && __PACKAGE__->can('SUPER::getCollisionTypeWith');
        return ($java::lang::Object::jloaded{'org::allbinary::game::collision::CollisionTypeFactory'} // java::lang::Object::jload('org::allbinary::game::collision::CollisionTypeFactory'))->getInstance()->{COLLISION};
}


sub isCollided {
    my ($self) = @_;
    return $self->SUPER::isCollided(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isCollided');
        return $self->{collided};
}


sub setCollided {
    my ($self, $collided) = @_;
    return $self->SUPER::setCollided(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setCollided');
        $self->{collided} = $collided;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::game::collision::CollidableHelperFactory ();
# lazy: use org::allbinary::game::collision::CollidableInterfaceCompositeInterface ();
# lazy: use org::allbinary::game::collision::CollisionHelper ();
# lazy: use org::allbinary::game::collision::CollisionType ();
# lazy: use org::allbinary::game::collision::CollisionTypeFactory ();
# lazy: use org::allbinary::game::combat::damage::DamageableInterface ();
# lazy: use org::allbinary::game::layer::CollidableCompositeLayer ();
use org::allbinary::game::layer::special::CollidableDestroyableDamageableBehavior ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();
# lazy: use org::allbinary::logic::NullUtil ();

1;

