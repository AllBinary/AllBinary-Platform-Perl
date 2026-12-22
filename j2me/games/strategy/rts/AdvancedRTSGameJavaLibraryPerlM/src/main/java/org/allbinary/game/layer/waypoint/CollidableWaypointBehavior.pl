# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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

package org::allbinary::game::layer::waypoint::CollidableWaypointBehavior;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::layer::CollidableRTSBehavior';



sub new {
    my ($class, $collidable) = @_;
    my $self = $class->SUPER::new($collidable);
        # super(...) made $self above
    return $self;
}


sub isCollision {
    my ($self, $ownerLayer, $collisionLayer) = @_;
    return $self->SUPER::isCollision(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::CollidableCompositeLayer')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::layer::CollidableCompositeLayer'))) && __PACKAGE__->can('SUPER::isCollision');
        return 0;
}


# throws Exception
sub collide {
    my ($self, $ownerLayer, $collisionLayer) = @_;
    return $self->SUPER::collide(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::CollidableCompositeLayer')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::layer::CollidableCompositeLayer'))) && __PACKAGE__->can('SUPER::collide');
}


sub isCollisionInterface {
    my ($self, $ownerLayer, $collidableInterface) = @_;
    return $self->SUPER::isCollisionInterface(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::CollidableCompositeLayer')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::collision::CollidableInterfaceCompositeInterface'))) && __PACKAGE__->can('SUPER::isCollisionInterface');
        return 0;
}


# throws Exception
sub collideInterface {
    my ($self, $ownerLayer, $collidableInterface) = @_;
    return $self->SUPER::collideInterface(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::CollidableCompositeLayer')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::collision::CollidableInterfaceCompositeInterface'))) && __PACKAGE__->can('SUPER::collideInterface');
}

use java::lang::Object ();
# lazy: use org::allbinary::game::layer::CollidableCompositeLayer ();
use org::allbinary::game::layer::CollidableRTSBehavior ();
# lazy: use org::allbinary::game::collision::CollidableInterfaceCompositeInterface ();

1;

