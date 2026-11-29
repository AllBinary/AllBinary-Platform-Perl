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

#containing string values and other hashmaps of the like
package org::allbinary::logic::communication::http::request::NameSpaceRequestParams;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use Scalar::Util ();
use parent -norequire,'org::allbinary::logic::communication::http::request::RequestParams';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = 'org::allbinary::logic::communication::log::LogUtil'->getInstance();
}

sub new {
    my ($class, @arguments) = @_;
    return _new0($class, @arguments) if scalar(@arguments) == 0;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    die "No constructor of NameSpaceRequestParams takes " . scalar(@arguments) . " arguments";
}

sub _new1 {
    my ($class, @arguments) = @_;
    return _new1_1($class, @arguments) if 1 && (!defined($arguments[0]) || (ref($arguments[0]) && ref($arguments[0]) ne 'ARRAY'));
    return _new1_2($class, @arguments);
}


sub _new0 {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        # super(...) made $self above
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'->getInstance()->{HTTPREQUEST})) {
            $self->{logUtil}->putF("Constructing empty", $self, $self->{commonStrings}->{CONSTRUCTOR});
        }
    return $self;
}


sub _new1_1 {
    my ($class, $httpServletRequest) = @_;
    my $self = $class->SUPER::new($httpServletRequest);
    _init_fields($self);
        # super(...) made $self above
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'->getInstance()->{HTTPREQUEST})) {
            $self->{logUtil}->putF("Constructing from HttpServletRequest", $self, $self->{commonStrings}->{CONSTRUCTOR});
        }
    return $self;
}


sub _new1_2 {
    my ($class, $pageContext) = @_;
    my $self = $class->SUPER::new($pageContext);
    _init_fields($self);
        # super(...) made $self above
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'->getInstance()->{HTTPREQUEST})) {
            $self->{logUtil}->putF("Constructing from PageContext", $self, $self->{commonStrings}->{CONSTRUCTOR});
        }
    return $self;
}


# throws Exception
sub createPackageNode {
    my ($self, $document, $packageName, $packagePropertiesHashMap) = @_;
    return $self->SUPER::createPackageNode(@_[1..$#_]) if (@_ != 4 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::w3c::dom::Document'))) && __PACKAGE__->can('SUPER::createPackageNode');
        my $node = $document->createElement($packageName);
        my $propertyKeySet = $packagePropertiesHashMap->keySet();
        my $propertyKeySetArray = $propertyKeySet->toArray();
        my $size = scalar(@{$propertyKeySetArray});
        for (my $index = 0; $index < $size; $index++) {
            my $propertyName = $propertyKeySetArray->[$index];
            my $propertyValue = $packagePropertiesHashMap->get($propertyName);
            my $propertyNode = 'org::allbinary::data::tree::dom::ModDomHelper'->createTextNode($document, $propertyName, $propertyValue);
            $node->appendChild($propertyNode);
        }
        return $node;
}


# throws Exception
sub createPackageMultiNode {
    my ($self, $document, $nameSpaceRequestParam, $packageName, $packagePropertiesHashMap) = @_;
    return $self->SUPER::createPackageMultiNode(@_[1..$#_]) if (@_ != 5 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::w3c::dom::Document'))) && __PACKAGE__->can('SUPER::createPackageMultiNode');
        my $beginIndex = index($packageName, "[");
        my $indexValue = substr($packageName, $beginIndex + 1, (length($packageName) - 1) - ($beginIndex + 1));
        my $multiElementPackage = substr($packageName, 0, ($beginIndex) - (0));
        my $selectedValue = $nameSpaceRequestParam->getValue();
        my $propertyValue = $packagePropertiesHashMap->get(($org::allbinary::data::tree::dom::DomData::VALUE // java::lang::Object::jstatic('org::allbinary::data::tree::dom::DomData', 'VALUE')));
        if (($propertyValue cmp ($org::allbinary::logic::communication::http::request::NameSpaceRequestParamData::VALUE // java::lang::Object::jstatic('org::allbinary::logic::communication::http::request::NameSpaceRequestParamData', 'VALUE'))) != 0) {
            $selectedValue = $propertyValue;
        }
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'->getInstance()->{HTTPREQUEST})) {
            $self->{logUtil}->putF("\nAppending Multinode Element: " . $multiElementPackage . "[" . $indexValue . "] " . $selectedValue, $self, "createPackageMultiNode");
        }
        my $nextNode = 'org::allbinary::data::tree::dom::ModDomHelper'->createNameValueNodes($document, $multiElementPackage, $selectedValue);
        my $indexNode = 'org::allbinary::data::tree::dom::ModDomHelper'->createTextNode($document, ($org::allbinary::data::tree::dom::DomData::INDEX // java::lang::Object::jstatic('org::allbinary::data::tree::dom::DomData', 'INDEX')), $indexValue);
        $nextNode->appendChild($indexNode);
        return $nextNode;
}


# throws Exception
sub getRootNode {
    my ($self, $rootElementPackage, $packagePropertiesHashMap, $document) = @_;
    return $self->SUPER::getRootNode(@_[1..$#_]) if (@_ != 4 || (defined($_[3]) && !UNIVERSAL::isa($_[3], 'org::w3c::dom::Document'))) && __PACKAGE__->can('SUPER::getRootNode');
        my $rootNode = 'org::allbinary::data::tree::dom::DomSearchHelper'->getNodeNoThrow($rootElementPackage, $document->getChildNodes());
        if (!defined($rootNode)) {
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'->getInstance()->{HTTPREQUEST})) {
                $self->{logUtil}->putF("\nAppending Document Root: " . "\nElementName: " . $rootElementPackage . "\nProperties: " . java::lang::Object::jstring($packagePropertiesHashMap), $self, "getRootNode");
            }
            my $node = $self->createPackageNode($document, $rootElementPackage, $packagePropertiesHashMap);
            $document->appendChild($node);
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'->getInstance()->{HTTPREQUEST})) {
                $self->{logUtil}->putF("\nAppended Document Created: " . 'org::allbinary::data::tree::dom::document::XmlDocumentHelper'->toString($document), $self, "getRootNode");
            }
            return $node;
        } else {
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'->getInstance()->{HTTPREQUEST})) {
                $self->{logUtil}->putF("\nUsing Existing Root Node", $self, "getRootNode");
            }
            return $rootNode;
        }
}


# throws Exception
sub addNewProperties {
    my ($self, $document, $node, $nextPackagePropertiesHashMap) = @_;
    return $self->SUPER::addNewProperties(@_[1..$#_]) if (@_ != 4 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::w3c::dom::Document')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::w3c::dom::Node'))) && __PACKAGE__->can('SUPER::addNewProperties');
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'->getInstance()->{HTTPREQUEST})) {
            $self->{logUtil}->putF(java::lang::Object::jstring('org::allbinary::logic::string::StringMaker'->new()->append("\nAdding Any New Properties: ")->append(java::lang::Object::jstring($nextPackagePropertiesHashMap))->append("\nto node: ")->append($node->getNodeName())), $self, "addNewProperties");
        }
        my $propertyNameSet = $nextPackagePropertiesHashMap->keySet();
        my $propertyNameSetArray = $propertyNameSet->toArray();
        my $size = scalar(@{$propertyNameSetArray});
        for (my $index = 0; $index < $size; $index++) {
            my $nextPropertyName = $propertyNameSetArray->[$index];
            my $propertyValue = 'org::allbinary::logic::string::StringUtil'->getInstance()->getNonNull($nextPackagePropertiesHashMap->get($nextPropertyName));
            my $valueNode = 'org::allbinary::data::tree::dom::DomSearchHelper'->getNodeNoThrow($nextPropertyName, $node->getChildNodes());
            if (defined($valueNode)) {
                my $existingElementNodeTextNodeValue = 'org::allbinary::data::tree::dom::DomNodeHelper'->getTextNodeValue($valueNode);
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'->getInstance()->{HTTPREQUEST})) {
                    $self->{logUtil}->putF("\nIf property: \"" . $nextPropertyName . " is the same as:\n" . "Node: " . $node->getNodeName() . " then: " . $propertyValue . "==" . $existingElementNodeTextNodeValue, $self, "addNewProperties");
                }
                if (($propertyValue cmp $existingElementNodeTextNodeValue) != 0) {
                    if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'->getInstance()->{HTTPREQUEST})) {
                        $self->{logUtil}->putF("At least one Property from NameSpaceRequest Package was different from Node", $self, "addNewProperties");
                    }
                    die ("Property Modifications Should Not Occur");
                }
            } else {
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'->getInstance()->{HTTPREQUEST})) {
                    $self->{logUtil}->putF("Adding a new Property: " . $nextPropertyName . "=" . $propertyValue, $self, "addNewProperties");
                }
                my $newPropertyNode = 'org::allbinary::data::tree::dom::ModDomHelper'->createTextNode($document, $nextPropertyName, $propertyValue);
                $node->appendChild($newPropertyNode);
            }
        }
        return $node;
}


# throws Exception
sub isElementValueTextNodeEqual {
    my ($self, $nextPackagePropertiesHashMap, $node) = @_;
    return $self->SUPER::isElementValueTextNodeEqual(@_[1..$#_]) if (@_ != 3 || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::w3c::dom::Node'))) && __PACKAGE__->can('SUPER::isElementValueTextNodeEqual');
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'->getInstance()->{HTTPREQUEST})) {
            $self->{logUtil}->putF("\nComparing the value property in: " . java::lang::Object::jstring($nextPackagePropertiesHashMap) . "\nto node child leaves of node: " . $node->getNodeName(), $self, "isElementValueTextNodeEqual");
        }
        my $propertyValue = $nextPackagePropertiesHashMap->get(($org::allbinary::data::tree::dom::DomData::VALUE // java::lang::Object::jstatic('org::allbinary::data::tree::dom::DomData', 'VALUE')));
        my $valueNode = 'org::allbinary::data::tree::dom::DomSearchHelper'->getNodeNoThrow(($org::allbinary::data::tree::dom::DomData::VALUE // java::lang::Object::jstatic('org::allbinary::data::tree::dom::DomData', 'VALUE')), $node->getChildNodes());
        if (defined($valueNode)) {
            my $existingElementNodeTextNodeValue = 'org::allbinary::data::tree::dom::DomNodeHelper'->getTextNodeValue($valueNode);
            if (($propertyValue cmp $existingElementNodeTextNodeValue) == 0) {
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'->getInstance()->{HTTPREQUEST})) {
                    $self->{logUtil}->putF("Value Node is the same", $self, "isElementValueTextNodeEqual");
                }
                return 1;
            }
        } else {
            return 1;
        }
        return 0;
}


# throws Exception
sub isElementValueTextNodeUnique {
    my ($self, $nextPackagePropertiesHashMap, $elementNodeVector) = @_;
    return $self->SUPER::isElementValueTextNodeUnique(@_[1..$#_]) if (@_ != 3 || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::util::BasicArrayList'))) && __PACKAGE__->can('SUPER::isElementValueTextNodeUnique');
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'->getInstance()->{HTTPREQUEST})) {
            $self->{logUtil}->putF("\nComparing Properties of: " . $elementNodeVector->size() . " Nodes", $self, "isElementValueTextNodeUnique");
        }
        my $size = $elementNodeVector->size();
        for (my $index = 0; $index < $size; $index++) {
            my $existingElementNode = $elementNodeVector->get($index);
            if ($self->isElementValueTextNodeEqual($nextPackagePropertiesHashMap, $existingElementNode)) {
                return unpack('l', pack('L', ($index) & 0xffffffff));
            }
        }
        return unpack('l', pack('L', (-1) & 0xffffffff));
}


# throws Exception
sub addChildren {
    my ($self, $document, $rootNode, $nameSpaceRequestParam) = @_;
    return $self->SUPER::addChildren(@_[1..$#_]) if (@_ != 4 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::w3c::dom::Document')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::w3c::dom::Node'))) && __PACKAGE__->can('SUPER::addChildren');
        my $node = $rootNode;
        my $packageVector = $nameSpaceRequestParam->getPackages();
        my $size = $packageVector->size();
        for (my $index = 1; $index < $size; $index++) {
            my $nextPackageName = $packageVector->get($index);
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'->getInstance()->{HTTPREQUEST})) {
                $self->{logUtil}->putF(java::lang::Object::jstring('org::allbinary::logic::string::StringMaker'->new()->append("\nTrying to Add Child to Node: ")->append($node->getNodeName())->append("\nwith new PackageName: ")->append($nextPackageName)), $self, "addChildren");
            }
            my $nextPackagePropertiesHashMap = $nameSpaceRequestParam->getPackageProperties($index);
            my $elementNodeVector = 'org::allbinary::data::tree::dom::DomSearchHelper'->getAllNodesNoThrow($nextPackageName, $node->getChildNodes());
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'->getInstance()->{HTTPREQUEST})) {
                $self->{logUtil}->putF("\nDocument Contains " . $elementNodeVector->size() . " Node(s) With Same Name", $self, "addChildren");
            }
            my $isElementValueTextNodeUniqueIndex = $self->isElementValueTextNodeUnique($nextPackagePropertiesHashMap, $elementNodeVector);
            if (($elementNodeVector->size() == 0 || $isElementValueTextNodeUniqueIndex == -1) && !((substr($nextPackageName, -length('org::allbinary::string::CommonSeps'->getInstance()->{BRACKET_CLOSE})) eq 'org::allbinary::string::CommonSeps'->getInstance()->{BRACKET_CLOSE}))) {
                my $nextNode = $self->createPackageNode($document, $nextPackageName, $nextPackagePropertiesHashMap);
                $node->appendChild($nextNode);
                $node = $nextNode;
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'->getInstance()->{HTTPREQUEST})) {
                    $self->{logUtil}->putF("\nAppended Package: " . $node->getNodeName(), $self, "addChildren");
                    $self->{logUtil}->putF("\nAppended Document Created: " . 'org::allbinary::data::tree::dom::document::XmlDocumentHelper'->toString($document), $self, "addChildren");
                }
            } elsif ((substr($nextPackageName, -length('org::allbinary::string::CommonSeps'->getInstance()->{BRACKET_CLOSE})) eq 'org::allbinary::string::CommonSeps'->getInstance()->{BRACKET_CLOSE})) {
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'->getInstance()->{HTTPREQUEST})) {
                    $self->{logUtil}->putF("Package is MultiNode: just append", $self, "addChildren");
                }
                my $nextNode = $self->createPackageMultiNode($document, $nameSpaceRequestParam, $nextPackageName, $nextPackagePropertiesHashMap);
                $node->appendChild($nextNode);
                $node = $nextNode;
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'->getInstance()->{HTTPREQUEST})) {
                    $self->{logUtil}->putF("\nAppended Multinode Element: " . 'org::allbinary::data::tree::dom::document::XmlDocumentHelper'->toString($document), $self, "addChildren");
                }
            } else {
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'->getInstance()->{HTTPREQUEST})) {
                    $self->{logUtil}->putF("Value Node already exists: Now compare (properties to leaf nodes)", $self, "addChildren");
                }
                my $nodeNameDuplicateNode = $elementNodeVector->get($isElementValueTextNodeUniqueIndex);
                $node = $self->addNewProperties($document, $nodeNameDuplicateNode, $nextPackagePropertiesHashMap);
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'->getInstance()->{HTTPREQUEST})) {
                    $self->{logUtil}->putF("\nDuplicate Node Found: Moving to next child ^", $self, "addChildre");
                }
            }
        }
        return $document;
}


# throws Exception
sub addNameSpace {
    my ($self, $key, $value, $document) = @_;
    return $self->SUPER::addNameSpace(@_[1..$#_]) if (@_ != 4 || (defined($_[3]) && !UNIVERSAL::isa($_[3], 'org::w3c::dom::Document'))) && __PACKAGE__->can('SUPER::addNameSpace');
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'->getInstance()->{HTTPREQUEST})) {
            $self->{logUtil}->putF(java::lang::Object::jstring('org::allbinary::logic::string::StringMaker'->new()->append("NameSpace key: ")->append($key)->append(" Value: ")->append($value)), $self, "addNameSpace");
        }
        my $nameSpaceRequestParam = 'org::allbinary::logic::communication::http::request::NameSpaceRequestParam'->new($key, $value);
        my $packageVector = $nameSpaceRequestParam->getPackages();
        my $size = $packageVector->size();
        for (my $index = 0; $index < $size; $index++) {
            my $packageName = $packageVector->get($index);
            my $packagePropertiesHashMap = $nameSpaceRequestParam->getPackageProperties($packageVector->indexOf($packageName));
            my $rootNode = $self->getRootNode($packageName, $packagePropertiesHashMap, $document);
            if ($index < $size - 1) {
                return $self->addChildren($document, $rootNode, $nameSpaceRequestParam);
            }
        }
        return $document;
}


# throws Exception
sub toHashMap {
    my ($self) = @_;
    return $self->SUPER::toHashMap(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toHashMap');
        my $document = 'org::allbinary::data::tree::dom::document::DomDocumentHelper'->create();
        my $hashMap = 'org::allbinary::logic::StdUtil'->getInstance()->createHashMap();
        my $keys = $self->getMap()->keySet();
        my $keyArray = $keys->toArray();
        my $keySize = scalar(@{$keyArray});
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'->getInstance()->{HTTPREQUEST})) {
            $self->{logUtil}->putF("NameSpace Request Size: " . $keys->size(), $self, "toHashMap");
        }
        for (my $i = 0; $i < $keySize; $i++) {
            my $key = $keyArray->[$i];
            my $anyType = $self->getMap()->get($key);
            my $className = ref($anyType);
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'->getInstance()->{HTTPREQUEST})) {
                $self->{logUtil}->putF("Request Param Class: " . $className, $self, "toHashMap");
            }
            if ((Scalar::Util::blessed($self->getMap()->get($key)) && $self->getMap()->get($key)->isa('String'))) {
                my $value = $self->getMap()->get($key);
                if (index($key, ($org::allbinary::logic::communication::http::request::NameSpaceRequestParamData::NAME // java::lang::Object::jstatic('org::allbinary::logic::communication::http::request::NameSpaceRequestParamData', 'NAME'))) < 0) {
                    if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'->getInstance()->{HTTPREQUEST})) {
                        $self->{logUtil}->putF("Not NameSpace key: " . $key . " Value: " . $value, $self, "toHashMap()");
                    }
                    $hashMap->put(("" . $key), ("" . $value));
                } else {
                    $document = $self->addNameSpace(("" . $key), ("" . $value), $document);
                }
            } elsif ((Scalar::Util::blessed($self->getMap()->get($key)) && $self->getMap()->get($key)->isa('ARRAY'))) {
                my $values = $self->getMap()->get($key);
                if (index($key, ($org::allbinary::logic::communication::http::request::NameSpaceRequestParamData::NAME // java::lang::Object::jstatic('org::allbinary::logic::communication::http::request::NameSpaceRequestParamData', 'NAME'))) < 0) {
                    if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'->getInstance()->{HTTPREQUEST})) {
                        $self->{logUtil}->putF("Not NameSpace key: " . $key . " Value: " . $values->[0], $self, "toHashMap()");
                    }
                    $hashMap->put(("" . $key), ("" . $values->[0]));
                } else {
                    $document = $self->addNameSpace(("" . $key), ("" . $values->[0]), $document);
                }
            }
        }
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'->getInstance()->{HTTPREQUEST})) {
            $self->{logUtil}->putF("NameSpaceRequestParams: " . java::lang::Object::jstring($self->getMap()) . "\ntoHashMap(): " . java::lang::Object::jstring($hashMap) . "\nDocument Created: " . 'org::allbinary::data::tree::dom::document::XmlDocumentHelper'->toString($document), $self, "toHashMap()");
        }
        $hashMap->put(($org::allbinary::logic::communication::http::request::NameSpaceRequestParamData::DOCUMENT // java::lang::Object::jstatic('org::allbinary::logic::communication::http::request::NameSpaceRequestParamData', 'DOCUMENT')), $document);
        return $hashMap;
}

use java::lang::Object ();
use java::util::HashMap ();
use java::util::Set ();
use org::allbinary::util::BasicArrayList ();
use org::allbinary::util::BasicArrayListD ();
# use javax::servlet::http::HttpServletRequest ();
# use javax::servlet::jsp::PageContext ();
use org::allbinary::data::tree::dom::DomData ();
use org::allbinary::data::tree::dom::DomNodeHelper ();
use org::allbinary::data::tree::dom::DomSearchHelper ();
use org::allbinary::data::tree::dom::ModDomHelper ();
use org::allbinary::data::tree::dom::document::DomDocumentHelper ();
use org::allbinary::data::tree::dom::document::XmlDocumentHelper ();
use org::allbinary::logic::StdUtil ();
use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::logic::string::StringMaker ();
use org::allbinary::logic::string::StringUtil ();
use org::allbinary::string::CommonSeps ();
use org::w3c::dom::Document ();
use org::w3c::dom::Node ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use org::allbinary::logic::communication::http::request::RequestParams ();
use org::allbinary::logic::communication::http::request::NameSpaceRequestParamData ();
use org::allbinary::logic::communication::http::request::NameSpaceRequestParam ();

1;

