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
package org::allbinary::data::tables::user::commerce::money::payment::transaction::TransactionResultEntityInterface;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::data::tables::BasicDataTableInterface';



sub getTransactionResultInterface {
    my ($self, $orderNumber) = @_;
    return $self->SUPER::getTransactionResultInterface(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getTransactionResultInterface');
    die "abstract method getTransactionResultInterface";
}


sub remove {
    my ($self, $userName, $orderNumber) = @_;
    return $self->SUPER::remove(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::remove');
    die "abstract method remove";
}


sub add {
    my ($self, $userName, $orderNumber, $resultInterface) = @_;
    return $self->SUPER::add(@_[1..$#_]) if (@_ != 4 || (defined($_[3]) && !UNIVERSAL::isa($_[3], 'org::allbinary::business::user::commerce::money::payment::gateway::transaction::TransactionResultInterface'))) && __PACKAGE__->can('SUPER::add');
    die "abstract method add";
}

# lazy: use org::allbinary::business::user::commerce::money::payment::gateway::transaction::TransactionResultInterface ();
use org::allbinary::data::tables::BasicDataTableInterface ();

1;

