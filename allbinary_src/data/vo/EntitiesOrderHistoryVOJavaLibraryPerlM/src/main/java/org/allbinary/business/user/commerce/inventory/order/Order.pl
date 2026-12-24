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

package org::allbinary::business::user::commerce::inventory::order::Order;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::business::user::commerce::inventory::order::OrderInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{basket} = undef unless exists $self->{basket};
    $self->{paymentMethod} = undef unless exists $self->{paymentMethod};
    $self->{shippingType} = undef unless exists $self->{shippingType};
    $self->{storeName} = undef unless exists $self->{storeName};
    $self->{special} = undef unless exists $self->{special};
    $self->{id} = undef unless exists $self->{id};
    $self->{userComment} = undef unless exists $self->{userComment};
    $self->{userCancelComment} = undef unless exists $self->{userCancelComment};
    $self->{storeComment} = undef unless exists $self->{storeComment};
    $self->{storeCancelComment} = undef unless exists $self->{storeCancelComment};
}

sub new {
    my ($class, @arguments) = @_;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    return _new6($class, @arguments) if scalar(@arguments) == 6;
    die "No constructor of Order takes " . scalar(@arguments) . " arguments";
}


sub _new1 {
    my ($class, $basket) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{basket} = $basket;
        $self->{id} = undef;
        $self->{shippingType} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
    return $self;
}


sub _new6 {
    my ($class, $storeName, $basket, $id, $shippingType, $special, $paymentMethod) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{storeName} = $storeName;
        $self->{basket} = $basket;
        $self->{id} = $id;
        $self->{shippingType} = $shippingType;
        $self->{special} = $special;
        $self->{paymentMethod} = $paymentMethod;
    return $self;
}


sub isIdValid {
    my ($self) = @_;
        if (!defined($self->getId()) || ($self->getId() cmp ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}) == 0 || length($self->getId()) > ($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::MAXIDLEN // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'MAXIDLEN')) || !(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance()->isNumber($self->getId()))) {
            return 0;
        }
        return 1;
}


sub isValid {
    my ($self) = @_;
        return 1;
}


sub getIdValidationInfo {
    my ($self) = @_;
        my $EMPTY_STRING = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
        if (!defined($self->getId()) || ($self->getId() cmp $EMPTY_STRING) == 0 || length($self->getId()) > ($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::MAXIDLEN // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'MAXIDLEN')) || !(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance()->isNumber($self->getId()))) {
            return "Please enter a valid order Id < " . ($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::MAXIDLEN // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'MAXIDLEN')) . " digits in length.<br>";
        }
        return $EMPTY_STRING;
}


sub setShippingMethod {
    my ($self, $shippingType) = @_;
        $self->{shippingType} = $shippingType;
}


sub setPaymentMethod {
    my ($self, $value) = @_;
        $self->{paymentMethod} = $value;
}


sub setSpecial {
    my ($self, $special) = @_;
        $self->{special} = $special;
}


sub setId {
    my ($self, $value) = @_;
        $self->{id} = $value;
}


sub setStoreName {
    my ($self, $value) = @_;
        $self->{storeName} = $value;
}


sub setUserComments {
    my ($self, $value) = @_;
        $self->{userComment} = $value;
}


sub setUserCancelComments {
    my ($self, $value) = @_;
        $self->{userCancelComment} = $value;
}


sub setStoreComments {
    my ($self, $value) = @_;
        $self->{storeComment} = $value;
}


sub setStoreCancelComments {
    my ($self, $value) = @_;
        $self->{storeCancelComment} = $value;
}


sub getBasket {
    my ($self) = @_;
        return $self->{basket};
}


sub getShippingMethod {
    my ($self) = @_;
        return $self->{shippingType};
}


sub getPaymentMethod {
    my ($self) = @_;
        return $self->{paymentMethod};
}


sub getSpecial {
    my ($self) = @_;
        return $self->{special};
}


sub getId {
    my ($self) = @_;
        return $self->{id};
}


sub getStoreName {
    my ($self) = @_;
        return $self->{storeName};
}


sub getUserComments {
    my ($self) = @_;
        return $self->{userComment};
}


sub getUserCancelComments {
    my ($self) = @_;
        return $self->{userCancelComment};
}


sub getStoreComments {
    my ($self) = @_;
        return $self->{storeComment};
}


sub getStoreCancelComments {
    my ($self) = @_;
        return $self->{storeCancelComment};
}


sub reviewOrder {
    my ($self, $paymentMethod) = @_;
        return "Create your own Order.reviewOrder";
}


sub viewOrder {
    my ($self, $paymentMethod) = @_;
        return "Create your own Order.viewOrder";
}


sub emailOrder {
    my ($self, $userName, $paymentMethod, $storeFrontInterface) = @_;
        return "Create your own Order.emailOrder";
}


sub toHashMapOrder {
    my ($self) = @_;
        my $hashMap = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
        $hashMap->put(($org::allbinary::business::user::commerce::money::payment::PaymentData::METHOD // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::PaymentData', 'METHOD')), $self->{paymentMethod});
        $hashMap->put(($org::allbinary::business::user::commerce::shipping::ShippingMethodData::NAME // java::lang::Object::jstatic('org::allbinary::business::user::commerce::shipping::ShippingMethodData', 'NAME')), $self->{shippingType});
        $hashMap->put(($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::StoreFrontData'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::StoreFrontData'))->getInstance()->{NAME}, $self->{storeName});
        $hashMap->put(($java::lang::Object::jloaded{'org::allbinary::business::entry::EntryData'} // java::lang::Object::jload('org::allbinary::business::entry::EntryData'))->getInstance()->{SPECIAL}, $self->{special});
        $hashMap->put(($org::allbinary::business::user::commerce::inventory::order::OrderData::ID // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderData', 'ID')), $self->{id});
        $hashMap->put(($org::allbinary::business::user::commerce::inventory::order::OrderData::CUSTOMERCOMMENT // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderData', 'CUSTOMERCOMMENT')), $self->{userComment});
        $hashMap->put(($org::allbinary::business::user::commerce::inventory::order::OrderData::CUSTOMERCANCELCOMMENT // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderData', 'CUSTOMERCANCELCOMMENT')), $self->{userCancelComment});
        $hashMap->put(($org::allbinary::business::user::commerce::inventory::order::OrderData::STORECOMMENT // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderData', 'STORECOMMENT')), $self->{storeComment});
        $hashMap->put(($org::allbinary::business::user::commerce::inventory::order::OrderData::STORECANCELCOMMENT // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderData', 'STORECANCELCOMMENT')), $self->{storeCancelComment});
        return $hashMap;
}


# throws Exception
sub toXmlNode {
    my ($self, $document) = @_;
        my $hashMap = $self->toHashMapOrder();
        my $keySet = $hashMap->keySet();
        my $keyArray = $keySet->toArray();
        my $size = scalar(@{$keyArray});
        my $node = $document->createElement(($org::allbinary::business::user::commerce::inventory::order::OrderData::ORDER // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderData', 'ORDER')));
        for (my $i = 0; $i < $size; $i++) {
            my $name = $keyArray->[$i];
            my $value = $hashMap->get($name);
            $value = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->getNonNull($value);
            $node->appendChild(($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::ModDomHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::ModDomHelper'))->createNameValueNodes($document, $name, $value));
        }
        return $node;
}

use java::lang::Object ();
# use java::io::Serializable ();
use java::util::HashMap ();
use java::util::Set ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontData ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontInterface ();
# lazy: use org::allbinary::business::entry::EntryData ();
# lazy: use org::allbinary::business::user::commerce::inventory::basket::BasketInterface ();
use org::allbinary::business::user::commerce::money::payment::PaymentData ();
use org::allbinary::business::user::commerce::shipping::ShippingMethodData ();
# lazy: use org::allbinary::data::tree::dom::ModDomHelper ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::string::StringValidationUtil ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
use org::allbinary::business::user::commerce::inventory::order::OrderInterface ();
use org::allbinary::business::user::commerce::inventory::order::OrderHistoryData ();
use org::allbinary::business::user::commerce::inventory::order::OrderData ();

1;

