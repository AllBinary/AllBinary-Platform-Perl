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

package org::allbinary::business::user::commerce::money::payment::types::PaymentType;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{basicPaymentType} = undef unless exists $self->{basicPaymentType};
    $self->{paymentTransactionInterfaceFactoryInterface} = undef unless exists $self->{paymentTransactionInterfaceFactoryInterface};
    $self->{paymentProcessorInterfaceFactoryInterface} = undef unless exists $self->{paymentProcessorInterfaceFactoryInterface};
}

sub new {
    my ($class, @arguments) = @_;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    return _new3($class, @arguments) if scalar(@arguments) == 3;
    die "No constructor of PaymentType takes " . scalar(@arguments) . " arguments";
}


sub _new1 {
    my ($class, $basicPaymentType) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{basicPaymentType} = $basicPaymentType;
        $self->{paymentTransactionInterfaceFactoryInterface} = undef;
        $self->{paymentProcessorInterfaceFactoryInterface} = undef;
        ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::payment::types::PaymentTypeUtil'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::payment::types::PaymentTypeUtil'))->getInstance()->add($self);
    return $self;
}


sub _new3 {
    my ($class, $basicPaymentType, $paymentTransactionInterfaceFactoryInterface, $paymentProcessorInterfaceFactoryInterface) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{basicPaymentType} = $basicPaymentType;
        $self->{paymentTransactionInterfaceFactoryInterface} = $paymentTransactionInterfaceFactoryInterface;
        $self->{paymentProcessorInterfaceFactoryInterface} = $paymentProcessorInterfaceFactoryInterface;
        ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::payment::types::PaymentTypeUtil'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::payment::types::PaymentTypeUtil'))->getInstance()->add($self);
    return $self;
}


# throws Exception
sub getPaymentTransactionInterfaceFactoryInterface {
    my ($self) = @_;
        if (!defined($self->{paymentTransactionInterfaceFactoryInterface})) {
            die java::lang::Throwable::jnew('java::lang::Exception', "PaymentTransactionInterfaceFactoryInterface is Null");
        }
        return $self->{paymentTransactionInterfaceFactoryInterface};
}


# throws Exception
sub getPaymentProcessorInterfaceFactoryInterface {
    my ($self) = @_;
        if (!defined($self->{paymentProcessorInterfaceFactoryInterface})) {
            die java::lang::Throwable::jnew('java::lang::Exception', "PaymentProcessorInterfaceFactoryInterface is Null");
        }
        return $self->{paymentProcessorInterfaceFactoryInterface};
}


sub toVector {
    my ($self) = @_;
        my $vector = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        $vector->addAllList($self->getBasicPaymentType()->toVector());
        if (defined($self->{paymentTransactionInterfaceFactoryInterface})) {
            $vector->add(ref($self->{paymentTransactionInterfaceFactoryInterface}));
        }
        if (defined($self->{paymentProcessorInterfaceFactoryInterface})) {
            $vector->add(ref($self->{paymentProcessorInterfaceFactoryInterface}));
        }
        return $vector;
}


sub toHashMap {
    my ($self) = @_;
        my $hashMap = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
        $hashMap->putAll($self->getBasicPaymentType()->toHashMap());
        if (defined($self->{paymentTransactionInterfaceFactoryInterface})) {
            $hashMap->put(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE'))), ref($self->{paymentTransactionInterfaceFactoryInterface}));
        }
        if (defined($self->{paymentProcessorInterfaceFactoryInterface})) {
            $hashMap->put(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::PAYMENTPROCESSORINTERFACEFACTORYINTERFACE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'PAYMENTPROCESSORINTERFACEFACTORYINTERFACE'))), ref($self->{paymentProcessorInterfaceFactoryInterface}));
        }
        return $hashMap;
}


sub getBasicPaymentType {
    my ($self) = @_;
        return $self->{basicPaymentType};
}

use java::lang::Object ();
use java::util::HashMap ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
use org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData ();
# lazy: use org::allbinary::business::user::commerce::money::payment::gateway::processor::PaymentProcessorInterfaceFactoryInterface ();
# lazy: use org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionInterfaceFactoryInterface ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::business::user::commerce::money::payment::types::PaymentTypeUtil ();

1;

