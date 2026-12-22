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
package org::allbinary::business::user::commerce::money::payment::gateway::modules::gateway::PaymentGatewayDomNodeFactoryInterface;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';



sub getInstance {
    my ($self, $paymentGatewayInterface) = @_;
    die "abstract method getInstance";
}

# lazy: use org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayInterface ();
# lazy: use org::allbinary::data::tree::dom::DomNodeInterface ();

1;

