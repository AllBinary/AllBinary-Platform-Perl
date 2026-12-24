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

package org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutput;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::input::automation::module::actions::script::condition::processors::output::BasicProfileActionScriptOutput','org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputInterface';

our $NAME = "Captures";

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{saved} = 0;
    $self->{display} = 0;
    $self->{imageTypes} = undef unless exists $self->{imageTypes};
    $self->{actionScriptOutputJPanel} = undef unless exists $self->{actionScriptOutputJPanel};
}

sub new {
    my ($class, @arguments) = @_;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    return _new0($class, @arguments) if scalar(@arguments) == 0;
    die "No constructor of ImageActionScriptOutput takes " . scalar(@arguments) . " arguments";
}


sub _new1 {
    my ($class, $node) = @_;
    @{$java::lang::Object::jpre{$class}}{'saved', 'display'} = (0, 0); my $self = $class->SUPER::new($NAME, $node);
    _init_fields($self);
        # super(...) made $self above
        $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, $self->{commonStrings}->{CONSTRUCTOR});
        my $actionNode = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomSearchHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomSearchHelper'))->getNode(($org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputData::NAME // java::lang::Object::jstatic('org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputData', 'NAME')), $node->getChildNodes());
        if (defined($actionNode)) {
            my $nodeList = $actionNode->getChildNodes();
            for (my $index = 0; $index < $nodeList->getLength(); $index++) {
                my $childNode = $nodeList->item($index);
                if (($childNode->getNodeName() cmp ($org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputData::SAVE // java::lang::Object::jstatic('org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputData', 'SAVE'))) == 0) {
                    my $booleanString = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomNodeHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomNodeHelper'))->getTextNodeValue($childNode);
                    $self->setSaved(($booleanString // java::lang::Object::jnpe()));
                } elsif (($childNode->getNodeName() cmp ($org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputData::DISPLAY // java::lang::Object::jstatic('org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputData', 'DISPLAY'))) == 0) {
                    my $booleanString = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomNodeHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomNodeHelper'))->getTextNodeValue($childNode);
                    $self->setSaved(($booleanString // java::lang::Object::jnpe()));
                } elsif (($childNode->getNodeName() cmp ($org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputData::TYPES // java::lang::Object::jstatic('org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputData', 'TYPES'))) == 0) {
                    $self->setImageTypes(($java::lang::Object::jloaded{'org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageTypes'} // java::lang::Object::jload('org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageTypes'))->new($childNode));
                } else {
                    die java::lang::Throwable::jnew('java::lang::Exception', "Action Script Output Unknown Node");
                }
            }
        } else {
            die java::lang::Throwable::jnew('java::lang::Exception', "Action Script Output Node Null");
        }
        $self->setAllowsChildren(0);
        $self->{actionScriptOutputJPanel} = ($java::lang::Object::jloaded{'org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputJPanel'} // java::lang::Object::jload('org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputJPanel'))->new($self);
    return $self;
}


sub _new0 {
    my ($class) = @_;
    @{$java::lang::Object::jpre{$class}}{'saved', 'display'} = (0, 0); my $self = $class->SUPER::new($NAME);
    _init_fields($self);
        # super(...) made $self above
        $self->setImageTypes(($java::lang::Object::jloaded{'org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageTypes'} // java::lang::Object::jload('org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageTypes'))->new());
        $self->setAllowsChildren(0);
        $self->{actionScriptOutputJPanel} = ($java::lang::Object::jloaded{'org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputJPanel'} // java::lang::Object::jload('org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputJPanel'))->new($self);
    return $self;
}


sub getActionScriptOutputJPanel {
    my ($self) = @_;
    return $self->SUPER::getActionScriptOutputJPanel(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getActionScriptOutputJPanel');
        return $self->{actionScriptOutputJPanel};
}


sub toHashMap {
    my ($self) = @_;
    return $self->SUPER::toHashMap(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toHashMap');
        my $hashMap = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
        $hashMap->put(($org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputData::DISPLAY // java::lang::Object::jstatic('org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputData', 'DISPLAY')), ("" . (($self->isDisplay() ? "true" : "false"))));
        $hashMap->put(($org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputData::SAVE // java::lang::Object::jstatic('org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputData', 'SAVE')), ("" . (($self->isSaved() ? "true" : "false"))));
        $self->{logUtil}->putF("HashMap: " . (java::lang::Object::jstring($hashMap) // 'null'), $self, "toHashMap()");
        return $hashMap;
}


# throws Exception
sub toXmlNode {
    my ($self, $document) = @_;
    return $self->SUPER::toXmlNode(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::w3c::dom::Document'))) && __PACKAGE__->can('SUPER::toXmlNode');
        my $node = $self->SUPER::toXmlNode($document);
        my $newNode = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::ModDomHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::ModDomHelper'))->createNodeWithValueNodes($document, ($org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputData::NAME // java::lang::Object::jstatic('org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputData', 'NAME')), $self->toHashMap());
        $newNode->appendChild($self->getImageTypes()->toXmlNode($document));
        $node->appendChild($newNode);
        return $node;
}


# throws Exception
sub process {
    my ($self, $frame) = @_;
    return $self->SUPER::process(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::process');
        ($java::lang::Object::jloaded{'org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputProcessor'} // java::lang::Object::jload('org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputProcessor'))->process($self, $frame);
}


sub showDialog {
    my ($self) = @_;
    return $self->SUPER::showDialog(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::showDialog');
        $self->{actionScriptOutputJPanel}->getCapturedImageActionJDialog()->setVisible(1);
}


sub isSaved {
    my ($self) = @_;
    return $self->SUPER::isSaved(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isSaved');
        return $self->{saved};
}


sub setSaved {
    my ($self, $saved) = @_;
    return $self->SUPER::setSaved(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setSaved');
        $self->{saved} = $saved;
}


sub isDisplay {
    my ($self) = @_;
    return $self->SUPER::isDisplay(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isDisplay');
        return $self->{display};
}


sub setDisplay {
    my ($self, $display) = @_;
    return $self->SUPER::setDisplay(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setDisplay');
        $self->{display} = $display;
}


sub future_toString {
    my ($self) = @_;
    return $self->SUPER::future_toString(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::future_toString');
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append(" Is Save: ");
        $stringBuffer->appendboolean($self->isSaved());
        $stringBuffer->append(" Is Display: ");
        $stringBuffer->appendboolean($self->isDisplay());
        $stringBuffer->append(" ");
        $stringBuffer->append(java::lang::Object::jstring($self->getImageTypes()));
        return java::lang::Object::jstring($stringBuffer);
}


sub log {
    my ($self) = @_;
    return $self->SUPER::log(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::log');
        $self->{logUtil}->putF($self->future_toString(), $self, "log");
}


sub getImageTypes {
    my ($self) = @_;
    return $self->SUPER::getImageTypes(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getImageTypes');
        return $self->{imageTypes};
}


sub setImageTypes {
    my ($self, $imageTypes) = @_;
    return $self->SUPER::setImageTypes(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setImageTypes');
        $self->{imageTypes} = $imageTypes;
}

use java::lang::Object ();
use java::util::HashMap ();
# lazy: use org::allbinary::data::tree::dom::DomNodeHelper ();
# lazy: use org::allbinary::data::tree::dom::DomSearchHelper ();
# lazy: use org::allbinary::data::tree::dom::ModDomHelper ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
# lazy: use org::w3c::dom::NodeList ();
use org::allbinary::input::automation::module::actions::script::condition::processors::output::BasicProfileActionScriptOutput ();
use org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputInterface ();
use org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputData ();
# lazy: use org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageTypes ();
# lazy: use org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputJPanel ();
# lazy: use org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputProcessor ();

1;

