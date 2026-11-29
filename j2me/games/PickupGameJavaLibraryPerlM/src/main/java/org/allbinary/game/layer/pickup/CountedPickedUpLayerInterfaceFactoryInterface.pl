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
package org::allbinary::game::layer::pickup::CountedPickedUpLayerInterfaceFactoryInterface;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::layer::pickup::PickedUpLayerInterfaceFactoryInterface','org::allbinary::layer::LayerInterfaceFactoryInterface';



sub getId {
    my ($self) = @_;
    return $self->SUPER::getId(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getId');
    die "abstract method getId";
}


sub getTotal {
    my ($self) = @_;
    return $self->SUPER::getTotal(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTotal');
    die "abstract method getTotal";
}

use org::allbinary::layer::LayerInterfaceFactoryInterface ();
use org::allbinary::game::layer::pickup::PickedUpLayerInterfaceFactoryInterface ();

1;

