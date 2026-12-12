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

package org::allbinary::game::collision::CollidableAlwaysPickupNeverCollideBehavior;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::collision::CollidableNeverCollideBehavior';



sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new(1);
        # super(...) made $self above
    return $self;
}


sub getCollisionTypeWith {
    my ($self, $layerInterface) = @_;
    return $self->SUPER::getCollisionTypeWith(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayer'))) && __PACKAGE__->can('SUPER::getCollisionTypeWith');
        return ($java::lang::Object::jloaded{'org::allbinary::game::collision::CollisionTypeFactory'} // java::lang::Object::jload('org::allbinary::game::collision::CollisionTypeFactory'))->getInstance()->{PICKUP};
}

use java::lang::Object ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();
use org::allbinary::game::collision::CollidableNeverCollideBehavior ();
# lazy: use org::allbinary::game::collision::CollisionTypeFactory ();

1;

