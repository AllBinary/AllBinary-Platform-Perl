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

package org::allbinary::game::ag::layer::pickup::health::HealLayerCircularStaticPool;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::layer::AllBinaryLayerCircularPool';



sub new {
    my ($class, $allbinaryLayerFactoryInterface, $total) = @_;
    my $self = $class->SUPER::new();
        $self->SUPER::initAllBinaryLayerCircularPool($allbinaryLayerFactoryInterface, $total);
    return $self;
}


# throws Exception
sub visit {
    my ($self, $sourceLayerInterface) = @_;
    return $self->SUPER::visit(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayer'))) && __PACKAGE__->can('SUPER::visit');
        my $healLayer = $self->getNextInstance();
        my $healthInterfaceCompositeInterface = $sourceLayerInterface;
        my $healthInterface = $healthInterfaceCompositeInterface->getHealthInterface();
        $healLayer->visit($healthInterface);
}

use java::lang::Object ();
# lazy: use org::allbinary::game::health::HealthInterface ();
# lazy: use org::allbinary::game::health::HealthInterfaceCompositeInterface ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();
use org::allbinary::layer::AllBinaryLayerCircularPool ();
# lazy: use org::allbinary::layer::AllBinaryLayerFactoryInterface ();

1;

