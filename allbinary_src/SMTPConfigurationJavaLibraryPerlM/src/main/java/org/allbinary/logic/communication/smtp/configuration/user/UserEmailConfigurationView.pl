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

package org::allbinary::logic::communication::smtp::configuration::user::UserEmailConfigurationView;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::data::tree::dom::DomNodeInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{userEmailConfigurationInterface} = undef unless exists $self->{userEmailConfigurationInterface};
}

sub new {
    my ($class, @arguments) = @_;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    die "No constructor of UserEmailConfigurationView takes " . scalar(@arguments) . " arguments";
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
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{EMAILLOGGING})) {
            $self->{logUtil}->putF($self->{commonStrings}->{CONSTRUCTOR}, $self, $self->{commonStrings}->{CONSTRUCTOR});
        }
        $self->{userEmailConfigurationInterface} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::smtp::configuration::user::UserEmailConfiguration'} // java::lang::Object::jload('org::allbinary::logic::communication::smtp::configuration::user::UserEmailConfiguration'))->new();
        my $childNodeList = $node->getChildNodes();
        my $userEmailEventsConfigurationNode = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomSearchHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomSearchHelper'))->getNodeNoThrow(($org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventsConfigurationData::NAME // java::lang::Object::jstatic('org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventsConfigurationData', 'NAME')), $childNodeList);
        my $userEmailEventsConfigurationView = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventsConfigurationView'} // java::lang::Object::jload('org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventsConfigurationView'))->_new1_1($userEmailEventsConfigurationNode);
        $self->{userEmailConfigurationInterface}->setUserEmailEventsConfigurationInterface($userEmailEventsConfigurationView->getUserEmailEventsConfigurationInterface());
    return $self;
}


sub _new1_2 {
    my ($class, $userEmailConfigurationInterface) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{userEmailConfigurationInterface} = $userEmailConfigurationInterface;
    return $self;
}


sub getEmailConfigurationInterface {
    my ($self) = @_;
        return $self->{userEmailConfigurationInterface};
}


# throws Exception
sub toXmlNode {
    my ($self, $document) = @_;
        my $emailConfigurationMapping = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::smtp::configuration::user::UserEmailConfigurationMapping'} // java::lang::Object::jload('org::allbinary::logic::communication::smtp::configuration::user::UserEmailConfigurationMapping'))->new($self->{userEmailConfigurationInterface});
        my $hashMap = $emailConfigurationMapping->toHashMap();
        my $node = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::ModDomHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::ModDomHelper'))->createNameValueNodes($document, ($org::allbinary::logic::communication::smtp::configuration::user::UserEmailConfigurationData::NAME // java::lang::Object::jstatic('org::allbinary::logic::communication::smtp::configuration::user::UserEmailConfigurationData', 'NAME')), $hashMap);
        my $userEmailConfigurationInterface = $self->getEmailConfigurationInterface();
        my $userEmailEventsConfigurationInterface = $userEmailConfigurationInterface->getUserEmailEventsConfigurationInterface();
        my $userEmailEventsConfigurationView = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventsConfigurationView'} // java::lang::Object::jload('org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventsConfigurationView'))->_new1_2($userEmailEventsConfigurationInterface);
        $node->appendChild($userEmailEventsConfigurationView->toXmlNode($document));
        return $node;
}

use java::lang::Object ();
use java::util::HashMap ();
use org::allbinary::data::tree::dom::DomNodeInterface ();
# lazy: use org::allbinary::data::tree::dom::DomSearchHelper ();
# lazy: use org::allbinary::data::tree::dom::ModDomHelper ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventsConfigurationData ();
# lazy: use org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventsConfigurationInterface ();
# lazy: use org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventsConfigurationView ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
# lazy: use org::w3c::dom::NodeList ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
# lazy: use org::allbinary::logic::communication::smtp::configuration::user::UserEmailConfiguration ();
# lazy: use org::allbinary::logic::communication::smtp::configuration::user::UserEmailConfigurationMapping ();
use org::allbinary::logic::communication::smtp::configuration::user::UserEmailConfigurationData ();

1;

