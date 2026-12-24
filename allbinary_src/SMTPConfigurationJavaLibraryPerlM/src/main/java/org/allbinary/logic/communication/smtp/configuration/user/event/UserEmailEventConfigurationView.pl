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

package org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventConfigurationView;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::data::tree::dom::DomNodeInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{userEmailEventConfigurationInterface} = undef unless exists $self->{userEmailEventConfigurationInterface};
}

sub new {
    my ($class, @arguments) = @_;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    die "No constructor of UserEmailEventConfigurationView takes " . scalar(@arguments) . " arguments";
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
        my $childNodeList = $node->getChildNodes();
        my $hashMap = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
        my $name = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomNodeHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomNodeHelper'))->getTextNodeValue(($org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventConfigurationData::NAME // java::lang::Object::jstatic('org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventConfigurationData', 'NAME')), $childNodeList);
        $hashMap->put(($org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventConfigurationData::NAME // java::lang::Object::jstatic('org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventConfigurationData', 'NAME')), $name);
        my $eventListenerClassPath = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomNodeHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomNodeHelper'))->getTextNodeValue(($org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventConfigurationData::LISTENER_CLASSPATH // java::lang::Object::jstatic('org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventConfigurationData', 'LISTENER_CLASSPATH')), $childNodeList);
        $hashMap->put(($org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventConfigurationData::LISTENER_CLASSPATH // java::lang::Object::jstatic('org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventConfigurationData', 'LISTENER_CLASSPATH')), $eventListenerClassPath);
        $self->setUserEmailEventConfigurationInterface(($java::lang::Object::jloaded{'org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventConfiguration'} // java::lang::Object::jload('org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventConfiguration'))->new($hashMap));
    return $self;
}


sub _new1_2 {
    my ($class, $userEmailEventConfigurationInterface) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->setUserEmailEventConfigurationInterface($userEmailEventConfigurationInterface);
    return $self;
}


# throws Exception
sub toXmlNode {
    my ($self, $document) = @_;
        my $userEmailEventConfigurationMapping = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventConfigurationMapping'} // java::lang::Object::jload('org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventConfigurationMapping'))->new($self->getUserEmailEventConfigurationInterface());
        my $hashMap = $userEmailEventConfigurationMapping->toHashMap();
        my $node = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::ModDomHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::ModDomHelper'))->createNameValueNodes($document, ($org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventConfigurationData::NAME // java::lang::Object::jstatic('org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventConfigurationData', 'NAME')), $hashMap);
        return $node;
}


sub getUserEmailEventConfigurationInterface {
    my ($self) = @_;
        return $self->{userEmailEventConfigurationInterface};
}


sub setUserEmailEventConfigurationInterface {
    my ($self, $userEmailEventConfigurationInterface) = @_;
        $self->{userEmailEventConfigurationInterface} = $userEmailEventConfigurationInterface;
}

use java::lang::Object ();
use java::util::HashMap ();
# lazy: use org::allbinary::data::tree::dom::DomNodeHelper ();
use org::allbinary::data::tree::dom::DomNodeInterface ();
# lazy: use org::allbinary::data::tree::dom::ModDomHelper ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
# lazy: use org::w3c::dom::NodeList ();
use org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventConfigurationData ();
# lazy: use org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventConfiguration ();
# lazy: use org::allbinary::logic::communication::smtp::configuration::user::event::UserEmailEventConfigurationMapping ();

1;

