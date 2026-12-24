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

package org::allbinary::logic::control::workflow::request::BasicWorkFlow;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{workFlowDoc} = undef unless exists $self->{workFlowDoc};
    $self->{workFlowName} = undef unless exists $self->{workFlowName};
    $self->{storeName} = undef unless exists $self->{storeName};
}

sub new {
    my ($class, @arguments) = @_;
    return _new0($class, @arguments) if scalar(@arguments) == 0;
    return _new2($class, @arguments) if scalar(@arguments) == 2;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    die "No constructor of BasicWorkFlow takes " . scalar(@arguments) . " arguments";
}


sub _new0 {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{workFlowName} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
        $self->{workFlowDoc} = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::document::DomDocumentHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::document::DomDocumentHelper'))->create();
        my $workFlowNode = $self->{workFlowDoc}->createElement(($java::lang::Object::jloaded{'org::allbinary::logic::control::workflow::WorkFlowData'} // java::lang::Object::jload('org::allbinary::logic::control::workflow::WorkFlowData'))->getInstance()->{WORKFLOW});
        $self->{workFlowDoc}->appendChild($workFlowNode);
    return $self;
}


sub _new2 {
    my ($class, $hashMap, $pageContext) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        my $weblisketSession = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::request::session::WeblisketSession'} // java::lang::Object::jload('org::allbinary::logic::communication::http::request::session::WeblisketSession'))->new($hashMap, $pageContext);
        $self->{storeName} = $weblisketSession->getStoreName();
        my $requestHashMap = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::request::RequestParams'} // java::lang::Object::jload('org::allbinary::logic::communication::http::request::RequestParams'))->new($pageContext)->toHashMap();
        $self->{workFlowName} = $requestHashMap->get(($java::lang::Object::jloaded{'org::allbinary::logic::control::workflow::WorkFlowData'} // java::lang::Object::jload('org::allbinary::logic::control::workflow::WorkFlowData'))->getInstance()->{NAME});
        $self->{workFlowDoc} = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::document::DomDocumentHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::document::DomDocumentHelper'))->create($requestHashMap->get(($java::lang::Object::jloaded{'org::allbinary::logic::control::workflow::WorkFlowData'} // java::lang::Object::jload('org::allbinary::logic::control::workflow::WorkFlowData'))->getInstance()->{DATA}));
    return $self;
}


sub _new1 {
    my ($class, $hashMap) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{workFlowName} = $hashMap->get(($java::lang::Object::jloaded{'org::allbinary::logic::control::workflow::WorkFlowData'} // java::lang::Object::jload('org::allbinary::logic::control::workflow::WorkFlowData'))->getInstance()->{NAME});
        $self->{storeName} = $hashMap->get(($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::StoreFrontData'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::StoreFrontData'))->getInstance()->{NAME});
        $self->{workFlowDoc} = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::document::DomDocumentHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::document::DomDocumentHelper'))->create($hashMap->get(($java::lang::Object::jloaded{'org::allbinary::logic::control::workflow::WorkFlowData'} // java::lang::Object::jload('org::allbinary::logic::control::workflow::WorkFlowData'))->getInstance()->{DATA}));
    return $self;
}


sub getName {
    my ($self) = @_;
        return $self->{workFlowName};
}


sub getStoreName {
    my ($self) = @_;
        return $self->{storeName};
}


sub getKey {
    my ($self) = @_;
        return $self->getName();
}


# throws Exception
sub toVector {
    my ($self) = @_;
        my $values = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        $values->add($self->{workFlowName});
        $values->add($self->{storeName});
        $values->add(($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::document::XmlDocumentHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::document::XmlDocumentHelper'))->toString($self->{workFlowDoc}));
        my $calendar = 'java::util::Calendar'->getInstance();
        my $time = ("" . ("" . ($calendar->getTimeInMillis())));
        $values->add($time);
        $values->add($time);
        return $values;
}


# throws Exception
sub toHashMap {
    my ($self) = @_;
        my $hashMap = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
        $hashMap->put(($java::lang::Object::jloaded{'org::allbinary::logic::control::workflow::WorkFlowData'} // java::lang::Object::jload('org::allbinary::logic::control::workflow::WorkFlowData'))->getInstance()->{NAME}, $self->{workFlowName});
        $hashMap->put(($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::StoreFrontData'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::StoreFrontData'))->getInstance()->{NAME}, $self->{storeName});
        $hashMap->put(($java::lang::Object::jloaded{'org::allbinary::logic::control::workflow::WorkFlowData'} // java::lang::Object::jload('org::allbinary::logic::control::workflow::WorkFlowData'))->getInstance()->{DATA}, ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::document::XmlDocumentHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::document::XmlDocumentHelper'))->toString($self->{workFlowDoc}));
        my $calendar = 'java::util::Calendar'->getInstance();
        my $time = ("" . ("" . ($calendar->getTimeInMillis())));
        $hashMap->put(($java::lang::Object::jloaded{'org::allbinary::business::entry::EntryData'} // java::lang::Object::jload('org::allbinary::business::entry::EntryData'))->getInstance()->{LASTMODIFIED}, $time);
        return $hashMap;
}


sub toXmlNode {
    my ($self, $document) = @_;
        try {
            my $hashMap = $self->toHashMap();
            my $keySet = $hashMap->keySet();
            my $node = $document->createElement(($java::lang::Object::jloaded{'org::allbinary::logic::control::workflow::WorkFlowData'} // java::lang::Object::jload('org::allbinary::logic::control::workflow::WorkFlowData'))->getInstance()->{WORKFLOW});
            my $nameArray = $keySet->toArray();
            my $size = scalar(@{$nameArray});
            for (my $index = 0; $index < $size; $index++) {
                my $name = $nameArray->[$index];
                my $value = $hashMap->get($name);
                $node->appendChild(($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::ModDomHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::ModDomHelper'))->createNameValueNodes($document, $name, $value));
            }
            return $node;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGSERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "toXmlNode()", $e);
            }
            return undef;
            } else { die $jexception; }}
}


sub toXmlDoc {
    my ($self) = @_;
        try {
            return $self->{workFlowDoc};
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGSERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "toXmlDoc()", $e);
            }
            return undef;
            } else { die $jexception; }}
}


sub isValid {
    my ($self) = @_;
        try {
            my $returnBoolean = 1;
            if (!defined($self->{workFlowName})) {
                $returnBoolean = 0;
            }
            return $returnBoolean;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGSERROR})) {
                $self->{logUtil}->put("Failed to validate", $self, $self->{commonStrings}->{IS_VALID}, $e);
            }
            return 0;
            } else { die $jexception; }}
}


sub validationInfo {
    my ($self) = @_;
        try {
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            if (!defined($self->{workFlowName})) {
                $stringBuffer->append("No WorkFlow name specified.");
            }
            return java::lang::Object::jstring($stringBuffer);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEWERROR})) {
                $self->{logUtil}->put("Failed to generate validation error info", $self, "validationInfo()", $e);
            }
            return "Error Getting Validation Info";
            } else { die $jexception; }}
}


sub toValidationInfoDoc {
    my ($self) = @_;
        return undef;
}


sub toValidationInfoNode {
    my ($self, $document) = @_;
        return undef;
}

use java::lang::Object ();
use java::util::Calendar ();
use java::util::HashMap ();
use java::util::Set ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# use javax::servlet::jsp::PageContext ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontData ();
# lazy: use org::allbinary::business::entry::EntryData ();
# lazy: use org::allbinary::data::tree::dom::ModDomHelper ();
# lazy: use org::allbinary::data::tree::dom::document::DomDocumentHelper ();
# lazy: use org::allbinary::data::tree::dom::document::XmlDocumentHelper ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::http::request::RequestParams ();
# lazy: use org::allbinary::logic::communication::http::request::session::WeblisketSession ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::control::workflow::WorkFlowData ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();

1;

