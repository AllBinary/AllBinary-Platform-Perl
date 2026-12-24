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

package org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfig;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{ownerTransformInfoInterface} = undef unless exists $self->{ownerTransformInfoInterface};
    $self->{document} = undef unless exists $self->{document};
    $self->{outputTypeName} = undef unless exists $self->{outputTypeName};
}

sub new {
    my ($class, @arguments) = @_;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    return _new2($class, @arguments) if scalar(@arguments) == 2;
    return _new3($class, @arguments) if scalar(@arguments) == 3;
    die "No constructor of TransformInfoObjectConfig takes " . scalar(@arguments) . " arguments";
}


sub _new1 {
    my ($class, $transformInfoInterface) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{ownerTransformInfoInterface} = $transformInfoInterface;
        $self->createDocument();
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            $stringBuffer->append("TransformInfo: ");
            if (defined($self->{ownerTransformInfoInterface})) {
                $stringBuffer->append($self->{ownerTransformInfoInterface}->getName());
            } else {
                $stringBuffer->append("No Owner!?#\@");
            }
            $stringBuffer->append("\nConstructed with document: ");
            $stringBuffer->append(java::lang::Object::jstring($self));
            $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "Constructor(TransformInfoInterface)");
        }
    return $self;
}


sub _new2 {
    my ($class, $transformInfoInterface, $document) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{ownerTransformInfoInterface} = $transformInfoInterface;
        $self->{document} = $document;
        my $node = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomSearchHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomSearchHelper'))->getNodeNoThrow(($java::lang::Object::jloaded{'org::allbinary::logic::io::OutputTypeData'} // java::lang::Object::jload('org::allbinary::logic::io::OutputTypeData'))->getInstance()->{NAME}, $self->getRootNode()->getChildNodes());
        if (defined($node)) {
            $self->setOutputTypeName(($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomNodeHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomNodeHelper'))->getTextNodeValue($node));
        }
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            $stringBuffer->append("TransformInfo: ");
            if (defined($self->{ownerTransformInfoInterface})) {
                $stringBuffer->append($self->{ownerTransformInfoInterface}->getName());
            } else {
                $stringBuffer->append("No Owner!?#\@");
            }
            $stringBuffer->append("\nConstructed with document: ");
            $stringBuffer->append(java::lang::Object::jstring($self));
            $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "Constructor(TransformInfoInterface, Document)");
        }
    return $self;
}


sub _new3 {
    my ($class, $transformInfoInterface, $name, $type) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{ownerTransformInfoInterface} = $transformInfoInterface;
        $self->createDocument();
        my $configNameAttr = $self->{document}->createAttribute(($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigData'))->getInstance()->{NAME});
        $configNameAttr->setValue($name);
        my $objectConfigNode = $self->{document}->getElementsByTagName(($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigData'))->getInstance()->{NAME})->item(0);
        $objectConfigNode->appendChild($configNameAttr);
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            $stringBuffer->append("TransformInfo: ");
            if (defined($self->{ownerTransformInfoInterface})) {
                $stringBuffer->append($self->{ownerTransformInfoInterface}->getName());
            } else {
                $stringBuffer->append("No Owner!?#\@");
            }
            $stringBuffer->append("\nConstructed with document: ");
            $stringBuffer->append(java::lang::Object::jstring($self));
            $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "Constructor(TransformInfoInterface, name, type)");
        }
    return $self;
}


sub createDocument {
    my ($self) = @_;
        $self->{document} = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::document::DomDocumentHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::document::DomDocumentHelper'))->create();
        my $objectConfigNode = $self->{document}->createElement(($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigData'))->getInstance()->{NAME});
        $self->{document}->appendChild($objectConfigNode);
}


sub getTransformInfoInterface {
    my ($self) = @_;
        return $self->{ownerTransformInfoInterface};
}


# throws Exception
sub toXmlDoc {
    my ($self) = @_;
        return $self->{document};
}


sub setDocument {
    my ($self, $document) = @_;
        $self->{document} = $document;
}


sub containsView {
    my ($self, $transformInfoInterface) = @_;
        my $objectConfigNode = $self->{document}->getElementsByTagName(($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigData'))->getInstance()->{NAME})->item(0);
        my $viewNodeList = $objectConfigNode->getChildNodes();
        my $numberOfViews = $viewNodeList->getLength();
        for (my $index = 0; $index < $numberOfViews; $index++) {
            my $viewNode = $viewNodeList->item($index);
            my $viewAttributes = $viewNode->getAttributes();
            my $attrNode = $viewAttributes->getNamedItem(($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::TransformInfoData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::TransformInfoData'))->getInstance()->{NAME});
            if (($transformInfoInterface->getName() cmp $attrNode->getValue()) == 0) {
                return 1;
            }
        }
        return 0;
}


# throws Exception
sub getTemplateAttributes {
    my ($self) = @_;
        my $componentNode = $self->{document}->getElementsByTagName(($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigData'))->getInstance()->{NAME})->item(0);
        return $componentNode->getAttributes();
}


# throws Exception
sub getName {
    my ($self) = @_;
        my $attrNode = $self->getTemplateAttributes()->getNamedItem(($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigData'))->getInstance()->{NAME});
        return $attrNode->getValue();
}


# throws Exception
sub setName {
    my ($self, $name) = @_;
        my $attrNode = $self->getTemplateAttributes()->getNamedItem(($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigData'))->getInstance()->{NAME});
        $attrNode->setValue($name);
}


# throws Exception
sub getNodeVector {
    my ($self, $nodeName) = @_;
        my $componentsNodeList = $self->{document}->getElementsByTagName($nodeName);
        if (defined($componentsNodeList) && $componentsNodeList->getLength() > 0) {
            my $viewNodeVector = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomSearchHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomSearchHelper'))->getAllNodes(($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::TransformInfoData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::TransformInfoData'))->getInstance()->{NAME}, $componentsNodeList->item(0)->getChildNodes());
            my $numberOfViews = $viewNodeVector->size();
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
                my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
                $stringBuffer->append("Number Of ");
                $stringBuffer->append($nodeName);
                $stringBuffer->append(" Nodes: ");
                $stringBuffer->appendint($numberOfViews);
                $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "getNodeVector(nodename)");
            }
            return $viewNodeVector;
        }
        return ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
}


# throws Exception
sub getTransformDomNodes_j1 {
    my ($self, $nodeName) = @_;
        my $viewVector = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        my $viewNodeVector = $self->getNodeVector($nodeName);
        my $size = $viewNodeVector->size();
        for (my $index = 0; $index < $size; $index++) {
            my $viewNode = $viewNodeVector->get($index);
            $viewVector->add(($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::TransformInfoDomNode'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::TransformInfoDomNode'))->_new1_1($viewNode));
        }
        return $viewVector;
}


# throws Exception
sub getTransforms_j1 {
    my ($self, $nodeName) = @_;
        my $viewVector = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        my $viewNodeVector = $self->getNodeVector($nodeName);
        my $size = $viewNodeVector->size();
        for (my $index = 0; $index < $size; $index++) {
            my $viewNode = $viewNodeVector->get($index);
            $viewVector->add(($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::TransformInfoDomNode'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::TransformInfoDomNode'))->_new1_1($viewNode)->getTransformInfoInterface());
        }
        return $viewVector;
}


# throws Exception
sub getTransformsGroup {
    my ($self, $group) = @_;
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
            $self->{logUtil}->putF("Started: " . ($group // 'null'), $self, "getTransformsGroup()");
        }
        my $viewVector = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        my $GROUP = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::TransformInfosData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::TransformInfosData'))->getInstance()->{GROUP};
        my $componentsNodeList = $self->{document}->getElementsByTagName($GROUP);
        if (defined($componentsNodeList) && $componentsNodeList->getLength() > 0) {
            my $componentsNode = $componentsNodeList->item(0);
            my $length = $componentsNodeList->getLength();
            for (my $index = 0; $index < $length; $index++) {
                my $node = $componentsNodeList->item($index);
                my $attributes = $node->getAttributes();
                my $attrNode = $attributes->getNamedItem($GROUP);
                my $value = $attrNode->getValue();
                if (($value cmp $group) == 0) {
                    $componentsNode = $node;
                    last;
                }
            }
            my $viewNodeVector = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomSearchHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomSearchHelper'))->getAllNodes(($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::TransformInfoData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::TransformInfoData'))->getInstance()->{NAME}, $componentsNode->getChildNodes());
            my $numberOfViews = $viewNodeVector->size();
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
                $self->{logUtil}->putF("Number Of Nodes: " . $numberOfViews, $self, "getTransformsGroup()");
            }
            my $size = $viewNodeVector->size();
            for (my $index = 0; $index < $size; $index++) {
                my $viewNode = $viewNodeVector->get($index);
                $viewVector->add(($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::TransformInfoDomNode'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::TransformInfoDomNode'))->_new1_1($viewNode));
            }
        } else {
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
                if (!defined($componentsNodeList)) {
                    $self->{logUtil}->putF("Number Of Nodes: NULL", $self, "getTransformsGroup()");
                } else {
                    $self->{logUtil}->putF("Number Of Nodes: 0", $self, "getTransformsGroup()");
                }
            }
        }
        return $viewVector;
}


# throws Exception
sub getTransformDomNodes_j0 {
    my ($self) = @_;
        return $self->getTransformDomNodes(($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::TransformInfosData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::TransformInfosData'))->getInstance()->{GROUP});
}

sub getTransformDomNodes {
    my ($invocant, @arguments) = @_;
    return getTransformDomNodes_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return getTransformDomNodes_j0($invocant, @arguments) if scalar(@arguments) == 0;
    die "No method getTransformDomNodes takes " . scalar(@arguments) . " arguments";
}


# throws Exception
sub getTransforms_j0 {
    my ($self) = @_;
        return $self->getTransforms(($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::TransformInfosData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::TransformInfosData'))->getInstance()->{NAME});
}

sub getTransforms {
    my ($invocant, @arguments) = @_;
    return getTransforms_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return getTransforms_j0($invocant, @arguments) if scalar(@arguments) == 0;
    die "No method getTransforms takes " . scalar(@arguments) . " arguments";
}


# throws Exception
sub getGroupTransforms {
    my ($self) = @_;
        return $self->getTransforms(($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::TransformInfosData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::TransformInfosData'))->getInstance()->{GROUP});
}


# throws Exception
sub getParentTransforms {
    my ($self) = @_;
        return $self->getTransforms(($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::TransformInfoData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::TransformInfoData'))->getInstance()->{PARENT});
}


sub getRootNode {
    my ($self) = @_;
        return $self->{document}->getElementsByTagName(($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigData'))->getInstance()->{NAME})->item(0);
}


sub setOutputTypeName {
    my ($self, $outputTypeName) = @_;
        $self->{outputTypeName} = $outputTypeName;
}


# throws Exception
sub getOutputTypeName {
    my ($self) = @_;
        return $self->{outputTypeName};
}


# throws Exception
sub getInputOutputTypeName {
    my ($self) = @_;
        my $node = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomSearchHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomSearchHelper'))->getNode(($java::lang::Object::jloaded{'org::allbinary::logic::io::InputOutputTypeData'} // java::lang::Object::jload('org::allbinary::logic::io::InputOutputTypeData'))->getInstance()->{NAME}, $self->getRootNode()->getChildNodes());
        return ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomNodeHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomNodeHelper'))->getTextNodeValue($node);
}


# throws Exception
sub getInputOutputTypeFile {
    my ($self) = @_;
        my $node = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomSearchHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomSearchHelper'))->getNode(($java::lang::Object::jloaded{'org::allbinary::logic::io::InputOutputTypeData'} // java::lang::Object::jload('org::allbinary::logic::io::InputOutputTypeData'))->getInstance()->{FILE}, $self->getRootNode()->getChildNodes());
        return ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomNodeHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomNodeHelper'))->getTextNodeValue($node);
}


# throws Exception
sub getImportUriPath {
    my ($self) = @_;
        my $node = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomSearchHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomSearchHelper'))->getNode(($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::template::XslData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::template::XslData'))->getInstance()->{ROOT_IMPORT_URI}, $self->getRootNode()->getChildNodes());
        return ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomNodeHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomNodeHelper'))->getTextNodeValue($node);
}


sub toString {
    my ($self) = @_;
        try {
            if (defined($self->{document})) {
                return ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::document::XmlDocumentHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::document::XmlDocumentHelper'))->toString($self->{document});
            } else {
                return undef;
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEWERROR})) {
                $self->{logUtil}->putF("DOM Document error", $self, $self->{commonStrings}->{TOSTRING});
            }
            return undef;
            } else { die $jexception; }}
}

use java::lang::Object ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::data::tree::dom::DomNodeHelper ();
# lazy: use org::allbinary::data::tree::dom::DomSearchHelper ();
# lazy: use org::allbinary::data::tree::dom::document::DomDocumentHelper ();
# lazy: use org::allbinary::data::tree::dom::document::XmlDocumentHelper ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::io::InputOutputTypeData ();
# lazy: use org::allbinary::logic::io::OutputTypeData ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoData ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoDomNode ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoInterface ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfosData ();
# lazy: use org::allbinary::logic::visual::transform::template::XslData ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::w3c::dom::Attr ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::NamedNodeMap ();
# lazy: use org::w3c::dom::Node ();
# lazy: use org::w3c::dom::NodeList ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigInterface ();
# lazy: use org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigData ();

1;

