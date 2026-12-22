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
package org::allbinary::business::user::commerce::money::payment::gateway::processor::PaymentProcessorInterfaceFactoryInterface;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';



# throws Exception
sub getInstance {
    my ($self, $transformInfoInterface, $paymentTransactionInterface) = @_;
    die "abstract method getInstance";
}

# lazy: use org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionInterface ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoInterface ();

1;

