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

package org::allbinary::logic::visual::dhtml::style::css::CssElementView;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::data::tree::dom::DomNodeInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{TITLE} = "title";
    $self->{DESCRIPTION} = "description";
    $self->{value} = undef unless exists $self->{value};
    $self->{title} = undef unless exists $self->{title};
    $self->{description} = undef unless exists $self->{description};
    $self->{cssElementVector} = undef unless exists $self->{cssElementVector};
    $self->{cssPropertyVector} = undef unless exists $self->{cssPropertyVector};
}

sub new {
    my ($class, @arguments) = @_;
    return _new0($class, @arguments) if scalar(@arguments) == 0;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    die "No constructor of CssElementView takes " . scalar(@arguments) . " arguments";
}


sub _new0 {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{cssPropertyVector} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        my $stringUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance();
        $self->{title} = $stringUtil->{EMPTY_STRING};
        $self->{description} = $stringUtil->{EMPTY_STRING};
        $self->{value} = $stringUtil->{EMPTY_STRING};
    return $self;
}


sub _new1 {
    my ($class, $node) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        try {
            my $valueNode = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomSearchHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomSearchHelper'))->getNode(($org::allbinary::data::tree::dom::DomData::VALUE // java::lang::Object::jstatic('org::allbinary::data::tree::dom::DomData', 'VALUE')), $node->getChildNodes());
            $self->{value} = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomNodeHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomNodeHelper'))->getTextNodeValue($valueNode);
            my $titleValueNode = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomSearchHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomSearchHelper'))->getNodeNoThrow($self->{TITLE}, $node->getChildNodes());
            if (defined($titleValueNode)) {
                $self->{title} = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomNodeHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomNodeHelper'))->getTextNodeValue($titleValueNode);
            } else {
                my $stringUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance();
                $self->{title} = $stringUtil->{EMPTY_STRING};
            }
            my $descriptionValueNode = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomSearchHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomSearchHelper'))->getNodeNoThrow($self->{DESCRIPTION}, $node->getChildNodes());
            if (defined($descriptionValueNode)) {
                $self->{description} = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomNodeHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomNodeHelper'))->getTextNodeValue($descriptionValueNode);
            } else {
                $self->{description} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
            }
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
                $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append("Value: ")->append($self->{value})->append("\nTitle: ")->append($self->{title})->append("\nDescription: ")->append($self->{description})), $self, $self->{commonStrings}->{CONSTRUCTOR});
            }
            my $cssElementStyleNodeVector = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomSearchHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomSearchHelper'))->getAllNodes(($java::lang::Object::jloaded{'org::allbinary::logic::visual::dhtml::style::css::CssElementData'} // java::lang::Object::jload('org::allbinary::logic::visual::dhtml::style::css::CssElementData'))->getInstance()->{NAME}, $node->getChildNodes());
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
                $self->{logUtil}->putF("Child Css Elements: " . $cssElementStyleNodeVector->size(), $self, "CssElementView()");
            }
            $self->{cssElementVector} = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::dhtml::style::css::CssElementsValidationFactory'} // java::lang::Object::jload('org::allbinary::logic::visual::dhtml::style::css::CssElementsValidationFactory'))->getInstance_jsig_BasicArrayList($cssElementStyleNodeVector);
            my $nodeList = $node->getChildNodes();
            $self->{cssPropertyVector} = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::dhtml::style::css::property::CssPropertiesValidationFactory'} // java::lang::Object::jload('org::allbinary::logic::visual::dhtml::style::css::property::CssPropertiesValidationFactory'))->getInstance_jsig_NodeList($nodeList);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEWERROR})) {
                $self->{logUtil}->put(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append("Value: ")->append($self->{value})->append("\nTitle: ")->append($self->{title})->append("\nDescription: ")->append($self->{description})), $self, $self->{commonStrings}->{CONSTRUCTOR}, $e);
            }
            die java::lang::Throwable::jnew('java::lang::Exception', "CssElementView");
            } else { die $jexception; }}
    return $self;
}


sub getValue {
    my ($self) = @_;
        return $self->{value};
}


sub toHashMap {
    my ($self) = @_;
        my $hashMap = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
        $hashMap->put(($org::allbinary::data::tree::dom::DomData::VALUE // java::lang::Object::jstatic('org::allbinary::data::tree::dom::DomData', 'VALUE')), $self->{value});
        $hashMap->put($self->{TITLE}, $self->{title});
        $hashMap->put($self->{DESCRIPTION}, $self->{description});
        return $hashMap;
}


# throws Exception
sub toXmlNode {
    my ($self, $document) = @_;
        my $hashMap = $self->toHashMap();
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
            $self->{logUtil}->putF("CssView HashMap: " . (java::lang::Object::jstring($hashMap) // 'null'), $self, "toXmlNode");
        }
        my $node = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::ModDomHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::ModDomHelper'))->createNodeWithValueNodes($document, ($java::lang::Object::jloaded{'org::allbinary::logic::visual::dhtml::style::css::CssElementData'} // java::lang::Object::jload('org::allbinary::logic::visual::dhtml::style::css::CssElementData'))->getInstance()->{NAME}, $hashMap);
        my $size = $self->{cssPropertyVector}->size();
        for (my $index = 0; $index < $size; $index++) {
            my $cssPropertyDomNodeInterface = $self->{cssPropertyVector}->get($index);
            $node->appendChild($cssPropertyDomNodeInterface->toXmlNode($document));
        }
        my $size2 = $self->{cssElementVector}->size();
        for (my $index = 0; $index < $size2; $index++) {
            my $cssElementDomNodeInterface = $self->{cssElementVector}->get($index);
            $node->appendChild($cssElementDomNodeInterface->toXmlNode($document));
        }
        return $node;
}

use java::lang::Object ();
use java::util::HashMap ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
use org::allbinary::data::tree::dom::DomData ();
# lazy: use org::allbinary::data::tree::dom::DomNodeHelper ();
use org::allbinary::data::tree::dom::DomNodeInterface ();
# lazy: use org::allbinary::data::tree::dom::DomSearchHelper ();
# lazy: use org::allbinary::data::tree::dom::ModDomHelper ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::visual::dhtml::style::css::property::CssPropertiesValidationFactory ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
# lazy: use org::w3c::dom::NodeList ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
# lazy: use org::allbinary::logic::visual::dhtml::style::css::CssElementData ();
# lazy: use org::allbinary::logic::visual::dhtml::style::css::CssElementsValidationFactory ();

1;

