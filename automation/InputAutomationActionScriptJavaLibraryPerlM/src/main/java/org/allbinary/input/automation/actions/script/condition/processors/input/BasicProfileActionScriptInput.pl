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

package org::allbinary::input::automation::actions::script::condition::processors::input::BasicProfileActionScriptInput;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::input::automation::actions::script::condition::processors::BasicProfileActionScriptProcessor','org::allbinary::input::automation::actions::script::condition::processors::input::ProfileActionScriptInputInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = 'org::allbinary::logic::communication::log::LogUtil'->getInstance();
    $self->{inputRobotInterface} = undef unless exists $self->{inputRobotInterface};
    $self->{time} = 0 unless exists $self->{time};
}

sub new {
    my ($class, @arguments) = @_;
    return _new2($class, @arguments) if scalar(@arguments) == 2;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    die "No constructor of BasicProfileActionScriptInput takes " . scalar(@arguments) . " arguments";
}


sub _new2 {
    my ($class, $label, $node) = @_;
    my $self = $class->SUPER::new($label, $node);
    _init_fields($self);
        # super(...) made $self above
        $self->{logUtil}->putF($self->{commonStrings}->{START} . $label, $self, $self->{commonStrings}->{CONSTRUCTOR});
        my $actionNode = 'org::allbinary::data::tree::dom::DomSearchHelper'->getNode(($org::allbinary::input::automation::actions::script::condition::processors::input::GenericProfileActionScriptInputData::TYPE // java::lang::Object::jstatic('org::allbinary::input::automation::actions::script::condition::processors::input::GenericProfileActionScriptInputData', 'TYPE')), $node->getChildNodes());
        my $inputTypeString = 'org::allbinary::data::tree::dom::DomNodeHelper'->getTextNodeValue($actionNode);
        my $timeNode = 'org::allbinary::data::tree::dom::DomSearchHelper'->getNodeNoThrow(($org::allbinary::input::automation::actions::script::condition::processors::input::GenericProfileActionScriptInputData::DELAY // java::lang::Object::jstatic('org::allbinary::input::automation::actions::script::condition::processors::input::GenericProfileActionScriptInputData', 'DELAY')), $node->getChildNodes());
        if (defined($timeNode)) {
            my $delayString = 'org::allbinary::data::tree::dom::DomNodeHelper'->getTextNodeValue($timeNode);
            $self->setTime(int(("" . ($delayString))));
        } else {
            $self->setTime(0);
        }
        $self->setInputRobotInterface('org::allbinary::input::automation::robot::InputRobotFactory'->getInstance()->get($inputTypeString));
    return $self;
}


sub _new1 {
    my ($class, $label) = @_;
    my $self = $class->SUPER::new($label);
    _init_fields($self);
        # super(...) made $self above
        $self->{logUtil}->putF($self->{commonStrings}->{START} . $label, $self, $self->{commonStrings}->{CONSTRUCTOR});
        my $inputRobotFactory = 'org::allbinary::input::automation::robot::InputRobotFactory'->getInstance();
        my $hashtable = $inputRobotFactory->get();
        my $set = $hashtable->keySet();
        my $iterator = $set->iterator();
        $self->setInputRobotInterface($inputRobotFactory->get($iterator->next()));
        $self->setTime(0);
    return $self;
}


sub getTime {
    my ($self) = @_;
    return $self->SUPER::getTime(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTime');
        return unpack('l', pack('L', ($self->{time}) & 0xffffffff));
}


sub setTime {
    my ($self, $time) = @_;
    return $self->SUPER::setTime(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setTime');
        $self->{time} = $time;
}


sub BasicProfileActionScriptInput_toHashMap {
    my ($self) = @_;
    return $self->SUPER::BasicProfileActionScriptInput_toHashMap(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::BasicProfileActionScriptInput_toHashMap');
        my $hashMap = 'org::allbinary::logic::StdUtil'->getInstance()->createHashMap();
        $hashMap->put(($org::allbinary::input::automation::actions::script::condition::processors::input::GenericProfileActionScriptInputData::TYPE // java::lang::Object::jstatic('org::allbinary::input::automation::actions::script::condition::processors::input::GenericProfileActionScriptInputData', 'TYPE')), $self->getInputRobotInterface()->getName());
        $hashMap->put(($org::allbinary::input::automation::actions::script::condition::processors::input::GenericProfileActionScriptInputData::DELAY // java::lang::Object::jstatic('org::allbinary::input::automation::actions::script::condition::processors::input::GenericProfileActionScriptInputData', 'DELAY')), ("" . ($self->getTime())));
        $self->{logUtil}->putF("HashMap: " . java::lang::Object::jstring($hashMap), $self, "toHashMap()");
        return $hashMap;
}


# throws Exception
sub toXmlNode {
    my ($self, $document) = @_;
    return $self->SUPER::toXmlNode(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::w3c::dom::Document'))) && __PACKAGE__->can('SUPER::toXmlNode');
        my $node = 'org::allbinary::data::tree::dom::ModDomHelper'->createNodeWithValueNodes($document, ($org::allbinary::input::automation::actions::script::condition::processors::input::GenericProfileActionScriptInputData::NAME // java::lang::Object::jstatic('org::allbinary::input::automation::actions::script::condition::processors::input::GenericProfileActionScriptInputData', 'NAME')), $self->BasicProfileActionScriptInput_toHashMap());
        return $node;
}


sub setInputRobotInterface {
    my ($self, $inputRobotInterface) = @_;
    return $self->SUPER::setInputRobotInterface(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::input::automation::robot::InputRobotInterface'))) && __PACKAGE__->can('SUPER::setInputRobotInterface');
        $self->{inputRobotInterface} = $inputRobotInterface;
}


sub getInputRobotInterface {
    my ($self) = @_;
    return $self->SUPER::getInputRobotInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getInputRobotInterface');
        return $self->{inputRobotInterface};
}


sub toString {
    my ($self) = @_;
    return $self->SUPER::toString(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toString');
        my $stringBuffer = 'org::allbinary::logic::string::StringMaker'->new();
        $stringBuffer->append(java::lang::Object::jstring($self));
        $stringBuffer->append(" Input Type: ");
        if (defined($self->getInputRobotInterface())) {
            $stringBuffer->append($self->getInputRobotInterface()->getName());
        } else {
            $stringBuffer->append('org::allbinary::logic::string::StringUtil'->getInstance()->{NULL_STRING});
        }
        $stringBuffer->append(" Time: ");
        $stringBuffer->appendlong($self->getTime());
        return java::lang::Object::jstring($stringBuffer);
}

use java::lang::Object ();
use java::util::HashMap ();
use java::util::Iterator ();
use java::util::Set ();
use org::allbinary::data::tree::dom::DomNodeHelper ();
use org::allbinary::data::tree::dom::DomSearchHelper ();
use org::allbinary::data::tree::dom::ModDomHelper ();
use org::allbinary::input::automation::actions::script::condition::processors::BasicProfileActionScriptProcessor ();
use org::allbinary::input::automation::robot::InputRobotFactory ();
use org::allbinary::input::automation::robot::InputRobotInterface ();
use org::allbinary::logic::StdUtil ();
use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::logic::string::StringMaker ();
use org::allbinary::logic::string::StringUtil ();
use org::allbinary::util::ABHashtable ();
use org::w3c::dom::Document ();
use org::w3c::dom::Node ();
use org::allbinary::input::automation::actions::script::condition::processors::input::ProfileActionScriptInputInterface ();
use org::allbinary::input::automation::actions::script::condition::processors::input::GenericProfileActionScriptInputData ();

1;

