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
package org::allbinary::business::context::modules::storefront::statistics::inventory::StoreFrontInventoryStatisticsInterface;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::data::tables::TableMappingInterface';



sub getNumber {
    my ($self) = @_;
    return $self->SUPER::getNumber(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getNumber');
    die "abstract method getNumber";
}


sub getTotal {
    my ($self) = @_;
    return $self->SUPER::getTotal(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTotal');
    die "abstract method getTotal";
}

# lazy: use org::allbinary::business::user::commerce::money::Money ();
use org::allbinary::data::tables::TableMappingInterface ();

1;

