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

package views::generic::address::shipping::TaxValidationView;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'views::generic::address::shipping::ShippingAddressView','org::allbinary::logic::control::validate::ValidationComponentInterface';



sub new {
    my ($class, $transformInfoInterface) = @_;
    my $self = $class->SUPER::new($transformInfoInterface);
        # super(...) made $self above
    return $self;
}


sub isValid {
    my ($self) = @_;
    return $self->SUPER::isValid(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isValid');
        my $billingAddressesEntity = ($java::lang::Object::jloaded{'org::allbinary::data::tables::user::address::shipping::ShippingAddressesEntity'} // java::lang::Object::jload('org::allbinary::data::tables::user::address::shipping::ShippingAddressesEntity'))->new($self->getWeblisketSession()->getUserName());
        my $streetAddressList = $billingAddressesEntity->get();
        if (!defined($streetAddressList)) {
            return 0;
        }
        my $size = $streetAddressList->size();
        for (my $index = 0; $index < $size; $index++) {
            my $aStreetAddress = $streetAddressList->get($index);
            if ($aStreetAddress->getName()->compareTo(($org::allbinary::business::user::address::ShippingAddressData::TAX // java::lang::Object::jstatic('org::allbinary::business::user::address::ShippingAddressData', 'TAX'))) == 0) {
                $self->{streetAddress} = $aStreetAddress;
                return 1;
            }
        }
        return 0;
}


sub validationInfo {
    my ($self) = @_;
    return $self->SUPER::validationInfo(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::validationInfo');
        return ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
}


sub toValidationInfoDoc {
    my ($self) = @_;
    return $self->SUPER::toValidationInfoDoc(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toValidationInfoDoc');
        return undef;
}


sub toValidationInfoNode {
    my ($self, $document) = @_;
    return $self->SUPER::toValidationInfoNode(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::w3c::dom::Document'))) && __PACKAGE__->can('SUPER::toValidationInfoNode');
        return undef;
}


# throws Exception
sub getTransformInfoInterface {
    my ($self) = @_;
    return $self->SUPER::getTransformInfoInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTransformInfoInterface');
        return $self->SUPER::getTransformInfoInterface();
}

use java::lang::Object ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
use org::allbinary::business::user::address::ShippingAddressData ();
# lazy: use org::allbinary::business::user::address::StreetAddress ();
# lazy: use org::allbinary::data::tables::user::address::shipping::ShippingAddressesEntity ();
use org::allbinary::logic::control::validate::ValidationComponentInterface ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoInterface ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
use views::generic::address::shipping::ShippingAddressView ();

1;

