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
package org::allbinary::layer::LayerProcessorInterface;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::layer::BasicLayerProcessorInterface';



sub getLayerManager {
    my ($self) = @_;
    return $self->SUPER::getLayerManager(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getLayerManager');
    die "abstract method getLayerManager";
}


# throws Exception
sub processAt {
    my ($self, $allBinaryLayerManager, $layerInterface, $index) = @_;
    return $self->SUPER::processAt(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::processAt');
    die "abstract method processAt";
}


# throws Exception
sub isProcessorLayer {
    my ($self, $layerInterface) = @_;
    return $self->SUPER::isProcessorLayer(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::isProcessorLayer');
    die "abstract method isProcessorLayer";
}

use org::allbinary::layer::BasicLayerProcessorInterface ();

1;

