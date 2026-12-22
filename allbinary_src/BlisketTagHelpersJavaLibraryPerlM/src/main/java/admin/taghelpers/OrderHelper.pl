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

package admin::taghelpers::OrderHelper;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'admin::taghelpers::TagHelper';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{weblisketSession} = undef unless exists $self->{weblisketSession};
    $self->{storeFrontInterface} = undef unless exists $self->{storeFrontInterface};
    $self->{propertiesHashMap} = undef unless exists $self->{propertiesHashMap};
    $self->{pageContext} = undef unless exists $self->{pageContext};
    $self->{request} = undef unless exists $self->{request};
}


sub new {
    my ($class, $propertiesHashMap, $pageContext) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{propertiesHashMap} = $propertiesHashMap;
        $self->{pageContext} = $pageContext;
        $self->{request} = $pageContext->getRequest();
        my $storeName = $propertiesHashMap->get(($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::StoreFrontData'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::StoreFrontData'))->getInstance()->{NAME});
        if (!(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance()->isEmpty($storeName))) {
            $self->{storeFrontInterface} = ($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::StoreFrontFactory'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::StoreFrontFactory'))->getInstance($storeName);
        }
        $self->{weblisketSession} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::request::session::WeblisketSession'} // java::lang::Object::jload('org::allbinary::logic::communication::http::request::session::WeblisketSession'))->new($self->{propertiesHashMap}, $self->{pageContext});
    return $self;
}


sub setPaymentGateway {
    my ($self) = @_;
    return $self->SUPER::setPaymentGateway(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::setPaymentGateway');
        try {
            my $paymentGatewayBoolean = 0;
            my $orderInterface = $self->{weblisketSession}->getOrder();
            my $requestPaymentGateway = $self->{request}->getParameter(java::lang::Object::jstring(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData::NAME // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData', 'NAME'))));
            if (!(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance()->isEmpty($requestPaymentGateway))) {
                $self->{weblisketSession}->setPaymentMethod($requestPaymentGateway);
                $orderInterface->setPaymentMethod($requestPaymentGateway);
                $paymentGatewayBoolean = 1;
            }
            my $paymentGatewayEntityInterface = ($java::lang::Object::jloaded{'org::allbinary::data::tables::user::commerce::money::payment::gateway::PaymentGatewayEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::user::commerce::money::payment::gateway::PaymentGatewayEntityFactory'))->getInstance();
            my $paymentTypeVector = $paymentGatewayEntityInterface->findPaymentTypeVectorByStore($self->{weblisketSession}->getStoreName());
            if ($paymentTypeVector->size() == 1) {
                my $paymentType = $paymentTypeVector->get(0);
                my $paymentGatewayInterface = $paymentGatewayEntityInterface->getPaymentGatewayInterface($self->{weblisketSession}->getStoreName(), $paymentType);
                my $paymentGateway = $paymentGatewayInterface->getName();
                $self->{weblisketSession}->setPaymentMethod($paymentGateway);
                $orderInterface->setPaymentMethod($paymentGateway);
                $paymentGatewayBoolean = 1;
            }
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGS})) {
                my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
                $stringBuffer->append("Successfully set PaymentGateway Order: ");
                $stringBuffer->append($orderInterface->getId());
                $stringBuffer->append(" to: ");
                $stringBuffer->append($orderInterface->getPaymentMethod());
                $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "setPaymentGateway()");
            }
            return $paymentGatewayBoolean;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGSERROR})) {
                my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
                $stringBuffer->append("Failed to set PaymentGateway for Order: ");
                try {
                    my $orderInterface = $self->{weblisketSession}->getOrder();
                    if (defined($orderInterface)) {
                        $stringBuffer->append($orderInterface->getId());
                        $stringBuffer->append(" to: ");
                        $stringBuffer->append($orderInterface->getPaymentMethod());
                    }
                } catch ($jexception) {
                    $jexception = java::lang::Throwable::jwrap($jexception);
                    if ($jexception->isa('java::lang::Exception')) { my $ex = $jexception;
                    $stringBuffer->append(" Exception Getting");
                    } else { die $jexception; }
            }
                $self->{logUtil}->put(java::lang::Object::jstring($stringBuffer), $self, "setPaymentGateway()", $e);
            }
            return 0;
            } else { die $jexception; }}
}


sub process {
    my ($self) = @_;
    return $self->SUPER::process(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::process');
        try {
            my $order = $self->{weblisketSession}->getOrder();
            $order->setStoreName($self->{storeFrontInterface}->getName());
            my $result = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::inventory::order::OrderProcessorUtil'} // java::lang::Object::jload('org::allbinary::business::user::commerce::inventory::order::OrderProcessorUtil'))->getInstance()->process($self->{weblisketSession}->getUserName(), $order);
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGS})) {
                $self->{logUtil}->putF("Successfully Processed Order: " . ($result // 'null'), $self, "processOrder()");
            }
            return $result;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            $stringBuffer->append("Failed to Process Order: ");
            try {
                $stringBuffer->append($self->{weblisketSession}->getOrder()->getId());
            } catch ($jexception) {
                $jexception = java::lang::Throwable::jwrap($jexception);
                if ($jexception->isa('java::lang::Exception')) { my $ex = $jexception;
                $stringBuffer->append(" Exception Getting Id");
                } else { die $jexception; }
        }
            my $error = java::lang::Object::jstring($stringBuffer);
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGSERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{PROCESS}, $e);
            }
            return $error;
            } else { die $jexception; }}
}

use java::lang::Object ();
use java::util::HashMap ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# use javax::servlet::http::HttpServletRequest ();
# use javax::servlet::jsp::PageContext ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontData ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontFactory ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontInterface ();
# lazy: use org::allbinary::business::user::commerce::inventory::order::Order ();
# lazy: use org::allbinary::business::user::commerce::inventory::order::OrderInterface ();
# lazy: use org::allbinary::business::user::commerce::inventory::order::OrderProcessorUtil ();
use org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData ();
# lazy: use org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayInterface ();
# lazy: use org::allbinary::business::user::commerce::money::payment::types::BasicPaymentType ();
# lazy: use org::allbinary::data::tables::user::commerce::money::payment::gateway::PaymentGatewayEntity ();
# lazy: use org::allbinary::data::tables::user::commerce::money::payment::gateway::PaymentGatewayEntityFactory ();
# lazy: use org::allbinary::logic::communication::http::request::session::WeblisketSession ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringValidationUtil ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use admin::taghelpers::TagHelper ();

1;

