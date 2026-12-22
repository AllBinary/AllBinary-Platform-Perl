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

package org::allbinary::data::tables::user::commerce::inventory::order::OrderHistoryEntity;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::communication::sql::AbSqlBean','org::allbinary::data::tables::user::commerce::inventory::order::OrderHistoryEntityInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{tableName} = "orderhistory";
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new(($java::lang::Object::jloaded{'org::allbinary::business::init::db::HistoryDbInitInfo'} // java::lang::Object::jload('org::allbinary::business::init::db::HistoryDbInitInfo'))->new());
    _init_fields($self);
        # super(...) made $self above
        $self->setTableName($self->{tableName});
    return $self;
}


sub insert_j2 {
    my ($self, $userName, $order) = @_;
        my $vector = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        try {
            my $paymentInterface = ($java::lang::Object::jloaded{'org::allbinary::data::tables::user::commerce::money::payment::PaymentEntity'} // java::lang::Object::jload('org::allbinary::data::tables::user::commerce::money::payment::PaymentEntity'))->new()->getDefault($userName);
            my $billingAddress = ($java::lang::Object::jloaded{'org::allbinary::data::tables::user::address::billing::BillingAddressesEntity'} // java::lang::Object::jload('org::allbinary::data::tables::user::address::billing::BillingAddressesEntity'))->new($userName)->getDefault();
            my $shippingAddress = ($java::lang::Object::jloaded{'org::allbinary::data::tables::user::address::shipping::ShippingAddressesEntity'} // java::lang::Object::jload('org::allbinary::data::tables::user::address::shipping::ShippingAddressesEntity'))->new($userName)->getDefault();
            my $abeClientInformation = ($java::lang::Object::jloaded{'org::allbinary::logic::system::security::licensing::ServiceClientInformationInterfaceFactory'} // java::lang::Object::jload('org::allbinary::logic::system::security::licensing::ServiceClientInformationInterfaceFactory'))->getInstance();
            my $storeFrontInterface = ($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::StoreFrontFactory'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::StoreFrontFactory'))->getInstance($order->getStoreName());
            my $shippingInterface = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::shipping::ShippingMethods'} // java::lang::Object::jload('org::allbinary::business::user::commerce::shipping::ShippingMethods'))->new($abeClientInformation, $storeFrontInterface)->getShippingInterface($order->getShippingMethod());
            my $shippingCost = $shippingInterface->getCost($order);
            my $basketInterface = $order->getBasket();
            my $subTotal = $basketInterface->getSubTotal();
            my $taxRate = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::tax::TaxFactory'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::tax::TaxFactory'))->getInstance()->getInstance($abeClientInformation, $storeFrontInterface)->getTaxRate($shippingAddress, $storeFrontInterface);
            my $tax = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::Money'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::Money'))->new();
            my $total = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::Money'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::Money'))->new();
            $total->add(java::lang::Object::jstring($shippingCost));
            $total->add(java::lang::Object::jstring($subTotal));
            $tax->add(java::lang::Object::jstring($total));
            $tax->multiply($taxRate);
            $total->add(java::lang::Object::jstring($tax));
            my $empty = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
            $vector->add(($java::lang::Object::jloaded{'org::allbinary::data::generator::OrderHistoryIdGenerator'} // java::lang::Object::jload('org::allbinary::data::generator::OrderHistoryIdGenerator'))->new()->getNext());
            my $ZERO = ($java::lang::Object::jloaded{'org::allbinary::data::tables::TableDataFactory'} // java::lang::Object::jload('org::allbinary::data::tables::TableDataFactory'))->getInstance()->{ZERO_STRING};
            $vector->add($order->getId());
            $vector->add($userName);
            $vector->add($order->getStoreName());
            my $calendar = 'java::util::Calendar'->getInstance();
            my $time = ("" . java::lang::Object::jstring($calendar->getTimeInMillis()));
            $vector->add($ZERO);
            $vector->add($time);
            $vector->add($ZERO);
            $vector->add($ZERO);
            $vector->add(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::PREPROCESSING // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'PREPROCESSING')));
            $vector->add($order->getPaymentMethod());
            if (defined($paymentInterface)) {
                $vector->add($paymentInterface->getName());
                $vector->add($paymentInterface->getType());
                $vector->add($paymentInterface->getExpiration());
                my $random = 'java::util::Random'->new()->nextInt(($org::allbinary::logic::control::crypt::SuperCrypt::KEYMAX // java::lang::Object::jstatic('org::allbinary::logic::control::crypt::SuperCrypt', 'KEYMAX')));
                $vector->add('org::allbinary::logic::control::crypt::SuperCrypt'->new($random)->encrypt($paymentInterface->getNumber()));
                $vector->add(java::lang::Object::jstring($random));
            } else {
                $vector->add($empty);
                $vector->add($empty);
                $vector->add($empty);
                $vector->add($empty);
                $vector->add($ZERO);
            }
            if (defined($billingAddress)) {
                $vector->add($billingAddress->getName());
                $vector->add($billingAddress->getStreet());
                $vector->add($billingAddress->getCity());
                $vector->add($billingAddress->getState());
                $vector->add($billingAddress->getCode());
                $vector->add($billingAddress->getCountry());
            } else {
                $vector->add($empty);
                $vector->add($empty);
                $vector->add($empty);
                $vector->add($empty);
                $vector->add($empty);
                $vector->add($empty);
            }
            if (defined($shippingAddress)) {
                $vector->add($shippingAddress->getName());
                $vector->add($shippingAddress->getStreet());
                $vector->add($shippingAddress->getCity());
                $vector->add($shippingAddress->getState());
                $vector->add($shippingAddress->getCode());
                $vector->add($shippingAddress->getCountry());
            } else {
                $vector->add($empty);
                $vector->add($empty);
                $vector->add($empty);
                $vector->add($empty);
                $vector->add($empty);
                $vector->add($empty);
            }
            $vector->add($order->getShippingMethod());
            $vector->add(java::lang::Object::jstring($subTotal));
            $vector->add(java::lang::Object::jstring($shippingCost));
            $vector->add(java::lang::Object::jstring($tax));
            $vector->add(java::lang::Object::jstring($total));
            $vector->add($order->getSpecial());
            $vector->add($order->getUserComments());
            $vector->add($order->getUserCancelComments());
            $vector->add($order->getStoreComments());
            $vector->add($order->getStoreCancelComments());
            $self->insert($vector);
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                $self->{logUtil}->putF($self->{commonStrings}->{SUCCESS}, $self, java::lang::Object::jstatic('org::allbinary::data::tables::user::commerce::inventory::order::OrderHistoryEntity', 'INSERT'));
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                $self->{logUtil}->put("Command Failed: " . ($vector // 'null'), $self, java::lang::Object::jstatic('org::allbinary::data::tables::user::commerce::inventory::order::OrderHistoryEntity', 'INSERT'), $e);
            }
            } else { die $jexception; }}
}


sub insert_j1 {
    my ($self, $values) = @_;
        try {
            $self->SUPER::insert($values);
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                $self->{logUtil}->putF($self->{commonStrings}->{SUCCESS}, $self, java::lang::Object::jstatic('org::allbinary::data::tables::user::commerce::inventory::order::OrderHistoryEntity', 'INSERT'));
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                $self->{logUtil}->put($self->{commonStrings}->{FAILURE}, $self, java::lang::Object::jstatic('org::allbinary::data::tables::user::commerce::inventory::order::OrderHistoryEntity', 'INSERT'), $e);
            }
            } else { die $jexception; }}
}

sub insert {
    my ($invocant, @arguments) = @_;
    return insert_j2($invocant, @arguments) if scalar(@arguments) == 2;
    return insert_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return $invocant->SUPER::insert(@arguments) if __PACKAGE__->can('SUPER::insert');
    die "No method insert takes " . scalar(@arguments) . " arguments";
}


sub setStatus {
    my ($self, $orderId, $status) = @_;
    return $self->SUPER::setStatus(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::setStatus');
        try {
            my $calendar = 'java::util::Calendar'->getInstance();
            my $time = ("" . java::lang::Object::jstring($calendar->getTimeInMillis()));
            my $updateHashMap = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
            $updateHashMap->put(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::STATUS // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'STATUS')), $status);
            if (($status cmp ($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::CANCELLED // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'CANCELLED'))) == 0) {
                $updateHashMap->put(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::CANCELDATE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'CANCELDATE')), $time);
            } elsif (($status cmp ($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::SHIPPED // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'SHIPPED'))) == 0) {
                $updateHashMap->put(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::SHIPPEDDATE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'SHIPPEDDATE')), $time);
            }
            $self->SUPER::updateWhere(($org::allbinary::business::user::commerce::inventory::order::OrderData::ID // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderData', 'ID')), $orderId, $updateHashMap);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                $self->{logUtil}->put($self->{commonStrings}->{FAILURE}, $self, "setStatus", $e);
            }
            } else { die $jexception; }}
}


sub setPaymentMethod {
    my ($self, $orderId, $paymentMethod) = @_;
    return $self->SUPER::setPaymentMethod(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::setPaymentMethod');
        try {
            my $calendar = 'java::util::Calendar'->getInstance();
            my $time = ("" . java::lang::Object::jstring($calendar->getTimeInMillis()));
            my $updateHashMap = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
            $updateHashMap->put(($org::allbinary::business::user::commerce::money::payment::PaymentData::METHOD // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::PaymentData', 'METHOD')), $paymentMethod);
            $updateHashMap->put(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::TRANSDATE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'TRANSDATE')), $time);
            $self->SUPER::updateWhere(($org::allbinary::business::user::commerce::inventory::order::OrderData::ID // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderData', 'ID')), $orderId, $updateHashMap);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                $self->{logUtil}->put($self->{commonStrings}->{FAILURE}, $self, "setPaymentMethod", $e);
            }
            } else { die $jexception; }}
}


# throws Exception
sub getStoreOrders {
    my ($self, $storeFrontInterface) = @_;
    return $self->SUPER::getStoreOrders(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::business::context::modules::storefront::StoreFrontInterface'))) && __PACKAGE__->can('SUPER::getStoreOrders');
        my $orderReviewVector = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        my $whereHashMap = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
        $whereHashMap->put(($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::StoreFrontData'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::StoreFrontData'))->getInstance()->{NAME}, $storeFrontInterface->getName());
        my $orderHashMapVector = $self->SUPER::getRows($whereHashMap);
        my $size = $orderHashMapVector->size();
        for (my $i = 0; $i < $size; $i++) {
            my $orderReviewHashMap = $orderHashMapVector->get($i);
            my $orderReview = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::inventory::order::OrderHistory'} // java::lang::Object::jload('org::allbinary::business::user::commerce::inventory::order::OrderHistory'))->new(($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::inventory::basket::Basket'} // java::lang::Object::jload('org::allbinary::business::user::commerce::inventory::basket::Basket'))->new(), $orderReviewHashMap);
            $orderReviewVector->add($orderReview);
        }
        return $orderReviewVector;
}


# throws Exception
sub getOrders_j1 {
    my ($self, $userName) = @_;
        my $orderReviewVector = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        my $whereHashMap = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
        $whereHashMap->put(($org::allbinary::business::user::UserData::USERNAME // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'USERNAME')), $userName);
        my $orderHashMapVector = $self->SUPER::getRows($whereHashMap);
        my $size = $orderHashMapVector->size();
        for (my $index = 0; $index < $size; $index++) {
            my $orderReviewHashMap = $orderHashMapVector->get($index);
            my $orderReview = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::inventory::order::OrderHistory'} // java::lang::Object::jload('org::allbinary::business::user::commerce::inventory::order::OrderHistory'))->new(($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::inventory::basket::Basket'} // java::lang::Object::jload('org::allbinary::business::user::commerce::inventory::basket::Basket'))->new(), $orderReviewHashMap);
            $orderReviewVector->add($orderReview);
        }
        return $orderReviewVector;
}


# throws Exception
sub getOrders_j3 {
    my ($self, $status, $fromDate, $toDate) = @_;
        my $orderReviewVector = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        my $whereHashMap = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
        $whereHashMap->put(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::STATUS // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'STATUS')), $status);
        my $orderHashMapVector = $self->SUPER::getRowsWhereBetween($whereHashMap, ($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::ORDERDATE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'ORDERDATE')), $fromDate, $toDate);
        my $size = $orderHashMapVector->size();
        for (my $index = 0; $index < $size; $index++) {
            my $orderReviewHashMap = $orderHashMapVector->get($index);
            my $orderReview = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::inventory::order::OrderHistory'} // java::lang::Object::jload('org::allbinary::business::user::commerce::inventory::order::OrderHistory'))->new(($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::inventory::basket::Basket'} // java::lang::Object::jload('org::allbinary::business::user::commerce::inventory::basket::Basket'))->new(), $orderReviewHashMap);
            $orderReviewVector->add($orderReview);
        }
        return $orderReviewVector;
}


# throws Exception
sub getOrders_j2 {
    my ($self, $fromDate, $toDate) = @_;
        my $orderReviewVector = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        my $orderHashMapVector = $self->SUPER::getRowsWhereBetween(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::ORDERDATE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'ORDERDATE')), $fromDate, $toDate);
        my $size = $orderHashMapVector->size();
        for (my $index = 0; $index < $size; $index++) {
            my $orderReviewHashMap = $orderHashMapVector->get($index);
            my $orderReview = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::inventory::order::OrderHistory'} // java::lang::Object::jload('org::allbinary::business::user::commerce::inventory::order::OrderHistory'))->new(($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::inventory::basket::Basket'} // java::lang::Object::jload('org::allbinary::business::user::commerce::inventory::basket::Basket'))->new(), $orderReviewHashMap);
            $orderReviewVector->add($orderReview);
        }
        return $orderReviewVector;
}

sub getOrders {
    my ($invocant, @arguments) = @_;
    return getOrders_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return getOrders_j3($invocant, @arguments) if scalar(@arguments) == 3;
    return getOrders_j2($invocant, @arguments) if scalar(@arguments) == 2;
    return $invocant->SUPER::getOrders(@arguments) if __PACKAGE__->can('SUPER::getOrders');
    die "No method getOrders takes " . scalar(@arguments) . " arguments";
}


# throws Exception
sub getOrder {
    my ($self, $id) = @_;
    return $self->SUPER::getOrder(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getOrder');
        my $whereHashMap = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
        $whereHashMap->put(($org::allbinary::business::user::commerce::inventory::order::OrderData::ID // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderData', 'ID')), $id);
        my $orderReviewHashMap = $self->SUPER::getRow($whereHashMap);
        if (defined($orderReviewHashMap)) {
            my $orderHistory = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::inventory::order::OrderHistory'} // java::lang::Object::jload('org::allbinary::business::user::commerce::inventory::order::OrderHistory'))->new(($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::inventory::basket::Basket'} // java::lang::Object::jload('org::allbinary::business::user::commerce::inventory::basket::Basket'))->new(), $orderReviewHashMap);
            return $orderHistory;
        } else {
            return undef;
        }
}


sub createTableStatement {
    my ($self) = @_;
    return $self->SUPER::createTableStatement(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::createTableStatement');
        my $entryData = ($java::lang::Object::jloaded{'org::allbinary::business::entry::EntryData'} // java::lang::Object::jload('org::allbinary::business::entry::EntryData'))->getInstance();
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append("CREATE TABLE ");
        $stringBuffer->append($self->{tableName});
        $stringBuffer->append(" (");
        $stringBuffer->append($entryData->{ID});
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_BIG_INT_UNSIGNED_NOT_NULL});
        $stringBuffer->append(($org::allbinary::business::user::commerce::inventory::order::OrderData::ID // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderData', 'ID')));
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_BIG_INT_UNSIGNED_NOT_NULL});
        $stringBuffer->append(($org::allbinary::business::user::UserData::USERNAME // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'USERNAME')));
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::StoreFrontData'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::StoreFrontData'))->getInstance()->{NAME});
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::SHIPPEDDATE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'SHIPPEDDATE')));
        $stringBuffer->append(" BIGINT(19) UNSIGNED ,");
        $stringBuffer->append(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::ORDERDATE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'ORDERDATE')));
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_BIG_INT_UNSIGNED_NOT_NULL});
        $stringBuffer->append(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::TRANSDATE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'TRANSDATE')));
        $stringBuffer->append(" BIGINT(19) UNSIGNED ,");
        $stringBuffer->append(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::CANCELDATE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'CANCELDATE')));
        $stringBuffer->append(" BIGINT(19) UNSIGNED ,");
        $stringBuffer->append(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::STATUS // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'STATUS')));
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append(($org::allbinary::business::user::commerce::money::payment::PaymentData::METHOD // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::PaymentData', 'METHOD')));
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append(($org::allbinary::business::user::commerce::money::payment::PaymentData::NAME // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::PaymentData', 'NAME')));
        $stringBuffer->append(" VARCHAR(255) ,");
        $stringBuffer->append(($org::allbinary::business::user::commerce::money::payment::PaymentData::TYPE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::PaymentData', 'TYPE')));
        $stringBuffer->append(" VARCHAR(255) ,");
        $stringBuffer->append(($org::allbinary::business::user::commerce::money::payment::PaymentData::EXPIRATION // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::PaymentData', 'EXPIRATION')));
        $stringBuffer->append(" VARCHAR(255) ,");
        $stringBuffer->append(($org::allbinary::business::user::commerce::money::payment::PaymentData::NUMBER // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::PaymentData', 'NUMBER')));
        $stringBuffer->append(" VARCHAR(255) ,");
        $stringBuffer->append($entryData->{ENCRYPTION});
        $stringBuffer->append(" BIGINT(19) UNSIGNED ,");
        $stringBuffer->append(($org::allbinary::business::user::address::BillingAddressData::NAME // java::lang::Object::jstatic('org::allbinary::business::user::address::BillingAddressData', 'NAME')));
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append(($org::allbinary::business::user::address::BillingAddressData::STREET // java::lang::Object::jstatic('org::allbinary::business::user::address::BillingAddressData', 'STREET')));
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append(($org::allbinary::business::user::address::BillingAddressData::CITY // java::lang::Object::jstatic('org::allbinary::business::user::address::BillingAddressData', 'CITY')));
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append(($org::allbinary::business::user::address::BillingAddressData::STATE // java::lang::Object::jstatic('org::allbinary::business::user::address::BillingAddressData', 'STATE')));
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append(($org::allbinary::business::user::address::BillingAddressData::CODE // java::lang::Object::jstatic('org::allbinary::business::user::address::BillingAddressData', 'CODE')));
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append(($org::allbinary::business::user::address::BillingAddressData::COUNTRY // java::lang::Object::jstatic('org::allbinary::business::user::address::BillingAddressData', 'COUNTRY')));
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append(($org::allbinary::business::user::address::ShippingAddressData::NAME // java::lang::Object::jstatic('org::allbinary::business::user::address::ShippingAddressData', 'NAME')));
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append(($org::allbinary::business::user::address::ShippingAddressData::STREET // java::lang::Object::jstatic('org::allbinary::business::user::address::ShippingAddressData', 'STREET')));
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append(($org::allbinary::business::user::address::ShippingAddressData::CITY // java::lang::Object::jstatic('org::allbinary::business::user::address::ShippingAddressData', 'CITY')));
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append(($org::allbinary::business::user::address::ShippingAddressData::STATE // java::lang::Object::jstatic('org::allbinary::business::user::address::ShippingAddressData', 'STATE')));
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append(($org::allbinary::business::user::address::ShippingAddressData::CODE // java::lang::Object::jstatic('org::allbinary::business::user::address::ShippingAddressData', 'CODE')));
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append(($org::allbinary::business::user::address::ShippingAddressData::COUNTRY // java::lang::Object::jstatic('org::allbinary::business::user::address::ShippingAddressData', 'COUNTRY')));
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append(($org::allbinary::business::user::commerce::shipping::ShippingMethodData::NAME // java::lang::Object::jstatic('org::allbinary::business::user::commerce::shipping::ShippingMethodData', 'NAME')));
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::SUBTOTAL // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'SUBTOTAL')));
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::SHIPPINGCOST // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'SHIPPINGCOST')));
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::TAX // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'TAX')));
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::TOTAL // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'TOTAL')));
        $stringBuffer->append($self->{sqlTypeStrings}->{MAX_CHAR_COLUMN_NOT_NULL});
        $stringBuffer->append($entryData->{SPECIAL});
        $stringBuffer->append(" VARCHAR(255) ,");
        $stringBuffer->append(($org::allbinary::business::user::commerce::inventory::order::OrderData::CUSTOMERCOMMENT // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderData', 'CUSTOMERCOMMENT')));
        $stringBuffer->append($self->{sqlTypeStrings}->{BLOB_NOT_NULL});
        $stringBuffer->append(($org::allbinary::business::user::commerce::inventory::order::OrderData::CUSTOMERCANCELCOMMENT // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderData', 'CUSTOMERCANCELCOMMENT')));
        $stringBuffer->append($self->{sqlTypeStrings}->{BLOB_NOT_NULL});
        $stringBuffer->append(($org::allbinary::business::user::commerce::inventory::order::OrderData::STORECOMMENT // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderData', 'STORECOMMENT')));
        $stringBuffer->append($self->{sqlTypeStrings}->{BLOB_NOT_NULL});
        $stringBuffer->append(($org::allbinary::business::user::commerce::inventory::order::OrderData::STORECANCELCOMMENT // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderData', 'STORECANCELCOMMENT')));
        $stringBuffer->append($self->{sqlTypeStrings}->{BLOB_NOT_NULL});
        $stringBuffer->append("PRIMARY KEY(");
        $stringBuffer->append($entryData->{ID});
        $stringBuffer->append(") )");
        return java::lang::Object::jstring($stringBuffer);
}


sub createTable {
    my ($self) = @_;
    return $self->SUPER::createTable(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::createTable');
        return $self->SUPER::createTable($self->createTableStatement());
}


sub dropTable {
    my ($self) = @_;
    return $self->SUPER::dropTable(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::dropTable');
        return $self->SUPER::dropTable();
}


# throws Exception
sub update {
    my ($self, $whereHashMap, $orderHashMap) = @_;
    return $self->SUPER::update(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::update');
        try {
            $self->updateWhere($whereHashMap, $orderHashMap);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            die $e;
            } else { die $jexception; }}
}

use java::lang::Object ();
use java::util::Calendar ();
use java::util::HashMap ();
use java::util::Random ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontData ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontFactory ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontInterface ();
# lazy: use org::allbinary::business::entry::EntryData ();
# lazy: use org::allbinary::business::init::db::HistoryDbInitInfo ();
use org::allbinary::business::user::UserData ();
use org::allbinary::business::user::address::BillingAddressData ();
use org::allbinary::business::user::address::ShippingAddressData ();
# lazy: use org::allbinary::business::user::address::StreetAddress ();
# lazy: use org::allbinary::business::user::commerce::inventory::basket::Basket ();
# lazy: use org::allbinary::business::user::commerce::inventory::basket::BasketInterface ();
# lazy: use org::allbinary::business::user::commerce::inventory::order::Order ();
use org::allbinary::business::user::commerce::inventory::order::OrderData ();
# lazy: use org::allbinary::business::user::commerce::inventory::order::OrderHistory ();
use org::allbinary::business::user::commerce::inventory::order::OrderHistoryData ();
# lazy: use org::allbinary::business::user::commerce::money::Money ();
use org::allbinary::business::user::commerce::money::payment::PaymentData ();
# lazy: use org::allbinary::business::user::commerce::money::payment::PaymentInterface ();
# lazy: use org::allbinary::business::user::commerce::money::tax::TaxFactory ();
use org::allbinary::business::user::commerce::shipping::ShippingMethodData ();
# lazy: use org::allbinary::business::user::commerce::shipping::ShippingMethods ();
# lazy: use org::allbinary::business::user::commerce::shipping::modules::ShippingInterface ();
# lazy: use org::allbinary::data::generator::OrderHistoryIdGenerator ();
# lazy: use org::allbinary::data::tables::TableDataFactory ();
# lazy: use org::allbinary::data::tables::user::address::billing::BillingAddressesEntity ();
# lazy: use org::allbinary::data::tables::user::address::shipping::ShippingAddressesEntity ();
# lazy: use org::allbinary::data::tables::user::commerce::money::payment::PaymentEntity ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::logic::communication::sql::AbSqlBean ();
use org::allbinary::logic::control::crypt::SuperCrypt ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
# lazy: use org::allbinary::logic::system::security::licensing::ServiceClientInformationInterfaceFactory ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use org::allbinary::data::tables::user::commerce::inventory::order::OrderHistoryEntityInterface ();

1;

