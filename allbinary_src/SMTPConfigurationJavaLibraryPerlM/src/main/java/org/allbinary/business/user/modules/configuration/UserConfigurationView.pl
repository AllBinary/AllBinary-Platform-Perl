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

package org::allbinary::business::user::modules::configuration::UserConfigurationView;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::data::tree::dom::DomNodeInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{userConfigurationInterface} = undef unless exists $self->{userConfigurationInterface};
}

sub new {
    my ($class, @arguments) = @_;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    die "No constructor of UserConfigurationView takes " . scalar(@arguments) . " arguments";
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
        $self->{userConfigurationInterface} = ($java::lang::Object::jloaded{'org::allbinary::business::user::modules::configuration::UserConfiguration'} // java::lang::Object::jload('org::allbinary::business::user::modules::configuration::UserConfiguration'))->new();
        my $childNodeList = $node->getChildNodes();
        my $emailConfigurationNode = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomSearchHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomSearchHelper'))->getNode(($org::allbinary::logic::communication::smtp::configuration::user::UserEmailConfigurationData::NAME // java::lang::Object::jstatic('org::allbinary::logic::communication::smtp::configuration::user::UserEmailConfigurationData', 'NAME')), $childNodeList);
        my $userEmailConfigurationView = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::smtp::configuration::user::UserEmailConfigurationView'} // java::lang::Object::jload('org::allbinary::logic::communication::smtp::configuration::user::UserEmailConfigurationView'))->_new1_1($emailConfigurationNode);
        my $userEmailConfigurationInterface = $userEmailConfigurationView->getEmailConfigurationInterface();
        $self->{userConfigurationInterface}->setUserEmailConfigurationInterface($userEmailConfigurationInterface);
        my $timeCreatedNode = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomSearchHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomSearchHelper'))->getNode(($java::lang::Object::jloaded{'org::allbinary::business::entry::EntryData'} // java::lang::Object::jload('org::allbinary::business::entry::EntryData'))->getInstance()->{TIMECREATED}, $childNodeList);
        my $timeCreatedView = ($java::lang::Object::jloaded{'org::allbinary::business::time::created::TimeCreatedView'} // java::lang::Object::jload('org::allbinary::business::time::created::TimeCreatedView'))->_new1_2($timeCreatedNode);
        $self->{userConfigurationInterface}->setTimeCreated($timeCreatedView->getTimeCreated());
        my $timeLastModifiedNode = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomSearchHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomSearchHelper'))->getNode(($java::lang::Object::jloaded{'org::allbinary::business::entry::EntryData'} // java::lang::Object::jload('org::allbinary::business::entry::EntryData'))->getInstance()->{LASTMODIFIED}, $childNodeList);
        my $timeLastModifiedView = ($java::lang::Object::jloaded{'org::allbinary::business::time::modified::TimeLastModifiedView'} // java::lang::Object::jload('org::allbinary::business::time::modified::TimeLastModifiedView'))->_new1_2($timeLastModifiedNode);
        $self->{userConfigurationInterface}->setTimeLastModified($timeLastModifiedView->getTimeLastModified());
    return $self;
}


sub _new1_2 {
    my ($class, $userConfigurationInterface) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{userConfigurationInterface} = $userConfigurationInterface;
    return $self;
}


sub getUserConfigurationInterface {
    my ($self) = @_;
        return $self->{userConfigurationInterface};
}


# throws Exception
sub toXmlNode {
    my ($self, $document) = @_;
        my $node = $document->createElement(($org::allbinary::business::user::modules::configuration::UserConfigurationData::NAME // java::lang::Object::jstatic('org::allbinary::business::user::modules::configuration::UserConfigurationData', 'NAME')));
        my $userEmailConfigurationView = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::smtp::configuration::user::UserEmailConfigurationView'} // java::lang::Object::jload('org::allbinary::logic::communication::smtp::configuration::user::UserEmailConfigurationView'))->_new1_2($self->{userConfigurationInterface}->getUserEmailConfigurationInterface());
        $node->appendChild($userEmailConfigurationView->toXmlNode($document));
        my $timeCreatedView = ($java::lang::Object::jloaded{'org::allbinary::business::time::created::TimeCreatedView'} // java::lang::Object::jload('org::allbinary::business::time::created::TimeCreatedView'))->_new1_1($self->{userConfigurationInterface}->getTimeCreated());
        $node->appendChild($timeCreatedView->toXmlNode($document));
        my $timeLastModifiedView = ($java::lang::Object::jloaded{'org::allbinary::business::time::modified::TimeLastModifiedView'} // java::lang::Object::jload('org::allbinary::business::time::modified::TimeLastModifiedView'))->_new1_1($self->{userConfigurationInterface}->getTimeLastModified());
        $node->appendChild($timeLastModifiedView->toXmlNode($document));
        return $node;
}

use java::lang::Object ();
# lazy: use org::allbinary::business::entry::EntryData ();
# lazy: use org::allbinary::business::time::created::TimeCreatedView ();
# lazy: use org::allbinary::business::time::modified::TimeLastModifiedView ();
use org::allbinary::data::tree::dom::DomNodeInterface ();
# lazy: use org::allbinary::data::tree::dom::DomSearchHelper ();
use org::allbinary::logic::communication::smtp::configuration::user::UserEmailConfigurationData ();
# lazy: use org::allbinary::logic::communication::smtp::configuration::user::UserEmailConfigurationInterface ();
# lazy: use org::allbinary::logic::communication::smtp::configuration::user::UserEmailConfigurationView ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
# lazy: use org::w3c::dom::NodeList ();
# lazy: use org::allbinary::business::user::modules::configuration::UserConfiguration ();
use org::allbinary::business::user::modules::configuration::UserConfigurationData ();

1;

