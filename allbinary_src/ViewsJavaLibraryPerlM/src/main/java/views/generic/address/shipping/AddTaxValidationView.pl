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

package views::generic::address::shipping::AddTaxValidationView;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'views::generic::address::shipping::ShippingAddressView','org::allbinary::logic::control::validate::ValidationComponentInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
}


sub new {
    my ($class, $transformInfoInterface) = @_;
    my $self = $class->SUPER::new($transformInfoInterface);
    _init_fields($self);
        # super(...) made $self above
    return $self;
}


# throws Exception
sub isValid {
    my ($self) = @_;
    return $self->SUPER::isValid(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isValid');
        try {
            $self->{streetAddress} = ($java::lang::Object::jloaded{'org::allbinary::business::user::address::StreetAddress'} // java::lang::Object::jload('org::allbinary::business::user::address::StreetAddress'))->new($self->getRequest());
            my $storeFrontInterface = ($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::StoreFrontFactory'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::StoreFrontFactory'))->getInstance($self->getTransformInfoInterface()->getStoreName());
            my $taxInterface = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::tax::TaxFactory'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::tax::TaxFactory'))->getInstance()->getInstance($self->{abeClientInformation}, $storeFrontInterface);
            if (!defined($taxInterface)) {
                return 0;
            }
            if (java::lang::Object::jsame($taxInterface->isValid($self->{streetAddress}, $storeFrontInterface), 0)
            ) {
                return 0;
            }
            my $billingAddressesEntity = ($java::lang::Object::jloaded{'org::allbinary::data::tables::user::address::shipping::ShippingAddressesEntity'} // java::lang::Object::jload('org::allbinary::data::tables::user::address::shipping::ShippingAddressesEntity'))->new($self->getWeblisketSession()->getUserName());
            my $streetAddressList = $billingAddressesEntity->get();
            if (!defined($streetAddressList)) {
                return 0;
            }
            my $size = $streetAddressList->size();
            for (my $index = 0; $index < $size; $index++) {
                my $aStreetAddress = $streetAddressList->get($index);
                if ($aStreetAddress->getName()->compareTo(($org::allbinary::business::user::address::ShippingAddressData::TAX // java::lang::Object::jstatic('org::allbinary::business::user::address::ShippingAddressData', 'TAX'))) == 0) {
                    return 0;
                }
            }
            return 1;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEWERROR})) {
                $self->{logUtil}->put("Failed to validate", $self, $self->{commonStrings}->{IS_VALID}, $e);
            }
            return 0;
            } else { die $jexception; }}
}


# throws Exception
sub validationInfo {
    my ($self) = @_;
    return $self->SUPER::validationInfo(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::validationInfo');
        try {
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            my $storeFrontInterface = ($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::StoreFrontFactory'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::StoreFrontFactory'))->getInstance($self->getTransformInfoInterface()->getStoreName());
            my $taxInterface = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::tax::TaxFactory'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::tax::TaxFactory'))->getInstance()->getInstance($self->{abeClientInformation}, $storeFrontInterface);
            if (!defined($taxInterface)) {
                $stringBuffer->append("Unable to Load Tax Component<br/>");
            } else {
                if (java::lang::Object::jsame($taxInterface->isValid($self->{streetAddress}, $storeFrontInterface), 0)
            ) {
                    $stringBuffer->append("Unable to validate address with Tax Component<br/>");
                }
            }
            my $billingAddressesEntity = ($java::lang::Object::jloaded{'org::allbinary::data::tables::user::address::shipping::ShippingAddressesEntity'} // java::lang::Object::jload('org::allbinary::data::tables::user::address::shipping::ShippingAddressesEntity'))->new($self->getWeblisketSession()->getUserName());
            my $streetAddressList = $billingAddressesEntity->get();
            my $size = $streetAddressList->size();
            for (my $index = 0; $index < $size; $index++) {
                my $aStreetAddress = $streetAddressList->get($index);
                if ($aStreetAddress->getName()->compareTo(($org::allbinary::business::user::address::ShippingAddressData::TAX // java::lang::Object::jstatic('org::allbinary::business::user::address::ShippingAddressData', 'TAX'))) == 0) {
                    $stringBuffer->append("Not a valid tax location<br/>");
                }
            }
            return java::lang::Object::jstring($stringBuffer);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEWERROR})) {
                $self->{logUtil}->put("Failed to create validateInfo", $self, "validationInfo()", $e);
            }
            return "Error Creating ValidationInfo";
            } else { die $jexception; }}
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
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontFactory ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontInterface ();
use org::allbinary::business::user::address::ShippingAddressData ();
# lazy: use org::allbinary::business::user::address::StreetAddress ();
# lazy: use org::allbinary::business::user::commerce::money::tax::TaxFactory ();
# lazy: use org::allbinary::business::user::commerce::money::tax::modules::TaxModuleInterface ();
# lazy: use org::allbinary::data::tables::user::address::shipping::ShippingAddressesEntity ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::logic::control::validate::ValidationComponentInterface ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoInterface ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use views::generic::address::shipping::ShippingAddressView ();

1;

