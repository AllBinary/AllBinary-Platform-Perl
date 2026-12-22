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
package org::allbinary::data::tables::user::commerce::money::payment::gateway::PaymentGatewayEntityInterface;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::data::tables::BasicDataTableInterface';



sub getPaymentGatewayInterface {
    my ($self, $storeName, $paymentType) = @_;
    return $self->SUPER::getPaymentGatewayInterface(@_[1..$#_]) if (@_ != 3 || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::business::user::commerce::money::payment::types::BasicPaymentType'))) && __PACKAGE__->can('SUPER::getPaymentGatewayInterface');
    die "abstract method getPaymentGatewayInterface";
}


sub findPaymentTypeVectorByStore {
    my ($self, $storeName) = @_;
    return $self->SUPER::findPaymentTypeVectorByStore(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::findPaymentTypeVectorByStore');
    die "abstract method findPaymentTypeVectorByStore";
}


sub remove {
    my ($self, $storeName, $paymentType) = @_;
    return $self->SUPER::remove(@_[1..$#_]) if (@_ != 3 || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::business::user::commerce::money::payment::types::BasicPaymentType'))) && __PACKAGE__->can('SUPER::remove');
    die "abstract method remove";
}


sub add {
    my ($self, $paymentGatewayInterface) = @_;
    return $self->SUPER::add(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayInterface'))) && __PACKAGE__->can('SUPER::add');
    die "abstract method add";
}


sub update {
    my ($self, $paymentGatewayInterface) = @_;
    return $self->SUPER::update(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayInterface'))) && __PACKAGE__->can('SUPER::update');
    die "abstract method update";
}

# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayInterface ();
# lazy: use org::allbinary::business::user::commerce::money::payment::types::BasicPaymentType ();
use org::allbinary::data::tables::BasicDataTableInterface ();

1;

