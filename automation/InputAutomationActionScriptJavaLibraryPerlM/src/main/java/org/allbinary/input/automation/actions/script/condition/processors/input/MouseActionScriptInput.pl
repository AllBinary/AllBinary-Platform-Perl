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

package org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInput;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::input::automation::actions::script::condition::processors::input::BasicProfileActionScriptInput','org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInputInterface';

our $NAME = "Mouse";

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{point} = undef unless exists $self->{point};
    $self->{buttons} = 0 unless exists $self->{buttons};
    $self->{mouseActionScriptInputJPanel} = undef unless exists $self->{mouseActionScriptInputJPanel};
}

sub new {
    my ($class, @arguments) = @_;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    return _new0($class, @arguments) if scalar(@arguments) == 0;
    die "No constructor of MouseActionScriptInput takes " . scalar(@arguments) . " arguments";
}


sub _new1 {
    my ($class, $node) = @_;
    @{$java::lang::Object::jpre{$class}}{'buttons'} = (0); my $self = $class->SUPER::new($NAME, $node);
    _init_fields($self);
        # super(...) made $self above
        $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, $self->{commonStrings}->{CONSTRUCTOR});
        $self->{point} = 'java::awt::Point'->new();
        my $actionNode = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomSearchHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomSearchHelper'))->getNode(($org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInputData::NAME // java::lang::Object::jstatic('org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInputData', 'NAME')), $node->getChildNodes());
        if (defined($actionNode)) {
            my $nodeList = $actionNode->getChildNodes();
            for (my $index = 0; $index < $nodeList->getLength(); $index++) {
                my $childNode = $nodeList->item($index);
                if (($childNode->getNodeName() cmp ($org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInputData::BUTTONS // java::lang::Object::jstatic('org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInputData', 'BUTTONS'))) == 0) {
                    my $buttons = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomNodeHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomNodeHelper'))->getTextNodeValue($childNode);
                    $self->setButtonClicks(int(("" . ($buttons)) // java::lang::Object::jnpe()));
                } elsif (($childNode->getNodeName() cmp ($org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInputData::MOVE // java::lang::Object::jstatic('org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInputData', 'MOVE'))) == 0) {
                    my $mouseXNode = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomSearchHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomSearchHelper'))->getNode(($org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInputData::MOVE_X // java::lang::Object::jstatic('org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInputData', 'MOVE_X')), $childNode->getChildNodes());
                    my $mouseXString = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomNodeHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomNodeHelper'))->getTextNodeValue($mouseXNode);
                    my $mouseXInteger = ("" . ($mouseXString));
                    my $mouseYNode = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomSearchHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomSearchHelper'))->getNode(($org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInputData::MOVE_Y // java::lang::Object::jstatic('org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInputData', 'MOVE_Y')), $childNode->getChildNodes());
                    my $mouseYString = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomNodeHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomNodeHelper'))->getTextNodeValue($mouseYNode);
                    my $mouseYInteger = ("" . ($mouseYString));
                    my $newPoint = 'java::awt::Point'->new(int($mouseXInteger // java::lang::Object::jnpe()), int($mouseYInteger // java::lang::Object::jnpe()));
                    $self->setPoint($newPoint);
                } else {
                    die java::lang::Throwable::jnew('java::lang::Exception', "Action Script Input Unknown Node");
                }
            }
        } else {
            die java::lang::Throwable::jnew('java::lang::Exception', "Action Script Input Node Null");
        }
        $self->setAllowsChildren(0);
        $self->{mouseActionScriptInputJPanel} = ($java::lang::Object::jloaded{'org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInputJPanel'} // java::lang::Object::jload('org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInputJPanel'))->new($self);
    return $self;
}


sub _new0 {
    my ($class) = @_;
    @{$java::lang::Object::jpre{$class}}{'buttons'} = (0); my $self = $class->SUPER::new($NAME);
    _init_fields($self);
        # super(...) made $self above
        $self->{point} = 'java::awt::Point'->new();
        $self->setAllowsChildren(0);
        $self->{mouseActionScriptInputJPanel} = ($java::lang::Object::jloaded{'org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInputJPanel'} // java::lang::Object::jload('org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInputJPanel'))->new($self);
    return $self;
}


sub setPoint {
    my ($self, $point) = @_;
    return $self->SUPER::setPoint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setPoint');
        $self->{point} = $point;
}


sub getPoint {
    my ($self) = @_;
    return $self->SUPER::getPoint(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getPoint');
        return $self->{point};
}


sub getButtonClicks {
    my ($self) = @_;
    return $self->SUPER::getButtonClicks(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getButtonClicks');
        return $self->{buttons};
}


sub setButtonClicks {
    my ($self, $buttons) = @_;
    return $self->SUPER::setButtonClicks(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setButtonClicks');
        $self->{buttons} = $buttons;
}


sub showDialog {
    my ($self) = @_;
    return $self->SUPER::showDialog(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::showDialog');
        $self->{mouseActionScriptInputJPanel}->getMouseActionJDialog()->setVisible(1);
}


sub toHashMap {
    my ($self) = @_;
    return $self->SUPER::toHashMap(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toHashMap');
        my $hashMap = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
        $hashMap->put(($org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInputData::BUTTONS // java::lang::Object::jstatic('org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInputData', 'BUTTONS')), ("" . ($self->getButtonClicks())));
        $self->{logUtil}->putF("HashMap: " . (java::lang::Object::jstring($hashMap) // 'null'), $self, "toHashMap()");
        return $hashMap;
}


# throws Exception
sub toXmlNode {
    my ($self, $document) = @_;
    return $self->SUPER::toXmlNode(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::w3c::dom::Document'))) && __PACKAGE__->can('SUPER::toXmlNode');
        my $node = $self->SUPER::toXmlNode($document);
        my $mouseNode = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::ModDomHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::ModDomHelper'))->createNodeWithValueNodes($document, ($org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInputData::NAME // java::lang::Object::jstatic('org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInputData', 'NAME')), $self->toHashMap());
        $node->appendChild($mouseNode);
        my $hashMap = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
        $hashMap->put(($org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInputData::MOVE_X // java::lang::Object::jstatic('org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInputData', 'MOVE_X')), ("" . ($self->getPoint()->{x})));
        $hashMap->put(($org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInputData::MOVE_Y // java::lang::Object::jstatic('org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInputData', 'MOVE_Y')), ("" . ($self->getPoint()->{y})));
        $mouseNode->appendChild(($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::ModDomHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::ModDomHelper'))->createNodeWithValueNodes($document, ($org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInputData::MOVE // java::lang::Object::jstatic('org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInputData', 'MOVE')), $hashMap));
        return $node;
}


# throws Exception
sub process {
    my ($self, $frame) = @_;
    return $self->SUPER::process(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::process');
        ($java::lang::Object::jloaded{'org::allbinary::input::automation::actions::script::condition::processors::input::MouseInputAutomationProcessor'} // java::lang::Object::jload('org::allbinary::input::automation::actions::script::condition::processors::input::MouseInputAutomationProcessor'))->process($self);
}


sub log {
    my ($self) = @_;
    return $self->SUPER::log(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::log');
        my $buttonStringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $buttonStringBuffer->append("1: ");
        my $booleanFactory = ($java::lang::Object::jloaded{'org::allbinary::logic::java::bool::BooleanFactory'} // java::lang::Object::jload('org::allbinary::logic::java::bool::BooleanFactory'))->getInstance();
        if (($self->getButtonClicks() & ($java::awt::event::InputEvent::BUTTON1_MASK // java::lang::Object::jstatic('java::awt::event::InputEvent', 'BUTTON1_MASK'))) != 0) {
            $buttonStringBuffer->append($booleanFactory->{TRUE_STRING});
        } else {
            $buttonStringBuffer->append($booleanFactory->{FALSE_STRING});
        }
        $buttonStringBuffer->append(" 2: ");
        if (($self->getButtonClicks() & ($java::awt::event::InputEvent::BUTTON2_MASK // java::lang::Object::jstatic('java::awt::event::InputEvent', 'BUTTON2_MASK'))) != 0) {
            $buttonStringBuffer->append($booleanFactory->{TRUE_STRING});
        } else {
            $buttonStringBuffer->append($booleanFactory->{FALSE_STRING});
        }
        $buttonStringBuffer->append(" 3: ");
        if (($self->getButtonClicks() & ($java::awt::event::InputEvent::BUTTON3_MASK // java::lang::Object::jstatic('java::awt::event::InputEvent', 'BUTTON3_MASK'))) != 0) {
            $buttonStringBuffer->append($booleanFactory->{TRUE_STRING});
        } else {
            $buttonStringBuffer->append($booleanFactory->{FALSE_STRING});
        }
        $self->{logUtil}->putF("Input Type: " . ($self->getInputRobotInterface()->getName() // 'null') . " Point: " . ($self->getPoint() // 'null') . " Buttons Clicked: " . (java::lang::Object::jstring($buttonStringBuffer) // 'null'), $self, "log");
}

use java::lang::Object ();
# use java::awt::Point ();
# use java::awt::event::InputEvent ();
use java::util::HashMap ();
# lazy: use org::allbinary::data::tree::dom::DomNodeHelper ();
# lazy: use org::allbinary::data::tree::dom::DomSearchHelper ();
# lazy: use org::allbinary::data::tree::dom::ModDomHelper ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::java::bool::BooleanFactory ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
# lazy: use org::w3c::dom::NodeList ();
use org::allbinary::input::automation::actions::script::condition::processors::input::BasicProfileActionScriptInput ();
use org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInputInterface ();
use org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInputData ();
# lazy: use org::allbinary::input::automation::actions::script::condition::processors::input::MouseActionScriptInputJPanel ();
# lazy: use org::allbinary::input::automation::actions::script::condition::processors::input::MouseInputAutomationProcessor ();

1;

