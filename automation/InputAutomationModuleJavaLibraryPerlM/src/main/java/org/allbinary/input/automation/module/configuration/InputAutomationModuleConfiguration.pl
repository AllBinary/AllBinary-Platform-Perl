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

package org::allbinary::input::automation::module::configuration::InputAutomationModuleConfiguration;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{className} = undef unless exists $self->{className};
    $self->{name} = undef unless exists $self->{name};
    $self->{inputAutomationModuleInterface} = undef unless exists $self->{inputAutomationModuleInterface};
}

sub new {
    my ($class, @arguments) = @_;
    return _new0($class, @arguments) if scalar(@arguments) == 0;
    return _new2($class, @arguments) if scalar(@arguments) == 2;
    return _new3($class, @arguments) if scalar(@arguments) == 3;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    die "No constructor of InputAutomationModuleConfiguration takes " . scalar(@arguments) . " arguments";
}


sub _new0 {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub _new2 {
    my ($class, $abeClientInformation, $node) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->init($abeClientInformation, $node);
    return $self;
}


sub _new3 {
    my ($class, $abeClientInformation, $name, $className) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->setName($name);
        $self->setClassName($className);
        $self->init($abeClientInformation);
    return $self;
}


sub _new1 {
    my ($class, $inputAutomationModuleInterface) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->setInputAutomationModuleInterface($inputAutomationModuleInterface);
        $self->setClassName(ref($self->{inputAutomationModuleInterface}));
    return $self;
}


# throws Exception
sub init_j2 {
    my ($self, $abeClientInformation, $node) = @_;
        my $nodeList = $node->getChildNodes();
        if (defined($nodeList)) {
            my $classNameNode = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomSearchHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomSearchHelper'))->getNode(($org::allbinary::business::DynamicObjectData::NAME // java::lang::Object::jstatic('org::allbinary::business::DynamicObjectData', 'NAME')), $nodeList);
            if (defined($classNameNode)) {
                $self->setClassName(($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomNodeHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomNodeHelper'))->getTextNodeValue($classNameNode));
                $self->init($abeClientInformation);
            } else {
                $self->{logUtil}->putF("Class Node Null", $self, $self->{commonStrings}->{INIT});
            }
        } else {
            $self->{logUtil}->putF((($org::allbinary::input::automation::InputAutomationData::NAME // java::lang::Object::jstatic('org::allbinary::input::automation::InputAutomationData', 'NAME')) // 'null') . " Node Has No Children", $self, "Contructor");
        }
}


sub init_j1 {
    my ($self, $abeClientInformation) = @_;
        try {
            $self->{logUtil}->putF("Name: " . ($self->getName() // 'null'), $self, $self->{commonStrings}->{INIT});
            $self->{logUtil}->putF("ClassName: " . ($self->{className} // 'null'), $self, $self->{commonStrings}->{INIT});
            $self->setInputAutomationModuleInterface(($java::lang::Object::jloaded{'org::allbinary::logic::system::loader::AbeFactory'} // java::lang::Object::jload('org::allbinary::logic::system::loader::AbeFactory'))->getInstance()->getInstance()->getInstance($abeClientInformation, $self->getClassName()));
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{INIT}, $e);
            die java::lang::Throwable::jnew('java::lang::RuntimeException');
            } else { die $jexception; }}
}

sub init {
    my ($invocant, @arguments) = @_;
    return init_j2($invocant, @arguments) if scalar(@arguments) == 2;
    return init_j1($invocant, @arguments) if scalar(@arguments) == 1;
    die "No method init takes " . scalar(@arguments) . " arguments";
}


# throws Exception
sub toDomNode {
    my ($self, $document) = @_;
        my $node = $document->createElement(($org::allbinary::input::automation::module::InputAutomationModuleData::NAME // java::lang::Object::jstatic('org::allbinary::input::automation::module::InputAutomationModuleData', 'NAME')));
        my $classNameNode = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::ModDomHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::ModDomHelper'))->createTextNode($document, ($org::allbinary::business::DynamicObjectData::NAME // java::lang::Object::jstatic('org::allbinary::business::DynamicObjectData', 'NAME')), $self->getClassName());
        $node->appendChild($classNameNode);
        return $node;
}


sub getName {
    my ($self) = @_;
        return $self->{name};
}


sub setName {
    my ($self, $name) = @_;
        $self->{logUtil}->putF("Name: " . ($name // 'null'), $self, "setName");
        $self->{name} = $name;
}


sub getClassName {
    my ($self) = @_;
        return $self->{className};
}


sub setClassName {
    my ($self, $className) = @_;
        $self->{logUtil}->putF("ClassName : " . ($className // 'null'), $self, "setClassName");
        $self->{className} = $className;
}


sub getInputAutomationModuleInterface {
    my ($self) = @_;
        return $self->{inputAutomationModuleInterface};
}


sub setInputAutomationModuleInterface {
    my ($self, $inputAutomationModuleInterface) = @_;
        $self->{logUtil}->putF("InputAutomationModuleFactoryInterface : " . ($inputAutomationModuleInterface // 'null'), $self, "setInputAutomationModuleInterface");
        $self->{inputAutomationModuleInterface} = $inputAutomationModuleInterface;
        $self->setName($self->{inputAutomationModuleInterface}->getName());
}

use java::lang::Object ();
# use javax::xml::bind::annotation::XmlAccessType ();
# use javax::xml::bind::annotation::XmlAccessorType ();
# use javax::xml::bind::annotation::XmlElement ();
# use javax::xml::bind::annotation::XmlRootElement ();
# use javax::xml::bind::annotation::XmlType ();
use org::allbinary::business::DynamicObjectData ();
# lazy: use org::allbinary::data::tree::dom::DomNodeHelper ();
# lazy: use org::allbinary::data::tree::dom::DomSearchHelper ();
# lazy: use org::allbinary::data::tree::dom::ModDomHelper ();
use org::allbinary::input::automation::InputAutomationData ();
use org::allbinary::input::automation::module::InputAutomationModuleData ();
# lazy: use org::allbinary::input::automation::module::InputAutomationModuleFactoryInterface ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::system::loader::AbeFactory ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
# lazy: use org::w3c::dom::NodeList ();

1;

