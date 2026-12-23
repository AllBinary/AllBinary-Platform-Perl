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

package org::allbinary::business::user::commerce::inventory::order::OrderHistory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::business::user::commerce::inventory::order::Order','org::allbinary::business::user::commerce::inventory::order::OrderHistoryInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{userName} = undef unless exists $self->{userName};
    $self->{shippingAddress} = undef unless exists $self->{shippingAddress};
    $self->{billingAddress} = undef unless exists $self->{billingAddress};
    $self->{payment} = undef unless exists $self->{payment};
    $self->{shipDate} = undef unless exists $self->{shipDate};
    $self->{orderDate} = undef unless exists $self->{orderDate};
    $self->{transDate} = undef unless exists $self->{transDate};
    $self->{cancelDate} = undef unless exists $self->{cancelDate};
    $self->{status} = undef unless exists $self->{status};
    $self->{subTotal} = undef unless exists $self->{subTotal};
    $self->{shippingCost} = undef unless exists $self->{shippingCost};
    $self->{taxes} = undef unless exists $self->{taxes};
    $self->{total} = undef unless exists $self->{total};
}

sub new {
    my ($class, @arguments) = @_;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    return _new2($class, @arguments) if scalar(@arguments) == 2;
    return _new2($class, @arguments) if scalar(@arguments) == 2;
    die "No constructor of OrderHistory takes " . scalar(@arguments) . " arguments";
}

sub _new2 {
    my ($class, @arguments) = @_;
    return _new2_1($class, @arguments) if 1 && (!defined($arguments[0]) || UNIVERSAL::isa($arguments[0], 'org::allbinary::business::user::commerce::inventory::basket::BasketInterface')) && (!defined($arguments[1]) || UNIVERSAL::isa($arguments[1], 'org::allbinary::business::user::commerce::inventory::order::OrderHistory'));
    return _new2_2($class, @arguments);
}


sub _new1 {
    my ($class, $basketInterface) = @_;
    my $self = $class->SUPER::new($basketInterface);
    _init_fields($self);
        # super(...) made $self above
    return $self;
}


sub _new2_1 {
    my ($class, $basketInterface, $orderHistory) = @_;
    my $self = $class->SUPER::new($orderHistory->getStoreName(), $basketInterface, $orderHistory->getId(), $orderHistory->getShippingMethod(), $orderHistory->getSpecial(), $orderHistory->getPaymentMethod());
    _init_fields($self);
        # super(...) made $self above
        $self->{userName} = $orderHistory->getUserName();
        $self->{shippingAddress} = $orderHistory->getShippingAddress();
        $self->{billingAddress} = $orderHistory->getBillingAddress();
        $self->{payment} = $orderHistory->getPaymentInfo();
        $self->{shipDate} = $orderHistory->getShipDate();
        $self->{orderDate} = $orderHistory->getOrderDate();
        $self->{transDate} = $orderHistory->getTransDate();
        $self->{cancelDate} = $orderHistory->getCancelDate();
        $self->{status} = $orderHistory->getStatus();
        $self->{subTotal} = $orderHistory->getSubTotal();
        $self->{shippingCost} = $orderHistory->getShippingCost();
        $self->{taxes} = $orderHistory->getTaxes();
        $self->{total} = $orderHistory->getTotal();
        $self->SUPER::setUserComments($orderHistory->getUserComments());
        $self->SUPER::setUserCancelComments($orderHistory->getUserCancelComments());
        $self->SUPER::setStoreComments($orderHistory->getStoreComments());
        $self->SUPER::setStoreCancelComments($orderHistory->getStoreCancelComments());
    return $self;
}


sub _new2_2 {
    my ($class, $basketInterface, $orderHistoryHashMap) = @_;
    my $self = $class->SUPER::new($orderHistoryHashMap->get(($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::StoreFrontData'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::StoreFrontData'))->getInstance()->{NAME}), $basketInterface, $orderHistoryHashMap->get(($org::allbinary::business::user::commerce::inventory::order::OrderData::ID // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderData', 'ID'))), $orderHistoryHashMap->get(($org::allbinary::business::user::commerce::shipping::ShippingMethodData::NAME // java::lang::Object::jstatic('org::allbinary::business::user::commerce::shipping::ShippingMethodData', 'NAME'))), $orderHistoryHashMap->get(($java::lang::Object::jloaded{'org::allbinary::business::entry::EntryData'} // java::lang::Object::jload('org::allbinary::business::entry::EntryData'))->getInstance()->{SPECIAL}), $orderHistoryHashMap->get(($org::allbinary::business::user::commerce::money::payment::PaymentData::METHOD // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::PaymentData', 'METHOD'))));
    _init_fields($self);
        # super(...) made $self above
        $self->{shippingAddress} = ($java::lang::Object::jloaded{'org::allbinary::business::user::address::StreetAddress'} // java::lang::Object::jload('org::allbinary::business::user::address::StreetAddress'))->new($orderHistoryHashMap->get(($org::allbinary::business::user::address::ShippingAddressData::NAME // java::lang::Object::jstatic('org::allbinary::business::user::address::ShippingAddressData', 'NAME'))), $orderHistoryHashMap->get(($org::allbinary::business::user::address::ShippingAddressData::STREET // java::lang::Object::jstatic('org::allbinary::business::user::address::ShippingAddressData', 'STREET'))), $orderHistoryHashMap->get(($org::allbinary::business::user::address::ShippingAddressData::CITY // java::lang::Object::jstatic('org::allbinary::business::user::address::ShippingAddressData', 'CITY'))), $orderHistoryHashMap->get(($org::allbinary::business::user::address::ShippingAddressData::STATE // java::lang::Object::jstatic('org::allbinary::business::user::address::ShippingAddressData', 'STATE'))), $orderHistoryHashMap->get(($org::allbinary::business::user::address::ShippingAddressData::CODE // java::lang::Object::jstatic('org::allbinary::business::user::address::ShippingAddressData', 'CODE'))), $orderHistoryHashMap->get(($org::allbinary::business::user::address::ShippingAddressData::COUNTRY // java::lang::Object::jstatic('org::allbinary::business::user::address::ShippingAddressData', 'COUNTRY'))));
        $self->{billingAddress} = ($java::lang::Object::jloaded{'org::allbinary::business::user::address::StreetAddress'} // java::lang::Object::jload('org::allbinary::business::user::address::StreetAddress'))->new($orderHistoryHashMap->get(($org::allbinary::business::user::address::BillingAddressData::NAME // java::lang::Object::jstatic('org::allbinary::business::user::address::BillingAddressData', 'NAME'))), $orderHistoryHashMap->get(($org::allbinary::business::user::address::BillingAddressData::STREET // java::lang::Object::jstatic('org::allbinary::business::user::address::BillingAddressData', 'STREET'))), $orderHistoryHashMap->get(($org::allbinary::business::user::address::BillingAddressData::CITY // java::lang::Object::jstatic('org::allbinary::business::user::address::BillingAddressData', 'CITY'))), $orderHistoryHashMap->get(($org::allbinary::business::user::address::BillingAddressData::STATE // java::lang::Object::jstatic('org::allbinary::business::user::address::BillingAddressData', 'STATE'))), $orderHistoryHashMap->get(($org::allbinary::business::user::address::BillingAddressData::CODE // java::lang::Object::jstatic('org::allbinary::business::user::address::BillingAddressData', 'CODE'))), $orderHistoryHashMap->get(($org::allbinary::business::user::address::BillingAddressData::COUNTRY // java::lang::Object::jstatic('org::allbinary::business::user::address::BillingAddressData', 'COUNTRY'))));
        $self->{payment} = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::payment::Payment'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::payment::Payment'))->new($orderHistoryHashMap);
        $self->{userName} = $orderHistoryHashMap->get(($org::allbinary::business::user::UserData::USERNAME // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'USERNAME')));
        $self->{orderDate} = $orderHistoryHashMap->get(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::ORDERDATE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'ORDERDATE')));
        $self->{shipDate} = $orderHistoryHashMap->get(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::SHIPPEDDATE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'SHIPPEDDATE')));
        $self->{transDate} = $orderHistoryHashMap->get(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::TRANSDATE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'TRANSDATE')));
        $self->{cancelDate} = $orderHistoryHashMap->get(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::CANCELDATE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'CANCELDATE')));
        $self->{status} = $orderHistoryHashMap->get(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::STATUS // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'STATUS')));
        $self->{subTotal} = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::Money'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::Money'))->new($orderHistoryHashMap->get(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::SUBTOTAL // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'SUBTOTAL'))));
        $self->{total} = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::Money'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::Money'))->new($orderHistoryHashMap->get(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::TOTAL // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'TOTAL'))));
        $self->{shippingCost} = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::Money'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::Money'))->new($orderHistoryHashMap->get(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::SHIPPINGCOST // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'SHIPPINGCOST'))));
        $self->{taxes} = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::Money'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::Money'))->new($orderHistoryHashMap->get(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::TAX // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'TAX'))));
        $self->SUPER::setUserComments($orderHistoryHashMap->get(($org::allbinary::business::user::commerce::inventory::order::OrderData::CUSTOMERCOMMENT // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderData', 'CUSTOMERCOMMENT'))));
        $self->SUPER::setUserCancelComments($orderHistoryHashMap->get(($org::allbinary::business::user::commerce::inventory::order::OrderData::CUSTOMERCANCELCOMMENT // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderData', 'CUSTOMERCANCELCOMMENT'))));
        $self->SUPER::setStoreComments($orderHistoryHashMap->get(($org::allbinary::business::user::commerce::inventory::order::OrderData::STORECOMMENT // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderData', 'STORECOMMENT'))));
        $self->SUPER::setStoreCancelComments($orderHistoryHashMap->get(($org::allbinary::business::user::commerce::inventory::order::OrderData::STORECANCELCOMMENT // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderData', 'STORECANCELCOMMENT'))));
    return $self;
}


sub setUserName {
    my ($self, $value) = @_;
    return $self->SUPER::setUserName(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setUserName');
        $self->{userName} = $value;
}


sub setDefaultShippingAddress {
    my ($self, $shippingAddress) = @_;
    return $self->SUPER::setDefaultShippingAddress(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::business::user::address::StreetAddress'))) && __PACKAGE__->can('SUPER::setDefaultShippingAddress');
        $self->{shippingAddress} = $shippingAddress;
}


sub setBillingAddress {
    my ($self, $billingAddress) = @_;
    return $self->SUPER::setBillingAddress(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::business::user::address::StreetAddress'))) && __PACKAGE__->can('SUPER::setBillingAddress');
        $self->{billingAddress} = $billingAddress;
}


sub setPaymentInfo {
    my ($self, $payment) = @_;
    return $self->SUPER::setPaymentInfo(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::business::user::commerce::money::payment::Payment'))) && __PACKAGE__->can('SUPER::setPaymentInfo');
        $self->{payment} = $payment;
}


sub setShipDate {
    my ($self, $value) = @_;
    return $self->SUPER::setShipDate(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setShipDate');
        $self->{shipDate} = $value;
}


sub setOrderDate {
    my ($self, $value) = @_;
    return $self->SUPER::setOrderDate(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setOrderDate');
        $self->{orderDate} = $value;
}


sub setTransDate {
    my ($self, $value) = @_;
    return $self->SUPER::setTransDate(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setTransDate');
        $self->{transDate} = $value;
}


sub setCancelDate {
    my ($self, $value) = @_;
    return $self->SUPER::setCancelDate(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setCancelDate');
        $self->{cancelDate} = $value;
}


sub setStatus {
    my ($self, $value) = @_;
    return $self->SUPER::setStatus(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setStatus');
        $self->{status} = $value;
}


sub setSubTotal {
    my ($self, $value) = @_;
    return $self->SUPER::setSubTotal(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::business::user::commerce::money::Money'))) && __PACKAGE__->can('SUPER::setSubTotal');
        $self->{subTotal} = $value;
}


sub setShippingCost {
    my ($self, $value) = @_;
    return $self->SUPER::setShippingCost(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::business::user::commerce::money::Money'))) && __PACKAGE__->can('SUPER::setShippingCost');
        $self->{shippingCost} = $value;
}


sub setTaxes {
    my ($self, $value) = @_;
    return $self->SUPER::setTaxes(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::business::user::commerce::money::Money'))) && __PACKAGE__->can('SUPER::setTaxes');
        $self->{taxes} = $value;
}


sub setTotal {
    my ($self, $value) = @_;
    return $self->SUPER::setTotal(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::business::user::commerce::money::Money'))) && __PACKAGE__->can('SUPER::setTotal');
        $self->{total} = $value;
}


sub getUserName {
    my ($self) = @_;
    return $self->SUPER::getUserName(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getUserName');
        return $self->{userName};
}


sub getShippingAddress {
    my ($self) = @_;
    return $self->SUPER::getShippingAddress(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getShippingAddress');
        return $self->{shippingAddress};
}


sub getBillingAddress {
    my ($self) = @_;
    return $self->SUPER::getBillingAddress(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getBillingAddress');
        return $self->{billingAddress};
}


sub getPaymentInfo {
    my ($self) = @_;
    return $self->SUPER::getPaymentInfo(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getPaymentInfo');
        return $self->{payment};
}


sub getShipDate {
    my ($self) = @_;
    return $self->SUPER::getShipDate(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getShipDate');
        return $self->{shipDate};
}


sub getOrderDate {
    my ($self) = @_;
    return $self->SUPER::getOrderDate(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getOrderDate');
        return $self->{orderDate};
}


sub getTransDate {
    my ($self) = @_;
    return $self->SUPER::getTransDate(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTransDate');
        return $self->{transDate};
}


sub getCancelDate {
    my ($self) = @_;
    return $self->SUPER::getCancelDate(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getCancelDate');
        return $self->{cancelDate};
}


sub getStatus {
    my ($self) = @_;
    return $self->SUPER::getStatus(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getStatus');
        return $self->{status};
}


sub getSubTotal {
    my ($self) = @_;
    return $self->SUPER::getSubTotal(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getSubTotal');
        return $self->{subTotal};
}


sub getShippingCost {
    my ($self) = @_;
    return $self->SUPER::getShippingCost(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getShippingCost');
        return $self->{shippingCost};
}


sub getTaxes {
    my ($self) = @_;
    return $self->SUPER::getTaxes(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTaxes');
        return $self->{taxes};
}


sub getTotal {
    my ($self) = @_;
    return $self->SUPER::getTotal(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTotal');
        return $self->{total};
}


sub toHashMap {
    my ($self) = @_;
    return $self->SUPER::toHashMap(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toHashMap');
        my $hashMap = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
        $hashMap->put(($org::allbinary::business::user::UserData::USERNAME // java::lang::Object::jstatic('org::allbinary::business::user::UserData', 'USERNAME')), $self->{userName});
        $hashMap->put(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::ORDERDATE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'ORDERDATE')), $self->{orderDate});
        $hashMap->put(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::SHIPPEDDATE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'SHIPPEDDATE')), $self->{shipDate});
        $hashMap->put(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::TRANSDATE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'TRANSDATE')), $self->{transDate});
        $hashMap->put(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::CANCELDATE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'CANCELDATE')), $self->{cancelDate});
        $hashMap->put(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::ORDERDATEFORMATTED // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'ORDERDATEFORMATTED')), java::lang::Object::jstring('java::util::Date'->new(int($self->{orderDate} // java::lang::Object::jnpe()))));
        $hashMap->put(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::SHIPPEDDATEFORMATTED // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'SHIPPEDDATEFORMATTED')), java::lang::Object::jstring('java::util::Date'->new(int($self->{shipDate} // java::lang::Object::jnpe()))));
        $hashMap->put(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::TRANSDATEFORMATTED // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'TRANSDATEFORMATTED')), java::lang::Object::jstring('java::util::Date'->new(int($self->{transDate} // java::lang::Object::jnpe()))));
        $hashMap->put(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::CANCELDATEFORMATTED // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'CANCELDATEFORMATTED')), java::lang::Object::jstring('java::util::Date'->new(int($self->{cancelDate} // java::lang::Object::jnpe()))));
        $hashMap->put(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::STATUS // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'STATUS')), $self->{status});
        $hashMap->put(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::SUBTOTAL // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'SUBTOTAL')), java::lang::Object::jstring($self->{subTotal}));
        $hashMap->put(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::TOTAL // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'TOTAL')), java::lang::Object::jstring($self->{total}));
        $hashMap->put(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::SHIPPINGCOST // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'SHIPPINGCOST')), java::lang::Object::jstring($self->{shippingCost}));
        $hashMap->put(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::TAX // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'TAX')), java::lang::Object::jstring($self->{taxes}));
        return $hashMap;
}


# throws Exception
sub toXmlNode {
    my ($self, $document) = @_;
    return $self->SUPER::toXmlNode(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::w3c::dom::Document'))) && __PACKAGE__->can('SUPER::toXmlNode');
        my $hashMap = $self->toHashMap();
        my $keySet = $hashMap->keySet();
        my $keyArray = $keySet->toArray();
        my $size = scalar(@{$keyArray});
        my $node = $document->createElement(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::ORDERHISTORY // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'ORDERHISTORY')));
        $node->appendChild($self->SUPER::toXmlNode($document));
        my $billingAddressNode = $document->createElement(($org::allbinary::business::user::address::BillingAddressData::BILLINGADDRESS // java::lang::Object::jstatic('org::allbinary::business::user::address::BillingAddressData', 'BILLINGADDRESS')));
        $billingAddressNode->appendChild($self->{billingAddress}->toXmlNode($document));
        my $shippingAddressNode = $document->createElement(($org::allbinary::business::user::address::ShippingAddressData::SHIPPINGADDRESS // java::lang::Object::jstatic('org::allbinary::business::user::address::ShippingAddressData', 'SHIPPINGADDRESS')));
        $shippingAddressNode->appendChild($self->{shippingAddress}->toXmlNode($document));
        $node->appendChild($billingAddressNode);
        $node->appendChild($shippingAddressNode);
        $node->appendChild($self->{payment}->toXmlNode($document));
        for (my $i = 0; $i < $size; $i++) {
            my $name = $keyArray->[$i];
            my $value = $hashMap->get($name);
            $value = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->getNonNull($value);
            $node->appendChild(($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::ModDomHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::ModDomHelper'))->createNameValueNodes($document, $name, $value));
        }
        return $node;
}


sub getPaymentMethod {
    my ($self) = @_;
    return $self->SUPER::getPaymentMethod(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getPaymentMethod');
        return $self->SUPER::getPaymentMethod();
}

use java::lang::Object ();
use java::util::Date ();
use java::util::HashMap ();
use java::util::Set ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontData ();
# lazy: use org::allbinary::business::entry::EntryData ();
use org::allbinary::business::user::UserData ();
use org::allbinary::business::user::address::BillingAddressData ();
use org::allbinary::business::user::address::ShippingAddressData ();
# lazy: use org::allbinary::business::user::address::StreetAddress ();
# lazy: use org::allbinary::business::user::commerce::inventory::basket::BasketInterface ();
# lazy: use org::allbinary::business::user::commerce::money::Money ();
# lazy: use org::allbinary::business::user::commerce::money::MoneyException ();
# lazy: use org::allbinary::business::user::commerce::money::payment::Payment ();
use org::allbinary::business::user::commerce::money::payment::PaymentData ();
use org::allbinary::business::user::commerce::shipping::ShippingMethodData ();
# lazy: use org::allbinary::data::tree::dom::ModDomHelper ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
use org::allbinary::business::user::commerce::inventory::order::Order ();
use org::allbinary::business::user::commerce::inventory::order::OrderHistoryInterface ();
use org::allbinary::business::user::commerce::inventory::order::OrderData ();
use org::allbinary::business::user::commerce::inventory::order::OrderHistoryData ();

1;

