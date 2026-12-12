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

# Java interface
package org::allbinary::game::collision::CollidableInterface;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::layer::NamedInterface';



# throws Exception
sub isCollidable {
    my ($self, $ownerLayer) = @_;
    return $self->SUPER::isCollidable(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::CollidableCompositeLayer'))) && __PACKAGE__->can('SUPER::isCollidable');
    die "abstract method isCollidable";
}


# throws Exception
sub isCollision {
    my ($self, $ownerLayer, $collidableInterfaceCompositeInterface) = @_;
    return $self->SUPER::isCollision(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::CollidableCompositeLayer')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::layer::CollidableCompositeLayer'))) && __PACKAGE__->can('SUPER::isCollision');
    die "abstract method isCollision";
}


# throws Exception
sub collide {
    my ($self, $ownerLayer, $collidableInterfaceCompositeInterface) = @_;
    return $self->SUPER::collide(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::CollidableCompositeLayer')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::layer::CollidableCompositeLayer'))) && __PACKAGE__->can('SUPER::collide');
    die "abstract method collide";
}


sub getCollisionTypeWith {
    my ($self, $layerInterface) = @_;
    return $self->SUPER::getCollisionTypeWith(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayer'))) && __PACKAGE__->can('SUPER::getCollisionTypeWith');
    die "abstract method getCollisionTypeWith";
}

# lazy: use org::allbinary::game::layer::CollidableCompositeLayer ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();
use org::allbinary::layer::NamedInterface ();

1;

