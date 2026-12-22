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
package org::allbinary::business::user::commerce::shipping::modules::ShippingInterface;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';



sub getCost {
    my ($self, $order) = @_;
    die "abstract method getCost";
}


sub getName {
    my ($self) = @_;
    die "abstract method getName";
}


sub getDescription {
    my ($self) = @_;
    die "abstract method getDescription";
}

# lazy: use org::allbinary::business::user::commerce::inventory::order::OrderInterface ();
# lazy: use org::allbinary::business::user::commerce::money::Money ();

1;

