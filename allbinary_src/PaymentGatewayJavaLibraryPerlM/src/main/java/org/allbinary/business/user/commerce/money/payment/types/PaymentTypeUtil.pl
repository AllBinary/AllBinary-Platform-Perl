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

package org::allbinary::business::user::commerce::money::payment::types::PaymentTypeUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::business::user::commerce::money::payment::types::PaymentTypeUtil'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{PAYMENTGATEWAYFILEPATHSTRING} = undef unless exists $self->{PAYMENTGATEWAYFILEPATHSTRING};
    $self->{SHIPPINGMETHODSFILENAME} = "paymentGatewayTypes.xml";
    $self->{defaultName} = undef;
    $self->{paymentTypeVector} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
}


{ # Java static initializer
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::business::user::commerce::money::payment::types::PaymentTypeUtil::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        my $sep = ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPathData'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPathData'))->getInstance()->{SEPARATOR};
        $stringBuffer->append($sep);
        $stringBuffer->append("generic");
        $stringBuffer->append($sep);
        $stringBuffer->append("user");
        $stringBuffer->append($sep);
        $stringBuffer->append("commerce");
        $stringBuffer->append($sep);
        $stringBuffer->append("money");
        $stringBuffer->append($sep);
        $stringBuffer->append("payment");
        $stringBuffer->append($sep);
        $stringBuffer->append("gateway");
        $stringBuffer->append($sep);
        $self->{PAYMENTGATEWAYFILEPATHSTRING} = java::lang::Object::jstring($stringBuffer);
    return $self;
}


sub add {
    my ($self, $paymentType) = @_;
        $self->{paymentTypeVector}->add($paymentType);
}


# throws Exception
sub get {
    my ($self, $paymentTypeString) = @_;
        my $size = $self->{paymentTypeVector}->size();
        for (my $i = 0; $i < $size; $i++) {
            my $paymentType = $self->{paymentTypeVector}->get($i);
            if (($paymentType->getBasicPaymentType()->getName() cmp $paymentTypeString) == 0) {
                return $paymentType;
            }
        }
        die java::lang::Throwable::jnew('java::lang::Exception', "Unknown PaymentType: " . ($paymentTypeString // 'null'));
}


# throws Exception
sub initDefault {
    my ($self, $storeName) = @_;
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{PAYMENT})) {
            $self->{logUtil}->putF("initDefault Payment: " . ($self->{defaultName} // 'null'), $self, "initDefault");
        }
        if (($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance()->isEmpty($self->{defaultName})) {
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::globals::URLGLOBALS'} // java::lang::Object::jload('org::allbinary::globals::URLGLOBALS'))->getMainPath());
            $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::globals::FREEBLISKET_PATH_GLOBALS'} // java::lang::Object::jload('org::allbinary::globals::FREEBLISKET_PATH_GLOBALS'))->getInstance()->{XSLPATH});
            $stringBuffer->append($storeName);
            $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPathData'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPathData'))->getInstance()->{SEPARATOR});
            $stringBuffer->append($self->{PAYMENTGATEWAYFILEPATHSTRING});
            my $abPath = ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPath'))->new(java::lang::Object::jstring($stringBuffer), $self->{SHIPPINGMETHODSFILENAME});
            my $data = ($java::lang::Object::jloaded{'org::allbinary::logic::control::crypt::file::CryptFileReader'} // java::lang::Object::jload('org::allbinary::logic::control::crypt::file::CryptFileReader'))->new(($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigData'))->getInstance()->{UNCRYPTED_EXTENSION}, ($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigData'))->getInstance()->{ENCRYPTED_EXTENSION})->get($abPath);
            my $document = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::document::DomDocumentHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::document::DomDocumentHelper'))->create($data);
            my $nodeList = $document->getElementsByTagName(($org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewaysData::NAME // java::lang::Object::jstatic('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewaysData', 'NAME')));
            for (my $index = 0; $index < $nodeList->getLength(); $index++) {
                my $node = $nodeList->item($index);
                my $defaultPaymentGatewayNode = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomSearchHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomSearchHelper'))->getNode(($java::lang::Object::jloaded{'org::allbinary::business::entry::EntryData'} // java::lang::Object::jload('org::allbinary::business::entry::EntryData'))->getInstance()->{DEFAULT}, $node->getChildNodes());
                my $defaultPaymentGatewayNodeValue = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomNodeHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomNodeHelper'))->getTextNodeValue($defaultPaymentGatewayNode);
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{PAYMENT})) {
                    $self->{logUtil}->putF("DefaultPaymentGatewayNodeValue: " . ($defaultPaymentGatewayNodeValue // 'null'), $self, "initDefault");
                }
                if (!(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance()->isEmpty($defaultPaymentGatewayNodeValue))) {
                    $self->{defaultName} = $defaultPaymentGatewayNodeValue;
                }
            }
        }
}


# throws Exception
sub getDefault {
    my ($self, $storeName) = @_;
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{PAYMENT})) {
            $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, "getDefault");
        }
        $self->initDefault($storeName);
        if (!(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance()->isEmpty($self->{defaultName}))) {
            return $self->get($self->{defaultName});
        }
        die java::lang::Throwable::jnew('java::lang::Exception', "No Default: " . ($self->{defaultName} // 'null'));
}


sub isContain {
    my ($self, $paymentType) = @_;
        return $self->{paymentTypeVector}->contains($paymentType);
}


sub difference {
    my ($self, $a_PaymentTypeVector) = @_;
        my $diff = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        my $size = $self->{paymentTypeVector}->size();
        for (my $i = 0; $i < $size; $i++) {
            my $paymentType = $self->{paymentTypeVector}->get($i);
            if (!($a_PaymentTypeVector->contains($paymentType))) {
                $diff->add($paymentType);
            }
        }
        return $diff;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::business::entry::EntryData ();
use org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewaysData ();
# lazy: use org::allbinary::data::tree::dom::DomNodeHelper ();
# lazy: use org::allbinary::data::tree::dom::DomSearchHelper ();
# lazy: use org::allbinary::data::tree::dom::document::DomDocumentHelper ();
# lazy: use org::allbinary::globals::FREEBLISKET_PATH_GLOBALS ();
# lazy: use org::allbinary::globals::URLGLOBALS ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::control::crypt::file::CryptFileReader ();
# lazy: use org::allbinary::logic::io::path::AbPath ();
# lazy: use org::allbinary::logic::io::path::AbPathData ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringValidationUtil ();
# lazy: use org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigData ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
# lazy: use org::w3c::dom::NodeList ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();

1;

