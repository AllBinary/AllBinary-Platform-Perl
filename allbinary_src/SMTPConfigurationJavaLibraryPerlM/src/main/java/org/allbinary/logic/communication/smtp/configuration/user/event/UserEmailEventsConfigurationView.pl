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

package org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventsConfigurationView;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::data::tree::dom::DomNodeInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{userEmailEventsConfigurationInterface} = undef unless exists $self->{userEmailEventsConfigurationInterface};
}

sub new {
    my ($class, @arguments) = @_;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    die "No constructor of UserEmailEventsConfigurationView takes " . scalar(@arguments) . " arguments";
}

sub _new1 {
    my ($class, @arguments) = @_;
    return _new1_1($class, @arguments) if 1 && (!defined($arguments[0]) || UNIVERSAL::isa($arguments[0], 'org::w3c::dom::Node'));
    return _new1_2($class, @arguments);
}


sub _new1_1 {
    my ($class, $node) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{userEmailEventsConfigurationInterface} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventsConfiguration'} // java::lang::Object::jload('org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventsConfiguration'))->new();
        my $childNodeList = $node->getChildNodes();
        my $emailEventConfigurationNodeVector = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomSearchHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomSearchHelper'))->getAllNodesNoThrow(($org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventConfigurationData::NAME // java::lang::Object::jstatic('org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventConfigurationData', 'NAME')), $childNodeList);
        my $size = $emailEventConfigurationNodeVector->size();
        for (my $index = 0; $index < $size; $index++) {
            my $userEmailConfigurationNode = $emailEventConfigurationNodeVector->get($index);
            my $userEmailEventConfigurationView = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventConfigurationView'} // java::lang::Object::jload('org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventConfigurationView'))->_new1_1($userEmailConfigurationNode);
            $self->{userEmailEventsConfigurationInterface}->addUserEmailEventConfiguration($userEmailEventConfigurationView->getUserEmailEventConfigurationInterface());
        }
    return $self;
}


sub _new1_2 {
    my ($class, $userEmailEventsConfigurationInterface) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{userEmailEventsConfigurationInterface} = $userEmailEventsConfigurationInterface;
    return $self;
}


sub getUserEmailEventsConfigurationInterface {
    my ($self) = @_;
        return $self->{userEmailEventsConfigurationInterface};
}


# throws Exception
sub toXmlNode {
    my ($self, $document) = @_;
        my $userEmailConfigurationMapping = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventsConfigurationMapping'} // java::lang::Object::jload('org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventsConfigurationMapping'))->new($self->{userEmailEventsConfigurationInterface});
        my $node = $document->createElement(($org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventsConfigurationData::NAME // java::lang::Object::jstatic('org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventsConfigurationData', 'NAME')));
        my $emailEventHashMap = $self->getUserEmailEventsConfigurationInterface()->getEventConfigurationHashMap();
        my $set = $emailEventHashMap->keySet();
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{EMAILLOGGING})) {
            $self->{logUtil}->putF("Number Of Email Events Specified in file: " . $set->size(), $self, $self->{commonStrings}->{CONSTRUCTOR});
        }
        my $eventNameArray = $set->toArray();
        my $size = scalar(@{$eventNameArray});
        for (my $index = 0; $index < $size; $index++) {
            my $eventName = $eventNameArray->[$index];
            my $userEmailEventsConfigurationInterface = $emailEventHashMap->get($eventName);
            my $userEmailEventConfigurationView = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventConfigurationView'} // java::lang::Object::jload('org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventConfigurationView'))->_new1_2($userEmailEventsConfigurationInterface);
            $node->appendChild($userEmailEventConfigurationView->toXmlNode($document));
        }
        return $node;
}

use java::lang::Object ();
use java::util::HashMap ();
use java::util::Set ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
use org::allbinary::data::tree::dom::DomNodeInterface ();
# lazy: use org::allbinary::data::tree::dom::DomSearchHelper ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
# lazy: use org::w3c::dom::NodeList ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
# lazy: use org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventsConfiguration ();
use org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventConfigurationData ();
# lazy: use org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventConfigurationView ();
# lazy: use org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventsConfigurationMapping ();
use org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventsConfigurationData ();

1;

