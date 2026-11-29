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

package org::allbinary::input::automation::actions::script::condition::TimeIntervalActionScriptCondition;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::input::automation::actions::script::condition::BasicProfileActionScriptCondition','org::allbinary::input::automation::actions::script::condition::TimeIntervalActionScriptConditionInterface';

our $NAME = "Time Interval";

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = 'org::allbinary::logic::communication::log::LogUtil'->getInstance();
    $self->{timeIntervalActionScriptConditionJPanel} = undef unless exists $self->{timeIntervalActionScriptConditionJPanel};
    $self->{timeHelper} = undef unless exists $self->{timeHelper};
}

sub new {
    my ($class, @arguments) = @_;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    return _new0($class, @arguments) if scalar(@arguments) == 0;
    die "No constructor of TimeIntervalActionScriptCondition takes " . scalar(@arguments) . " arguments";
}


sub _new1 {
    my ($class, $node) = @_;
    my $self = $class->SUPER::new($org::allbinary::input::automation::actions::script::condition::TimeIntervalActionScriptCondition::NAME, $node);
    _init_fields($self);
        # super(...) made $self above
        my $actionNode = 'org::allbinary::data::tree::dom::DomSearchHelper'->getNode(($org::allbinary::input::automation::actions::script::condition::TimeIntervalActionScriptConditionData::NAME // java::lang::Object::jstatic('org::allbinary::input::automation::actions::script::condition::TimeIntervalActionScriptConditionData', 'NAME')), $node->getChildNodes());
        if (defined($actionNode)) {
            my $nodeList = $actionNode->getChildNodes();
            for (my $index = 0; $index < $nodeList->getLength(); $index++) {
                my $childNode = $nodeList->item($index);
                if ($childNode->getNodeName()->compareTo(($org::allbinary::input::automation::actions::script::condition::TimeIntervalActionScriptConditionData::TIME // java::lang::Object::jstatic('org::allbinary::input::automation::actions::script::condition::TimeIntervalActionScriptConditionData', 'TIME'))) == 0) {
                    my $interval = 'org::allbinary::data::tree::dom::DomNodeHelper'->getTextNodeValue($childNode);
                    $self->setTimeDelayHelper('org::allbinary::time::TimeDelayHelper'->new(("" . ($interval))));
                } else {
                    die ("Time Interval Action Script Condition Unknown Node");
                }
            }
        } else {
            die ("Time Interval Action Script Condition Node Null");
        }
        $self->init();
    return $self;
}


sub _new0 {
    my ($class) = @_;
    my $self = $class->SUPER::new($org::allbinary::input::automation::actions::script::condition::TimeIntervalActionScriptCondition::NAME);
    _init_fields($self);
        # super(...) made $self above
        $self->setTimeDelayHelper('org::allbinary::time::TimeDelayHelper'->new(0));
        $self->init();
    return $self;
}


sub init {
    my ($self) = @_;
    return $self->SUPER::init(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::init');
        $self->{timeIntervalActionScriptConditionJPanel} = 'org::allbinary::input::automation::actions::script::condition::TimeIntervalActionScriptConditionJPanel'->new($self);
}


sub showDialog {
    my ($self) = @_;
    return $self->SUPER::showDialog(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::showDialog');
        $self->{timeIntervalActionScriptConditionJPanel}->getTimeIntervalActionJDialog()->setVisible(1);
}


sub toHashMap {
    my ($self) = @_;
    return $self->SUPER::toHashMap(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toHashMap');
        my $hashMap = 'org::allbinary::logic::StdUtil'->getInstance()->createHashMap();
        $hashMap->put(($org::allbinary::input::automation::actions::script::condition::TimeIntervalActionScriptConditionData::TIME // java::lang::Object::jstatic('org::allbinary::input::automation::actions::script::condition::TimeIntervalActionScriptConditionData', 'TIME')), ("" . ($self->{timeHelper}->{delay})));
        $self->{logUtil}->putF("HashMap: " . java::lang::Object::jstring($hashMap), $self, "toHashMap()");
        return $hashMap;
}


# throws Exception
sub toXmlNode {
    my ($self, $document) = @_;
    return $self->SUPER::toXmlNode(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::w3c::dom::Document'))) && __PACKAGE__->can('SUPER::toXmlNode');
        my $node = $self->SUPER::toXmlNode($document);
        $node->appendChild('org::allbinary::data::tree::dom::ModDomHelper'->createNodeWithValueNodes($document, ($org::allbinary::input::automation::actions::script::condition::TimeIntervalActionScriptConditionData::NAME // java::lang::Object::jstatic('org::allbinary::input::automation::actions::script::condition::TimeIntervalActionScriptConditionData', 'NAME')), $self->toHashMap()));
        return $node;
}


sub log {
    my ($self) = @_;
    return $self->SUPER::log(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::log');
        $self->{logUtil}->putF("Time Interval: " . $self->{timeHelper}->{delay}, $self, "log");
}


sub getTimeDelayHelper {
    my ($self) = @_;
    return $self->SUPER::getTimeDelayHelper(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTimeDelayHelper');
        return $self->{timeHelper};
}


sub setTimeDelayHelper {
    my ($self, $timeHelper) = @_;
    return $self->SUPER::setTimeDelayHelper(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::time::TimeDelayHelper'))) && __PACKAGE__->can('SUPER::setTimeDelayHelper');
        $self->{timeHelper} = $timeHelper;
}


# throws Exception
sub shouldProcess {
    my ($self, $frame) = @_;
    return $self->SUPER::shouldProcess(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::shouldProcess');
        my $timeHelper = $self->getTimeDelayHelper();
        if ($timeHelper->isTimeTNT()) {
            $timeHelper->setStartTimeTNT();
            return $self->SUPER::shouldProcess($frame);
        }
        return 0;
}

use java::lang::Object ();
use java::util::HashMap ();
use org::allbinary::data::tree::dom::DomNodeHelper ();
use org::allbinary::data::tree::dom::DomSearchHelper ();
use org::allbinary::data::tree::dom::ModDomHelper ();
use org::allbinary::logic::StdUtil ();
use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::time::TimeDelayHelper ();
use org::w3c::dom::Document ();
use org::w3c::dom::Node ();
use org::w3c::dom::NodeList ();
use org::allbinary::input::automation::actions::script::condition::BasicProfileActionScriptCondition ();
use org::allbinary::input::automation::actions::script::condition::TimeIntervalActionScriptConditionInterface ();
use org::allbinary::input::automation::actions::script::condition::TimeIntervalActionScriptConditionData ();
use org::allbinary::input::automation::actions::script::condition::TimeIntervalActionScriptConditionJPanel ();

1;

