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

package org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInput;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::input::automation::actions::script::condition::processors::input::BasicProfileActionScriptInput','org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputInterface';

our $NAME = "Keyboard";

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{keyArray} = [($java::lang::Object::jloaded{'org::allbinary::input::KeySingletonFactory'} // java::lang::Object::jload('org::allbinary::input::KeySingletonFactory'))->getInstance(($java::awt::event::KeyEvent::VK_0 // java::lang::Object::jstatic('java::awt::event::KeyEvent', 'VK_0')))];
    $self->{keyboardActionScriptInputJPanel} = undef unless exists $self->{keyboardActionScriptInputJPanel};
    $self->{press} = 0 unless exists $self->{press};
    $self->{release} = 0 unless exists $self->{release};
    $self->{delayBetweenKeys} = 0 unless exists $self->{delayBetweenKeys};
}

sub new {
    my ($class, @arguments) = @_;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    return _new0($class, @arguments) if scalar(@arguments) == 0;
    die "No constructor of KeyboardActionScriptInput takes " . scalar(@arguments) . " arguments";
}


sub _new1 {
    my ($class, $node) = @_;
    @{$java::lang::Object::jpre{$class}}{'press', 'release', 'delayBetweenKeys'} = (0, 0, 0); my $self = $class->SUPER::new($NAME, $node);
    _init_fields($self);
        # super(...) made $self above
        $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, $self->{commonStrings}->{CONSTRUCTOR});
        my $actionNode = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomSearchHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomSearchHelper'))->getNode(($org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputData::NAME // java::lang::Object::jstatic('org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputData', 'NAME')), $node->getChildNodes());
        if (defined($actionNode)) {
            my $nodeList = $actionNode->getChildNodes();
            my $vector = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
            for (my $index = 0; $index < $nodeList->getLength(); $index++) {
                my $childNode = $nodeList->item($index);
                if ((index($childNode->getNodeName(), ($org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputData::KEY // java::lang::Object::jstatic('org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputData', 'KEY'))) == 0)) {
                    my $keyString = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomNodeHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomNodeHelper'))->getTextNodeValue($childNode);
                    $vector->add(("" . ($keyString)));
                } elsif (($childNode->getNodeName() cmp ($org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputData::DELAY_BETWEEN_KEYS // java::lang::Object::jstatic('org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputData', 'DELAY_BETWEEN_KEYS'))) == 0) {
                    my $time = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomNodeHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomNodeHelper'))->getTextNodeValue($childNode);
                    $self->setDelayBetweenKeys(int(("" . ($time)) // java::lang::Object::jnpe()));
                } elsif (($childNode->getNodeName() cmp ($org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputData::PRESS // java::lang::Object::jstatic('org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputData', 'PRESS'))) == 0) {
                    my $value = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomNodeHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomNodeHelper'))->getTextNodeValue($childNode);
                    $self->setPress(("" . (($value ? "true" : "false"))));
                } elsif (($childNode->getNodeName() cmp ($org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputData::RELEASE // java::lang::Object::jstatic('org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputData', 'RELEASE'))) == 0) {
                    my $value = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomNodeHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomNodeHelper'))->getTextNodeValue($childNode);
                    $self->setRelease(("" . (($value ? "true" : "false"))));
                } else {
                    die java::lang::Throwable::jnew('java::lang::Exception', "Action Script Input Unknown Node");
                }
            }
            $self->setKeyArray($vector->toArrayType([(undef) x ($vector->size())]));
        } else {
            die java::lang::Throwable::jnew('java::lang::Exception', "Action Script Input Node Null");
        }
        $self->setAllowsChildren(0);
        if (!($self->isPress()) && !($self->isRelease())) {
            $self->setNormal();
        }
        $self->{keyboardActionScriptInputJPanel} = ($java::lang::Object::jloaded{'org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel'} // java::lang::Object::jload('org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel'))->new($self);
    return $self;
}


sub _new0 {
    my ($class) = @_;
    @{$java::lang::Object::jpre{$class}}{'press', 'release', 'delayBetweenKeys'} = (0, 0, 0); my $self = $class->SUPER::new($NAME);
    _init_fields($self);
        # super(...) made $self above
        if (!($self->isPress()) && !($self->isRelease())) {
            $self->setNormal();
        }
        $self->setAllowsChildren(0);
        $self->setTime(120);
        $self->{keyboardActionScriptInputJPanel} = ($java::lang::Object::jloaded{'org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel'} // java::lang::Object::jload('org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel'))->new($self);
    return $self;
}


sub getDelayBetweenKeys {
    my ($self) = @_;
    return $self->SUPER::getDelayBetweenKeys(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getDelayBetweenKeys');
        return $self->{delayBetweenKeys};
}


sub setDelayBetweenKeys {
    my ($self, $delayBetweenKeys) = @_;
    return $self->SUPER::setDelayBetweenKeys(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setDelayBetweenKeys');
        $self->{delayBetweenKeys} = $delayBetweenKeys;
}


sub isPress {
    my ($self) = @_;
    return $self->SUPER::isPress(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isPress');
        return $self->{press};
}


sub setPress {
    my ($self, $press) = @_;
    return $self->SUPER::setPress(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setPress');
        $self->{press} = $press;
}


sub isRelease {
    my ($self) = @_;
    return $self->SUPER::isRelease(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isRelease');
        return $self->{release};
}


sub setRelease {
    my ($self, $release) = @_;
    return $self->SUPER::setRelease(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setRelease');
        $self->{release} = $release;
}


sub isNormal {
    my ($self) = @_;
    return $self->SUPER::isNormal(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isNormal');
        return $self->isRelease() && $self->isPress();
}


sub setNormal {
    my ($self) = @_;
    return $self->SUPER::setNormal(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::setNormal');
        $self->setPress(1);
        $self->setRelease(1);
}


sub getKeyArray {
    my ($self) = @_;
    return $self->SUPER::getKeyArray(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getKeyArray');
        return $self->{keyArray};
}


sub setKeyArray {
    my ($self, $keyArray) = @_;
    return $self->SUPER::setKeyArray(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setKeyArray');
        if (defined($keyArray)) {
            $self->{logUtil}->putF((($java::lang::Object::jloaded{'org::allbinary::string::CommonLabels'} // java::lang::Object::jload('org::allbinary::string::CommonLabels'))->getInstance()->{START} // 'null') . scalar(@{$keyArray}), $self, "setKeyArray");
        }
        $self->{keyArray} = $keyArray;
}


sub showDialog {
    my ($self) = @_;
    return $self->SUPER::showDialog(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::showDialog');
        $self->{keyboardActionScriptInputJPanel}->getKeyActionJDialog()->setVisible(1);
}


sub getText_j0 {
    my ($self) = @_;
        return $self->getText($self->getKeyArray());
}


sub setText {
    my ($self, $text) = @_;
    return $self->SUPER::setText(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setText');
        $self->{logUtil}->putF((($java::lang::Object::jloaded{'org::allbinary::string::CommonLabels'} // java::lang::Object::jload('org::allbinary::string::CommonLabels'))->getInstance()->{START} // 'null') . ($text // 'null'), $self, "setText");
        my $integerArray = $self->integerArrayValue($text);
        $self->setKeyArray($integerArray);
}


sub getText_j1 {
    my ($class, $integerArray) = @_;
        my $index = 0;
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        while ($index < scalar(@{$integerArray})) {
            my $nextInteger = $integerArray->[$index];
            if (($java::lang::Object::jloaded{'org::allbinary::input::KeyUtil'} // java::lang::Object::jload('org::allbinary::input::KeyUtil'))->isNormallyDisplayed($nextInteger)) {
                $stringBuffer->append('java::awt::event::KeyEvent'->getKeyText($nextInteger));
            } else {
                $stringBuffer->append("&#" . ($nextInteger // 'null') . ";");
            }
            (++$index > 2147483647 && ($index = -2147483648));
        }
        return java::lang::Object::jstring($stringBuffer);
}

sub getText {
    my ($invocant, @arguments) = @_;
    return getText_j0($invocant, @arguments) if scalar(@arguments) == 0;
    return getText_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return $invocant->SUPER::getText(@arguments) if __PACKAGE__->can('SUPER::getText');
    die "No method getText takes " . scalar(@arguments) . " arguments";
}


sub integerArrayValue {
    my ($self, $text) = @_;
    return $self->SUPER::integerArrayValue(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::integerArrayValue');
        $self->{logUtil}->putF((($java::lang::Object::jloaded{'org::allbinary::string::CommonLabels'} // java::lang::Object::jload('org::allbinary::string::CommonLabels'))->getInstance()->{START} // 'null') . ($text // 'null'), $self, "integerArrayValue");
        my $vector = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        my $index = 0;
        while ($index < length($text)) {
            my $aChar = (($index) >= 0 && ($index) < length($text) ? substr($text, $index, 1) : java::lang::Object::jsioobe($index, $text));
            if ($aChar eq "&") {
                if ((($index + 1) >= 0 && ($index + 1) < length($text) ? substr($text, $index + 1, 1) : java::lang::Object::jsioobe($index + 1, $text)) eq "#") {
                    my $endIndex = index($text, ";", (((($index + 1) & 4294967295) ^ 2147483648) - 2147483648));
                    if ($endIndex != -1) {
                        my $nextCharString = (($index + 2) >= 0 && ($endIndex) <= length($text) && ($index + 2) <= ($endIndex) ? substr($text, ($index + 2), ($endIndex) - ($index + 2)) : java::lang::Object::jsubstring($text, ($index + 2), ($endIndex)));
                        $self->{logUtil}->putF((($java::lang::Object::jloaded{'org::allbinary::string::CommonLabels'} // java::lang::Object::jload('org::allbinary::string::CommonLabels'))->getInstance()->{NEXT} // 'null') . " Char String: " . ($nextCharString // 'null'), $self, "integerArrayValue");
                        $vector->add(("" . ((($index) >= 0 && (length($nextCharString)) <= length($nextCharString) && ($index) <= (length($nextCharString)) ? substr($nextCharString, ($index), (length($nextCharString)) - ($index)) : java::lang::Object::jsubstring($nextCharString, ($index), (length($nextCharString)))))));
                        $index = (((($index + length($nextCharString) + 3) & 4294967295) ^ 2147483648) - 2147483648);
                        next;
                    }
                }
            }
            $vector->add(($java::lang::Object::jloaded{'org::allbinary::input::KeySingletonFactory'} // java::lang::Object::jload('org::allbinary::input::KeySingletonFactory'))->getHashtable()->get(("" . (($aChar // 'null')))));
            (++$index > 2147483647 && ($index = -2147483648));
        }
        my $integerArray = $vector->toArrayType([(undef) x ($vector->size())]);
        return $integerArray;
}


sub toHashMap {
    my ($self) = @_;
    return $self->SUPER::toHashMap(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toHashMap');
        my $hashMap = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
        for (my $index = 0; $index < scalar(@{$self->getKeyArray()}); $index++) {
            $hashMap->put((($org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputData::KEY // java::lang::Object::jstatic('org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputData', 'KEY')) // 'null') . $index, ("" . ($self->getKeyArray()->[$index])));
        }
        $hashMap->put(($org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputData::DELAY_BETWEEN_KEYS // java::lang::Object::jstatic('org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputData', 'DELAY_BETWEEN_KEYS')), ("" . ($self->getDelayBetweenKeys())));
        $hashMap->put(($org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputData::PRESS // java::lang::Object::jstatic('org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputData', 'PRESS')), ("" . (($self->isPress() ? "true" : "false"))));
        $hashMap->put(($org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputData::RELEASE // java::lang::Object::jstatic('org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputData', 'RELEASE')), ("" . (($self->isRelease() ? "true" : "false"))));
        $self->{logUtil}->putF("HashMap: " . (java::lang::Object::jstring($hashMap) // 'null'), $self, "toHashMap()");
        return $hashMap;
}


# throws Exception
sub toXmlNode {
    my ($self, $document) = @_;
    return $self->SUPER::toXmlNode(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::w3c::dom::Document'))) && __PACKAGE__->can('SUPER::toXmlNode');
        my $node = $self->SUPER::toXmlNode($document);
        $node->appendChild(($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::ModDomHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::ModDomHelper'))->createNodeWithValueNodes($document, ($org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputData::NAME // java::lang::Object::jstatic('org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputData', 'NAME')), $self->toHashMap()));
        return $node;
}


# throws Exception
sub process {
    my ($self, $frame) = @_;
    return $self->SUPER::process(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::process');
        ($java::lang::Object::jloaded{'org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardInputAutomationProcessor'} // java::lang::Object::jload('org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardInputAutomationProcessor'))->process($self);
}


sub log {
    my ($self) = @_;
    return $self->SUPER::log(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::log');
        $self->{logUtil}->putF(java::lang::Object::jstring($self), $self, "log");
}


sub toString {
    my ($self) = @_;
    return $self->SUPER::toString(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toString');
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append($self->SUPER::toString());
        $stringBuffer->append(" Text: ");
        $stringBuffer->append($self->getText());
        $stringBuffer->append(" isPress: ");
        $stringBuffer->appendboolean($self->isPress());
        $stringBuffer->append(" isRelease: ");
        $stringBuffer->appendboolean($self->isRelease());
        $stringBuffer->append(" Between Key Delay: ");
        $stringBuffer->appendint($self->getDelayBetweenKeys());
        return java::lang::Object::jstring($stringBuffer);
}

use java::lang::Object ();
# use java::awt::event::KeyEvent ();
use java::util::HashMap ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::data::tree::dom::DomNodeHelper ();
# lazy: use org::allbinary::data::tree::dom::DomSearchHelper ();
# lazy: use org::allbinary::data::tree::dom::ModDomHelper ();
# lazy: use org::allbinary::input::KeySingletonFactory ();
# lazy: use org::allbinary::input::KeyUtil ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::string::CommonLabels ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
# lazy: use org::w3c::dom::NodeList ();
use org::allbinary::input::automation::actions::script::condition::processors::input::BasicProfileActionScriptInput ();
use org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputInterface ();
use org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputData ();
# lazy: use org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel ();
# lazy: use org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardInputAutomationProcessor ();

1;

