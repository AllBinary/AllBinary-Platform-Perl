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

package org::allbinary::business::user::commerce::inventory::item::Item;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::business::user::commerce::inventory::item::BasicItem','org::allbinary::business::user::commerce::inventory::item::OrderItemInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{group} = undef unless exists $self->{group};
    $self->{tax} = undef unless exists $self->{tax};
    $self->{shippingType} = undef unless exists $self->{shippingType};
    $self->{shippingCost} = undef unless exists $self->{shippingCost};
    $self->{shippedDate} = undef unless exists $self->{shippedDate};
    $self->{shippingAddress} = undef unless exists $self->{shippingAddress};
    $self->{special} = undef unless exists $self->{special};
}

sub new {
    my ($class, @arguments) = @_;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    return _new0($class, @arguments) if scalar(@arguments) == 0;
    die "No constructor of Item takes " . scalar(@arguments) . " arguments";
}


sub _new1 {
    my ($class, $itemHashMap) = @_;
    my $self = $class->SUPER::new($itemHashMap);
    _init_fields($self);
        # super(...) made $self above
        $self->setData($itemHashMap);
    return $self;
}


sub _new0 {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        my $EMPTY = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
        $self->{group} = $EMPTY;
        $self->{tax} = $EMPTY;
        $self->{shippingType} = $EMPTY;
        $self->{shippingCost} = $EMPTY;
        $self->{shippingAddress} = ($java::lang::Object::jloaded{'org::allbinary::business::user::address::StreetAddress'} // java::lang::Object::jload('org::allbinary::business::user::address::StreetAddress'))->new();
    return $self;
}


sub setData {
    my ($self, $itemHashMap) = @_;
    return $self->SUPER::setData(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setData');
        $self->{group} = $itemHashMap->get(($org::allbinary::business::user::commerce::shipping::ShippingMethodData::GROUP // java::lang::Object::jstatic('org::allbinary::business::user::commerce::shipping::ShippingMethodData', 'GROUP')));
        $self->{tax} = $itemHashMap->get(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::TAX // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'TAX')));
        $self->{shippingType} = $itemHashMap->get(($org::allbinary::business::user::commerce::shipping::ShippingMethodData::NAME // java::lang::Object::jstatic('org::allbinary::business::user::commerce::shipping::ShippingMethodData', 'NAME')));
        $self->{shippingCost} = $itemHashMap->get(($org::allbinary::business::user::commerce::shipping::ShippingMethodData::COST // java::lang::Object::jstatic('org::allbinary::business::user::commerce::shipping::ShippingMethodData', 'COST')));
        $self->{shippedDate} = $itemHashMap->get(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::SHIPPEDDATE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'SHIPPEDDATE')));
        $itemHashMap->put(($org::allbinary::business::user::address::StreetAddressData::NAME // java::lang::Object::jstatic('org::allbinary::business::user::address::StreetAddressData', 'NAME')), $itemHashMap->get(($org::allbinary::business::user::address::ShippingAddressData::NAME // java::lang::Object::jstatic('org::allbinary::business::user::address::ShippingAddressData', 'NAME'))));
        $itemHashMap->put(($org::allbinary::business::user::address::StreetAddressData::STREET // java::lang::Object::jstatic('org::allbinary::business::user::address::StreetAddressData', 'STREET')), $itemHashMap->get(($org::allbinary::business::user::address::ShippingAddressData::STREET // java::lang::Object::jstatic('org::allbinary::business::user::address::ShippingAddressData', 'STREET'))));
        $itemHashMap->put(($org::allbinary::business::user::address::StreetAddressData::CITY // java::lang::Object::jstatic('org::allbinary::business::user::address::StreetAddressData', 'CITY')), $itemHashMap->get(($org::allbinary::business::user::address::ShippingAddressData::CITY // java::lang::Object::jstatic('org::allbinary::business::user::address::ShippingAddressData', 'CITY'))));
        $itemHashMap->put(($org::allbinary::business::user::address::StreetAddressData::STATE // java::lang::Object::jstatic('org::allbinary::business::user::address::StreetAddressData', 'STATE')), $itemHashMap->get(($org::allbinary::business::user::address::ShippingAddressData::STATE // java::lang::Object::jstatic('org::allbinary::business::user::address::ShippingAddressData', 'STATE'))));
        $itemHashMap->put(($org::allbinary::business::user::address::StreetAddressData::CODE // java::lang::Object::jstatic('org::allbinary::business::user::address::StreetAddressData', 'CODE')), $itemHashMap->get(($org::allbinary::business::user::address::ShippingAddressData::CODE // java::lang::Object::jstatic('org::allbinary::business::user::address::ShippingAddressData', 'CODE'))));
        $itemHashMap->put(($org::allbinary::business::user::address::StreetAddressData::COUNTRY // java::lang::Object::jstatic('org::allbinary::business::user::address::StreetAddressData', 'COUNTRY')), $itemHashMap->get(($org::allbinary::business::user::address::ShippingAddressData::COUNTRY // java::lang::Object::jstatic('org::allbinary::business::user::address::ShippingAddressData', 'COUNTRY'))));
        $self->{shippingAddress} = ($java::lang::Object::jloaded{'org::allbinary::business::user::address::StreetAddress'} // java::lang::Object::jload('org::allbinary::business::user::address::StreetAddress'))->new($itemHashMap);
}


sub setGroup {
    my ($self, $value) = @_;
    return $self->SUPER::setGroup(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setGroup');
        $self->{group} = $value;
}


sub setTax {
    my ($self, $value) = @_;
    return $self->SUPER::setTax(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setTax');
        $self->{tax} = $value;
}


sub setShippingType {
    my ($self, $value) = @_;
    return $self->SUPER::setShippingType(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setShippingType');
        $self->{shippingType} = $value;
}


sub setShippingCost {
    my ($self, $value) = @_;
    return $self->SUPER::setShippingCost(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setShippingCost');
        $self->{shippingCost} = $value;
}


sub setShippingAddress {
    my ($self, $value) = @_;
    return $self->SUPER::setShippingAddress(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::business::user::address::StreetAddress'))) && __PACKAGE__->can('SUPER::setShippingAddress');
        $self->{shippingAddress} = $value;
}


sub setSpecial {
    my ($self, $value) = @_;
    return $self->SUPER::setSpecial(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setSpecial');
        $self->{special} = $value;
}


sub getGroup {
    my ($self) = @_;
    return $self->SUPER::getGroup(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getGroup');
        return $self->{group};
}


sub getTax {
    my ($self) = @_;
    return $self->SUPER::getTax(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTax');
        return $self->{tax};
}


sub getShippingType {
    my ($self) = @_;
    return $self->SUPER::getShippingType(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getShippingType');
        return $self->{shippingType};
}


sub getShippingCost {
    my ($self) = @_;
    return $self->SUPER::getShippingCost(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getShippingCost');
        return $self->{shippingCost};
}


sub getShippingAddress {
    my ($self) = @_;
    return $self->SUPER::getShippingAddress(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getShippingAddress');
        return $self->{shippingAddress};
}


sub getSpecial {
    my ($self) = @_;
    return $self->SUPER::getSpecial(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getSpecial');
        return $self->{special};
}


sub toHashMap {
    my ($self) = @_;
    return $self->SUPER::toHashMap(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toHashMap');
        my $hashMap = $self->SUPER::toHashMap();
        $hashMap->put(($org::allbinary::business::user::commerce::shipping::ShippingMethodData::GROUP // java::lang::Object::jstatic('org::allbinary::business::user::commerce::shipping::ShippingMethodData', 'GROUP')), $self->{group});
        $hashMap->put(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::TAX // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'TAX')), $self->{tax});
        $hashMap->put(($org::allbinary::business::user::commerce::shipping::ShippingMethodData::NAME // java::lang::Object::jstatic('org::allbinary::business::user::commerce::shipping::ShippingMethodData', 'NAME')), $self->{shippingType});
        $hashMap->put(($org::allbinary::business::user::commerce::shipping::ShippingMethodData::COST // java::lang::Object::jstatic('org::allbinary::business::user::commerce::shipping::ShippingMethodData', 'COST')), $self->{shippingCost});
        $hashMap->put(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::SHIPPEDDATE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'SHIPPEDDATE')), $self->{shippedDate});
        $hashMap->put(($java::lang::Object::jloaded{'org::allbinary::business::entry::EntryData'} // java::lang::Object::jload('org::allbinary::business::entry::EntryData'))->getInstance()->{SPECIAL}, $self->{special});
        return $hashMap;
}

use java::lang::Object ();
use java::util::HashMap ();
# lazy: use org::allbinary::business::entry::EntryData ();
use org::allbinary::business::user::address::ShippingAddressData ();
# lazy: use org::allbinary::business::user::address::StreetAddress ();
use org::allbinary::business::user::address::StreetAddressData ();
use org::allbinary::business::user::commerce::inventory::order::OrderHistoryData ();
# lazy: use org::allbinary::business::user::commerce::money::MoneyException ();
use org::allbinary::business::user::commerce::shipping::ShippingMethodData ();
# lazy: use org::allbinary::logic::string::StringUtil ();
use org::allbinary::business::user::commerce::inventory::item::BasicItem ();
use org::allbinary::business::user::commerce::inventory::item::OrderItemInterface ();

1;

