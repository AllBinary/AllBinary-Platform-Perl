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

package org::allbinary::business::user::commerce::money::payment::gateway::processor::PaymentProcessorInterfaceFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::business::user::commerce::money::payment::gateway::processor::PaymentProcessorInterfaceFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = 'org::allbinary::logic::communication::log::LogUtil'->getInstance();
}


sub getInstance_j0 {
    my ($class) = @_;
        return $org::allbinary::business::user::commerce::money::payment::gateway::processor::PaymentProcessorInterfaceFactory::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
    return $self;
}


# throws Exception
sub getInstance_j1 {
    my ($self, $transformInfoInterface) = @_;
        try {
            my $paymentTransactionInterface = 'org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionInterfaceRequestFactory'->getInstance()->getInstance($transformInfoInterface);
            my $gatewayName = $paymentTransactionInterface->getOrderHistory()->getPaymentMethod();
            if (!('org::allbinary::logic::string::StringValidationUtil'->getInstance()->isEmpty($gatewayName))) {
                my $paymentType = 'org::allbinary::business::user::commerce::money::payment::types::PaymentTypeUtil'->getInstance()->get($gatewayName);
                my $paymentProcessorInterfaceFactoryInterface = $paymentType->getPaymentProcessorInterfaceFactoryInterface();
                return $paymentProcessorInterfaceFactoryInterface->getInstance($transformInfoInterface, $paymentTransactionInterface);
            }
            die ("Error Getting PaymentProcessorInterface");
        } catch ($e) {
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'->getInstance()->{PAYMENTERROR})) {
                my $commonStrings = 'org::allbinary::string::CommonStrings'->getInstance();
                $self->{logUtil}->put($commonStrings->{EXCEPTION}, $self, $commonStrings->{GET_INSTANCE}, $e);
            }
            die $e;
        }
}

sub getInstance {
    my ($invocant, @arguments) = @_;
    return getInstance_j0($invocant, @arguments) if scalar(@arguments) == 0;
    return getInstance_j1($invocant, @arguments) if scalar(@arguments) == 1;
    die "No method getInstance takes " . scalar(@arguments) . " arguments";
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionInterface ();
use org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionInterfaceRequestFactory ();
use org::allbinary::business::user::commerce::money::payment::types::PaymentType ();
use org::allbinary::business::user::commerce::money::payment::types::PaymentTypeUtil ();
use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::logic::string::StringValidationUtil ();
use org::allbinary::logic::visual::transform::info::TransformInfoInterface ();
use org::allbinary::string::CommonStrings ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();

1;

