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

package org::allbinary::logic::visual::dhtml::style::StylesValidationFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::logic::visual::dhtml::style::StylesValidationFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
}


sub getInstance_j0 {
    my ($class) = @_;
        return $org::allbinary::logic::visual::dhtml::style::StylesValidationFactory::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


# throws Exception
sub getInstance_j1_1 {
    my ($self, $document) = @_;
        my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
        my $nodeList = $document->getElementsByTagName(($java::lang::Object::jloaded{'org::allbinary::logic::visual::dhtml::style::StylesData'} // java::lang::Object::jload('org::allbinary::logic::visual::dhtml::style::StylesData'))->getInstance()->{NAME});
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
            $self->{logUtil}->putF("Style Present: " . (($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::document::XmlDocumentHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::document::XmlDocumentHelper'))->toString($document) // 'null'), $self, $commonStrings->{GET_INSTANCE});
        }
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
            $self->{logUtil}->putF("Styles Present: " . $nodeList->getLength(), $self, $commonStrings->{GET_INSTANCE});
        }
        for (my $index = 0; $index < $nodeList->getLength(); $index++) {
            my $stylesNode = $nodeList->item($index);
            my $styleNodeList = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomSearchHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomSearchHelper'))->getAllNodes(($java::lang::Object::jloaded{'org::allbinary::logic::visual::dhtml::style::StyleData'} // java::lang::Object::jload('org::allbinary::logic::visual::dhtml::style::StyleData'))->getInstance()->{NAME}, $stylesNode->getChildNodes());
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
                $self->{logUtil}->putF("Number Of Style Nodes Present: " . $styleNodeList->size(), $self, $commonStrings->{GET_INSTANCE});
            }
            for (my $styleNodesIndex = 0; $styleNodesIndex < $styleNodeList->size(); $styleNodesIndex++) {
                my $styleNode = $styleNodeList->get($styleNodesIndex);
                my $cssElementStyleNodeList = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomSearchHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomSearchHelper'))->getAllNodes(($java::lang::Object::jloaded{'org::allbinary::logic::visual::dhtml::style::css::CssElementData'} // java::lang::Object::jload('org::allbinary::logic::visual::dhtml::style::css::CssElementData'))->getInstance()->{NAME}, $styleNode->getChildNodes());
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
                    $self->{logUtil}->putF("Number Of Element Nodes Present: " . $cssElementStyleNodeList->size(), $self, $commonStrings->{GET_INSTANCE});
                }
                return ($java::lang::Object::jloaded{'org::allbinary::logic::visual::dhtml::style::css::CssElementsValidationFactory'} // java::lang::Object::jload('org::allbinary::logic::visual::dhtml::style::css::CssElementsValidationFactory'))->getInstance_jsig_BasicArrayList($cssElementStyleNodeList);
            }
        }
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
            $self->{logUtil}->putF("No Style Present", $self, $commonStrings->{GET_INSTANCE});
        }
        return ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
}
BEGIN { *getInstance_jsig_Document = \&getInstance_j1_1; }


# throws Exception
sub getInstance_j1_2 {
    my ($class, $hashMap) = @_;
        my $stylesDocument = $hashMap->get(($org::allbinary::logic::communication::http::request::NameSpaceRequestParamData::DOCUMENT // java::lang::Object::jstatic('org::allbinary::logic::communication::http::request::NameSpaceRequestParamData', 'DOCUMENT')));
        return 'org::allbinary::logic::visual::dhtml::style::StylesValidationFactory'->getInstance()->getInstance_jsig_Document($stylesDocument);
}
BEGIN { *getInstance_jsig_HashMap = \&getInstance_j1_2; }

sub getInstance {
    my ($invocant, @arguments) = @_;
    return getInstance_j0($invocant, @arguments) if scalar(@arguments) == 0;
    return getInstance_j1($invocant, @arguments) if scalar(@arguments) == 1;
    die "No method getInstance takes " . scalar(@arguments) . " arguments";
}

sub getInstance_j1 {
    my ($invocant, @arguments) = @_;
    return getInstance_j1_1($invocant, @arguments) if 1 && (!defined($arguments[0]) || UNIVERSAL::isa($arguments[0], 'org::w3c::dom::Document'));
    return getInstance_j1_2($invocant, @arguments);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use java::util::HashMap ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::data::tree::dom::DomSearchHelper ();
# lazy: use org::allbinary::data::tree::dom::document::XmlDocumentHelper ();
use org::allbinary::logic::communication::http::request::NameSpaceRequestParamData ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::visual::dhtml::style::css::CssElementData ();
# lazy: use org::allbinary::logic::visual::dhtml::style::css::CssElementsValidationFactory ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
# lazy: use org::w3c::dom::NodeList ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
# lazy: use org::allbinary::logic::visual::dhtml::style::StylesData ();
# lazy: use org::allbinary::logic::visual::dhtml::style::StyleData ();

1;

