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

package org::allbinary::business::user::commerce::money::tax::modules::SimpleStateTaxModule;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::business::user::commerce::money::tax::modules::TaxModuleInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{streetAddress} = undef unless exists $self->{streetAddress};
    $self->{storeFrontInterface} = undef unless exists $self->{storeFrontInterface};
    $self->{ALL} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonPhoneStrings'} // java::lang::Object::jload('org::allbinary::string::CommonPhoneStrings'))->getInstance()->{STAR};
    $self->{STATETAXPATH} = "/generic/taxes/";
    $self->{STATETAXFILE} = "stateTaxation.xml";
    $self->{document} = undef unless exists $self->{document};
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


# throws Exception
sub getTaxRate {
    my ($self, $streetAddress, $storeFrontInterface) = @_;
        $self->{streetAddress} = $streetAddress;
        $self->{storeFrontInterface} = $storeFrontInterface;
        my $fileAbPath = ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPath'))->new((($java::lang::Object::jloaded{'org::allbinary::globals::URLGLOBALS'} // java::lang::Object::jload('org::allbinary::globals::URLGLOBALS'))->getMainPath() // 'null') . (($java::lang::Object::jloaded{'org::allbinary::globals::FREEBLISKET_PATH_GLOBALS'} // java::lang::Object::jload('org::allbinary::globals::FREEBLISKET_PATH_GLOBALS'))->getInstance()->{XSLPATH} // 'null') . ($self->{storeFrontInterface}->getName() // 'null') . ($self->{STATETAXPATH} // 'null'), $self->{STATETAXFILE});
        my $data = ($java::lang::Object::jloaded{'org::allbinary::logic::control::crypt::file::CryptFileReader'} // java::lang::Object::jload('org::allbinary::logic::control::crypt::file::CryptFileReader'))->new(($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigData'))->getInstance()->{UNCRYPTED_EXTENSION}, ($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigData'))->getInstance()->{ENCRYPTED_EXTENSION})->get($fileAbPath);
        $self->{document} = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::document::DomDocumentHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::document::DomDocumentHelper'))->create($data);
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{TAX})) {
            $self->{logUtil}->putF("Tax Doc: " . (($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::document::XmlDocumentHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::document::XmlDocumentHelper'))->toString($self->{document}) // 'null'), $self, "getTaxRate");
        }
        my $state = $self->{streetAddress}->getState();
        my $country = $self->{streetAddress}->getCountry();
        $state = uc($state);
        my $nodeList = $self->{document}->getElementsByTagName(($org::allbinary::business::user::commerce::money::tax::components::TaxData::NAME // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::tax::components::TaxData', 'NAME')));
        for (my $index = 0; $index < $nodeList->getLength(); $index++) {
            my $node = $nodeList->item($index);
            my $taxNodeChildren = $node->getChildNodes();
            my $streetAddressNode = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomSearchHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomSearchHelper'))->getNode(($org::allbinary::business::user::address::StreetAddressData::NAME // java::lang::Object::jstatic('org::allbinary::business::user::address::StreetAddressData', 'NAME')), $taxNodeChildren);
            my $taxableStreetAddress = ($java::lang::Object::jloaded{'org::allbinary::business::user::address::StreetAddress'} // java::lang::Object::jload('org::allbinary::business::user::address::StreetAddress'))->new($streetAddressNode);
            my $stringValidationUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance();
            if (!($stringValidationUtil->isEmpty($country)) && !($stringValidationUtil->isEmpty($taxableStreetAddress->getCountry())) && ($country cmp $taxableStreetAddress->getCountry()) == 0) {
                if (defined($state) && defined($taxableStreetAddress->getState()) && ($state cmp $taxableStreetAddress->getState()) == 0) {
                    my $rateNode = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomSearchHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomSearchHelper'))->getNode(($org::allbinary::business::user::commerce::money::tax::components::TaxData::RATE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::tax::components::TaxData', 'RATE')), $taxNodeChildren);
                    my $taxRate = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomNodeHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomNodeHelper'))->getTextNodeValue($rateNode);
                    my $taxRateFloat = ($taxRate // java::lang::Object::jnpe()) * .01;
                    return $taxRateFloat;
                }
            }
        }
        return 0;
}


sub isValid {
    my ($self, $streetAddress, $storeFrontInterface) = @_;
        try {
            $self->{streetAddress} = $streetAddress;
            $self->{storeFrontInterface} = $storeFrontInterface;
            my $fileAbPath = ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPath'))->new((($java::lang::Object::jloaded{'org::allbinary::globals::URLGLOBALS'} // java::lang::Object::jload('org::allbinary::globals::URLGLOBALS'))->getMainPath() // 'null') . (($java::lang::Object::jloaded{'org::allbinary::globals::FREEBLISKET_PATH_GLOBALS'} // java::lang::Object::jload('org::allbinary::globals::FREEBLISKET_PATH_GLOBALS'))->getInstance()->{XSLPATH} // 'null') . ($self->{storeFrontInterface}->getName() // 'null') . ($self->{STATETAXPATH} // 'null'), $self->{STATETAXFILE});
            my $data = ($java::lang::Object::jloaded{'org::allbinary::logic::control::crypt::file::CryptFileReader'} // java::lang::Object::jload('org::allbinary::logic::control::crypt::file::CryptFileReader'))->new(($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigData'))->getInstance()->{UNCRYPTED_EXTENSION}, ($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigData'))->getInstance()->{ENCRYPTED_EXTENSION})->get($fileAbPath);
            $self->{document} = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::document::DomDocumentHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::document::DomDocumentHelper'))->create($data);
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{TAX})) {
                $self->{logUtil}->putF("Tax Doc: " . (($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::document::XmlDocumentHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::document::XmlDocumentHelper'))->toString($self->{document}) // 'null'), $self, $self->{commonStrings}->{IS_VALID});
            }
            my $country = $self->{streetAddress}->getCountry();
            my $rootNode = $self->{document}->getElementsByTagName(($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigData'))->getInstance()->{NAME})->item(0);
            my $nodeList = $self->{document}->getElementsByTagName(($org::allbinary::business::user::commerce::money::tax::components::TaxData::NAME // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::tax::components::TaxData', 'NAME')));
            for (my $index = 0; $index < $nodeList->getLength(); $index++) {
                my $node = $nodeList->item($index);
                my $taxNodeChildren = $node->getChildNodes();
                my $streetAddressNode = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomSearchHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomSearchHelper'))->getNode(($org::allbinary::business::user::address::StreetAddressData::NAME // java::lang::Object::jstatic('org::allbinary::business::user::address::StreetAddressData', 'NAME')), $taxNodeChildren);
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{TAX})) {
                    my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
                    $stringBuffer->append("StreetAddress Node: ");
                    $stringBuffer->append($streetAddressNode->getNodeName());
                    $stringBuffer->append(" Value: ");
                    $stringBuffer->append($streetAddressNode->getNodeValue());
                    $stringBuffer->append(" Number Of Children: ");
                    $stringBuffer->appendint($streetAddressNode->getChildNodes()->getLength());
                    $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, $self->{commonStrings}->{IS_VALID});
                }
                my $taxableStreetAddress = ($java::lang::Object::jloaded{'org::allbinary::business::user::address::StreetAddress'} // java::lang::Object::jload('org::allbinary::business::user::address::StreetAddress'))->new($streetAddressNode);
                my $stringValidationUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance();
                if (!($stringValidationUtil->isEmpty($country)) && !($stringValidationUtil->isEmpty($taxableStreetAddress->getCountry())) && ($taxableStreetAddress->getCountry() cmp $self->{ALL}) == 0) {
                    return 1;
                }
                if (!($stringValidationUtil->isEmpty($country)) && !($stringValidationUtil->isEmpty($taxableStreetAddress->getCountry())) && ($country cmp $taxableStreetAddress->getCountry()) == 0) {
                    my $state = $self->{streetAddress}->getState();
                    if (defined($state)) {
                        return 1;
                    }
                }
            }
            return 0;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEWERROR})) {
                $self->{logUtil}->put("Failed to validate", $self, $self->{commonStrings}->{IS_VALID}, $e);
            }
            return 0;
            } else { die $jexception; }}
}

use java::lang::Object ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontInterface ();
# lazy: use org::allbinary::business::user::address::StreetAddress ();
use org::allbinary::business::user::address::StreetAddressData ();
use org::allbinary::business::user::commerce::money::tax::components::TaxData ();
# lazy: use org::allbinary::data::tree::dom::DomNodeHelper ();
# lazy: use org::allbinary::data::tree::dom::DomSearchHelper ();
# lazy: use org::allbinary::data::tree::dom::document::DomDocumentHelper ();
# lazy: use org::allbinary::data::tree::dom::document::XmlDocumentHelper ();
# lazy: use org::allbinary::globals::FREEBLISKET_PATH_GLOBALS ();
# lazy: use org::allbinary::globals::URLGLOBALS ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::control::crypt::file::CryptFileReader ();
# lazy: use org::allbinary::logic::io::path::AbPath ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringValidationUtil ();
# lazy: use org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigData ();
# lazy: use org::allbinary::string::CommonPhoneStrings ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
# lazy: use org::w3c::dom::NodeList ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use org::allbinary::business::user::commerce::money::tax::modules::TaxModuleInterface ();

1;

