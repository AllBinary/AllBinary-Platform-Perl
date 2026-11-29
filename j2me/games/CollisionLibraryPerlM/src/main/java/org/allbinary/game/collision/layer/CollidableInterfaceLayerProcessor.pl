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

package org::allbinary::game::collision::layer::CollidableInterfaceLayerProcessor;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::layer::LayerProcessor';



sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new('org::allbinary::game::collision::layer::CollidableInterfaceLayerManager'->new());
        # super(...) made $self above
    return $self;
}


# throws Exception
sub processAt {
    my ($self, $allBinaryLayerManager, $layerInterface, $index) = @_;
    return $self->SUPER::processAt(@_[1..$#_]) if (@_ != 4 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayerManager')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::layer::AllBinaryLayer'))) && __PACKAGE__->can('SUPER::processAt');
        my $collidableInterfaceCompositeInterface = $layerInterface;
        if ($collidableInterfaceCompositeInterface->getCollidableInferface()->isCollidable($collidableInterfaceCompositeInterface)) {
            'org::allbinary::game::collision::layer::AllBinaryCollisionManager'->getInstance()->process($self->getLayerManager(), $collidableInterfaceCompositeInterface, $index);
        }
}


sub isProcessorLayer {
    my ($self, $layerInterface) = @_;
    return $self->SUPER::isProcessorLayer(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayer'))) && __PACKAGE__->can('SUPER::isProcessorLayer');
        if ($layerInterface->implmentsCollidableInterface()) {
            return 1;
        } else {
            return 0;
        }
}

use java::lang::Object ();
use org::allbinary::game::collision::CollidableInterfaceCompositeInterface ();
use org::allbinary::game::layer::CollidableCompositeLayer ();
use org::allbinary::layer::AllBinaryLayer ();
use org::allbinary::layer::AllBinaryLayerManager ();
use org::allbinary::layer::LayerProcessor ();
use org::allbinary::game::collision::layer::CollidableInterfaceLayerManager ();
use org::allbinary::game::collision::layer::AllBinaryCollisionManager ();

1;

