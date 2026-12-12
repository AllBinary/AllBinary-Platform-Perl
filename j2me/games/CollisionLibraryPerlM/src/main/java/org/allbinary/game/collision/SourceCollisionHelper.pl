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

package org::allbinary::game::collision::SourceCollisionHelper;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::collision::CollisionHelper';



sub new {
    my ($class, $layerInterface) = @_;
    my $self = $class->SUPER::new($layerInterface);
        # super(...) made $self above
    return $self;
}


sub isCollidable {
    my ($self, $layerInterface) = @_;
    return $self->SUPER::isCollidable(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::CollidableCompositeLayer'))) && __PACKAGE__->can('SUPER::isCollidable');
        if (!java::lang::Object::jsame($self->{sourceLayerInterface}, $layerInterface)
            ) {
            return 1;
        }
        return 0;
}

use java::lang::Object ();
# lazy: use org::allbinary::game::layer::CollidableCompositeLayer ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();
use org::allbinary::game::collision::CollisionHelper ();

1;

