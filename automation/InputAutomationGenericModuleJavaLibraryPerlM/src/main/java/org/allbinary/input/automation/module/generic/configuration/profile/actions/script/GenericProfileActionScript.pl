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

package org::allbinary::input::automation::module::generic::configuration::profile::actions::script::GenericProfileActionScript;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::input::automation::actions::script::ProfileActionScriptNodeInterface';

our $NAME = "Root";

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{genericProfileActionJPanel} = undef unless exists $self->{genericProfileActionJPanel};
    $self->{profileActionConditionInterfaceVector} = undef unless exists $self->{profileActionConditionInterfaceVector};
}

sub new {
    my ($class, @arguments) = @_;
    return _new2($class, @arguments) if scalar(@arguments) == 2;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    die "No constructor of GenericProfileActionScript takes " . scalar(@arguments) . " arguments";
}


sub _new2 {
    my ($class, $genericProfileActionJPanel, $node) = @_;
    my $self = $class->SUPER::new($NAME);
    _init_fields($self);
        # super(...) made $self above
        $self->{genericProfileActionJPanel} = $genericProfileActionJPanel;
        $self->setProfileActionConditionInterfaceVector(($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new());
        my $actionScriptNode = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomSearchHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomSearchHelper'))->getNode(($org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionData::SCRIPT // java::lang::Object::jstatic('org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionData', 'SCRIPT')), $node->getChildNodes());
        if (defined($actionScriptNode)) {
            my $nodeList = $actionScriptNode->getChildNodes();
            for (my $index = 0; $index < $nodeList->getLength(); $index++) {
                my $actionConditionNode = $nodeList->item($index);
                if ($actionConditionNode->getNodeType() == ($org::w3c::dom::Node::ELEMENT_NODE // java::lang::Object::jstatic('org::w3c::dom::Node', 'ELEMENT_NODE'))) {
                    $self->addCondition(($java::lang::Object::jloaded{'org::allbinary::input::automation::actions::script::condition::ProfileActionScriptConditionFactory'} // java::lang::Object::jload('org::allbinary::input::automation::actions::script::condition::ProfileActionScriptConditionFactory'))->getInstance($actionConditionNode));
                }
            }
        } else {
            die java::lang::Throwable::jnew('java::lang::Exception', "Profile Action Script Node Null");
        }
    return $self;
}


sub _new1 {
    my ($class, $genericProfileActionJPanel) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{genericProfileActionJPanel} = $genericProfileActionJPanel;
        $self->setProfileActionConditionInterfaceVector(($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new());
    return $self;
}


sub addCondition {
    my ($self, $profileActionScriptNodeInterface) = @_;
    return $self->SUPER::addCondition(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::input::automation::actions::script::ProfileActionScriptNodeInterface'))) && __PACKAGE__->can('SUPER::addCondition');
        $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, "addCondition");
        $self->getProfileActionConditionInterfaceVector()->add($profileActionScriptNodeInterface);
        $self->add($profileActionScriptNodeInterface);
}


sub removeCondition {
    my ($self, $profileActionScriptNodeInterface) = @_;
    return $self->SUPER::removeCondition(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::input::automation::actions::script::ProfileActionScriptNodeInterface'))) && __PACKAGE__->can('SUPER::removeCondition');
        $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, "removeCondition");
        $self->getProfileActionConditionInterfaceVector()->remove($profileActionScriptNodeInterface);
        $self->remove($profileActionScriptNodeInterface);
}


sub toHashMap {
    my ($self) = @_;
    return $self->SUPER::toHashMap(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toHashMap');
        my $hashMap = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
        $self->{logUtil}->putF("HashMap: " . (java::lang::Object::jstring($hashMap) // 'null'), $self, "toHashMap()");
        return $hashMap;
}


sub getProfileActionConditionInterfaceVector {
    my ($self) = @_;
    return $self->SUPER::getProfileActionConditionInterfaceVector(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getProfileActionConditionInterfaceVector');
        return $self->{profileActionConditionInterfaceVector};
}


sub setProfileActionConditionInterfaceVector {
    my ($self, $profileActionConditionInterfaceVector) = @_;
    return $self->SUPER::setProfileActionConditionInterfaceVector(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::util::BasicArrayList'))) && __PACKAGE__->can('SUPER::setProfileActionConditionInterfaceVector');
        $self->{profileActionConditionInterfaceVector} = $profileActionConditionInterfaceVector;
}


# throws Exception
sub toXmlNode {
    my ($self, $document) = @_;
    return $self->SUPER::toXmlNode(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::w3c::dom::Document'))) && __PACKAGE__->can('SUPER::toXmlNode');
        my $node = $document->createElement(($org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionData::SCRIPT // java::lang::Object::jstatic('org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionData', 'SCRIPT')));
        my $vector = $self->getProfileActionConditionInterfaceVector();
        my $size = $vector->size();
        for (my $index = 0; $index < $size; $index++) {
            my $profileActionConditionInterface = $vector->get($index);
            $node->appendChild($profileActionConditionInterface->toXmlNode($document));
        }
        return $node;
}

use java::lang::Object ();
use java::util::HashMap ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# use javax::swing::tree::DefaultMutableTreeNode ();
# lazy: use org::allbinary::data::tree::dom::DomSearchHelper ();
use org::allbinary::input::automation::actions::script::ProfileActionScriptNodeInterface ();
# lazy: use org::allbinary::input::automation::actions::script::condition::ProfileActionScriptConditionFactory ();
# lazy: use org::allbinary::input::automation::actions::script::condition::ProfileActionScriptConditionInterface ();
use org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionData ();
# lazy: use org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionJPanel ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::w3c::dom::Document ();
use org::w3c::dom::Node ();
# lazy: use org::w3c::dom::NodeList ();

1;

