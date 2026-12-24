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

package org::allbinary::logic::visual::transform::info::TransformInfoDomNode;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{transformInfoInterface} = undef unless exists $self->{transformInfoInterface};
    $self->{mappedName} = undef unless exists $self->{mappedName};
}

sub new {
    my ($class, @arguments) = @_;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    return _new2($class, @arguments) if scalar(@arguments) == 2;
    return _new2($class, @arguments) if scalar(@arguments) == 2;
    die "No constructor of TransformInfoDomNode takes " . scalar(@arguments) . " arguments";
}

sub _new1 {
    my ($class, @arguments) = @_;
    return _new1_1($class, @arguments) if 1 && (!defined($arguments[0]) || UNIVERSAL::isa($arguments[0], 'org::w3c::dom::Node'));
    return _new1_2($class, @arguments);
}

sub _new2 {
    my ($class, @arguments) = @_;
    return _new2_1($class, @arguments) if 1 && (!defined($arguments[0]) || UNIVERSAL::isa($arguments[0], 'org::allbinary::logic::visual::transform::info::TransformInfoInterface')) && !ref($arguments[1]);
    return _new2_2($class, @arguments);
}


sub _new1_1 {
    my ($class, $node) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
            $self->{logUtil}->putF("Constructing TransformInfo From TransformInfoDomNode: " . ($node->getNodeName() // 'null'), $self, "TransformInfoDomNode(Node node)");
        }
        my $transformInfoData = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::TransformInfoData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::TransformInfoData'))->getInstance();
        my $attributes = $node->getAttributes();
        my $attrNode = $attributes->getNamedItem($transformInfoData->{NAME});
        my $name = $attrNode->getValue();
        my $nodeList = $node->getChildNodes();
        if ($nodeList->getLength() > 1) {
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
                my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
                $stringBuffer->append("Constructing Complete TransformInfo Node For: ");
                $stringBuffer->append($name);
                $stringBuffer->append(" with ");
                $stringBuffer->appendint($nodeList->getLength());
                $stringBuffer->append(" children");
                $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "TransformInfoObjectConfigComponent(Node node)");
            }
            my $objectFileNameNode = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomSearchHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomSearchHelper'))->getNode($transformInfoData->{OBJECTFILENAME}, $nodeList);
            my $objectFileName = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomNodeHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomNodeHelper'))->getTextNodeValue($objectFileNameNode);
            my $objectConfigFileNameNode = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomSearchHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomSearchHelper'))->getNode($transformInfoData->{OBJECTCONFIGFILENAME}, $nodeList);
            my $objectConfigFileName = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomNodeHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomNodeHelper'))->getTextNodeValue($objectConfigFileNameNode);
            my $templateFileNameNode = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomSearchHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomSearchHelper'))->getNode($transformInfoData->{TEMPLATEFILENAME}, $nodeList);
            my $templateFileName = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomNodeHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomNodeHelper'))->getTextNodeValue($templateFileNameNode);
            my $dataFileNameNode = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomSearchHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomSearchHelper'))->getNode($transformInfoData->{DATAFILENAME}, $nodeList);
            my $dataFileName = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomNodeHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomNodeHelper'))->getTextNodeValue($dataFileNameNode);
            $self->{transformInfoInterface} = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::TransformInfo'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::TransformInfo'))->new($name, $objectFileName, $objectConfigFileName, $templateFileName, $dataFileName);
        } else {
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
                my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
                $stringBuffer->append("Constructing Partial TransformInfo Node For: ");
                $stringBuffer->append($name);
                $stringBuffer->append(" with ");
                $stringBuffer->appendint($nodeList->getLength());
                $stringBuffer->append(" children");
                $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "TransformInfoObjectConfigComponent(Node node)");
            }
            $self->{transformInfoInterface} = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::TransformInfo'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::TransformInfo'))->new($name);
        }
        my $templateAttrNode = $attributes->getNamedItem($transformInfoData->{MAPPED});
        if (defined($templateAttrNode)) {
            $self->{mappedName} = $templateAttrNode->getValue();
        } else {
            $self->{mappedName} = $self->getTransformInfoInterface()->getName();
        }
    return $self;
}


sub _new1_2 {
    my ($class, $transformInfoInterface) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{transformInfoInterface} = $transformInfoInterface;
        $self->{mappedName} = $transformInfoInterface->getName();
    return $self;
}


sub _new2_1 {
    my ($class, $transformInfoInterface, $mappedName) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{transformInfoInterface} = $transformInfoInterface;
        $self->{mappedName} = $mappedName;
    return $self;
}


sub _new2_2 {
    my ($class, $name, $mappedName) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{transformInfoInterface} = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::TransformInfo'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::TransformInfo'))->new($name);
        $self->{mappedName} = $mappedName;
    return $self;
}


sub getTransformInfoInterface {
    my ($self) = @_;
        return $self->{transformInfoInterface};
}


sub getMappedName {
    my ($self) = @_;
        return $self->{mappedName};
}


sub getReplaceKey {
    my ($self) = @_;
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append("<transform:component name=\"");
        $stringBuffer->append("body");
        $stringBuffer->append("\"/>");
        my $key = java::lang::Object::jstring($stringBuffer);
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
            $self->{logUtil}->putF("Component Key: " . ($key // 'null'), $self, "getReplaceKey()");
        }
        return $key;
}

use java::lang::Object ();
# lazy: use org::allbinary::data::tree::dom::DomNodeHelper ();
# lazy: use org::allbinary::data::tree::dom::DomSearchHelper ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::w3c::dom::Attr ();
# lazy: use org::w3c::dom::NamedNodeMap ();
# lazy: use org::w3c::dom::Node ();
# lazy: use org::w3c::dom::NodeList ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoData ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfo ();

1;

