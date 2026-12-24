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

package org::allbinary::input::automation::actions::script::condition::AlwaysActionScriptCondition;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::input::automation::actions::script::condition::BasicProfileActionScriptCondition','org::allbinary::input::automation::actions::script::condition::AlwaysActionScriptConditionInterface';

our $NAME = "Always On/Off";

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{alwaysActionScriptConditionJPanel} = undef unless exists $self->{alwaysActionScriptConditionJPanel};
    $self->{isOn} = 0 unless exists $self->{isOn};
}

sub new {
    my ($class, @arguments) = @_;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    return _new0($class, @arguments) if scalar(@arguments) == 0;
    die "No constructor of AlwaysActionScriptCondition takes " . scalar(@arguments) . " arguments";
}


sub _new1 {
    my ($class, $node) = @_;
    @{$java::lang::Object::jpre{$class}}{'isOn'} = (0); my $self = $class->SUPER::new($org::allbinary::input::automation::actions::script::condition::AlwaysActionScriptCondition::NAME, $node);
    _init_fields($self);
        # super(...) made $self above
        my $actionNode = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomSearchHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomSearchHelper'))->getNode(($org::allbinary::input::automation::actions::script::condition::AlwaysActionScriptConditionData::NAME // java::lang::Object::jstatic('org::allbinary::input::automation::actions::script::condition::AlwaysActionScriptConditionData', 'NAME')), $node->getChildNodes());
        if (defined($actionNode)) {
            my $nodeList = $actionNode->getChildNodes();
            for (my $index = 0; $index < $nodeList->getLength(); $index++) {
                my $childNode = $nodeList->item($index);
                if (($childNode->getNodeName() cmp ($org::allbinary::input::automation::actions::script::condition::AlwaysActionScriptConditionData::IS_ON // java::lang::Object::jstatic('org::allbinary::input::automation::actions::script::condition::AlwaysActionScriptConditionData', 'IS_ON'))) == 0) {
                    my $booleanString = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomNodeHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomNodeHelper'))->getTextNodeValue($childNode);
                    $self->setIsOn(($booleanString // java::lang::Object::jnpe()));
                } else {
                    die java::lang::Throwable::jnew('java::lang::Exception', "Action Script Condition Unknown Node");
                }
            }
        } else {
            die java::lang::Throwable::jnew('java::lang::Exception', "Action Script Condition Node Null");
        }
        $self->init();
    return $self;
}


sub _new0 {
    my ($class) = @_;
    @{$java::lang::Object::jpre{$class}}{'isOn'} = (0); my $self = $class->SUPER::new($org::allbinary::input::automation::actions::script::condition::AlwaysActionScriptCondition::NAME);
    _init_fields($self);
        # super(...) made $self above
        $self->init();
    return $self;
}


sub init {
    my ($self) = @_;
    return $self->SUPER::init(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::init');
        $self->{alwaysActionScriptConditionJPanel} = ($java::lang::Object::jloaded{'org::allbinary::input::automation::actions::script::condition::AlwaysActionScriptConditionJPanel'} // java::lang::Object::jload('org::allbinary::input::automation::actions::script::condition::AlwaysActionScriptConditionJPanel'))->new($self);
}


sub isIsOn {
    my ($self) = @_;
    return $self->SUPER::isIsOn(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isIsOn');
        return $self->{isOn};
}


sub setIsOn {
    my ($self, $isOn) = @_;
    return $self->SUPER::setIsOn(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setIsOn');
        $self->{isOn} = $isOn;
}


sub showDialog {
    my ($self) = @_;
    return $self->SUPER::showDialog(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::showDialog');
        $self->{alwaysActionScriptConditionJPanel}->getAlwaysActionJDialog()->setVisible(1);
}


sub toHashMap {
    my ($self) = @_;
    return $self->SUPER::toHashMap(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toHashMap');
        my $hashMap = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
        $hashMap->put(($org::allbinary::input::automation::actions::script::condition::AlwaysActionScriptConditionData::IS_ON // java::lang::Object::jstatic('org::allbinary::input::automation::actions::script::condition::AlwaysActionScriptConditionData', 'IS_ON')), ("" . (($self->isIsOn() ? "true" : "false"))));
        $self->{logUtil}->putF("HashMap: " . (java::lang::Object::jstring($hashMap) // 'null'), $self, "toHashMap()");
        return $hashMap;
}


# throws Exception
sub toXmlNode {
    my ($self, $document) = @_;
    return $self->SUPER::toXmlNode(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::w3c::dom::Document'))) && __PACKAGE__->can('SUPER::toXmlNode');
        my $node = $self->SUPER::toXmlNode($document);
        $node->appendChild(($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::ModDomHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::ModDomHelper'))->createNodeWithValueNodes($document, ($org::allbinary::input::automation::actions::script::condition::AlwaysActionScriptConditionData::NAME // java::lang::Object::jstatic('org::allbinary::input::automation::actions::script::condition::AlwaysActionScriptConditionData', 'NAME')), $self->toHashMap()));
        return $node;
}


# throws Exception
sub shouldProcess {
    my ($self, $frame) = @_;
    return $self->SUPER::shouldProcess(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::shouldProcess');
        if ($self->isIsOn()) {
            return $self->SUPER::shouldProcess($frame);
        }
        return 0;
}


sub log {
    my ($self) = @_;
    return $self->SUPER::log(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::log');
        $self->{logUtil}->putF("Is On: " . ($self->isIsOn() ? "true" : "false"), $self, "log");
}

use java::lang::Object ();
use java::util::HashMap ();
# lazy: use org::allbinary::data::tree::dom::DomNodeHelper ();
# lazy: use org::allbinary::data::tree::dom::DomSearchHelper ();
# lazy: use org::allbinary::data::tree::dom::ModDomHelper ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
# lazy: use org::w3c::dom::NodeList ();
use org::allbinary::input::automation::actions::script::condition::BasicProfileActionScriptCondition ();
use org::allbinary::input::automation::actions::script::condition::AlwaysActionScriptConditionInterface ();
use org::allbinary::input::automation::actions::script::condition::AlwaysActionScriptConditionData ();
# lazy: use org::allbinary::input::automation::actions::script::condition::AlwaysActionScriptConditionJPanel ();

1;

