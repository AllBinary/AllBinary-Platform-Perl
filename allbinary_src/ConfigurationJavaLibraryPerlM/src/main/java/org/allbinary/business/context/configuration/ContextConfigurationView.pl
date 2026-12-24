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

package org::allbinary::business::context::configuration::ContextConfigurationView;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::data::tree::dom::DomNodeInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{contextConfigurationInterface} = undef unless exists $self->{contextConfigurationInterface};
}

sub new {
    my ($class, @arguments) = @_;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    die "No constructor of ContextConfigurationView takes " . scalar(@arguments) . " arguments";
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
        $self->{contextConfigurationInterface} = ($java::lang::Object::jloaded{'org::allbinary::business::context::configuration::ContextConfiguration'} // java::lang::Object::jload('org::allbinary::business::context::configuration::ContextConfiguration'))->new();
        my $emailConfigurationNode = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomSearchHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomSearchHelper'))->getNode(($org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfigurationData::NAME // java::lang::Object::jstatic('org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfigurationData', 'NAME')), $childNodeList);
        my $emailServerConfigurationView = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfigurationView'} // java::lang::Object::jload('org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfigurationView'))->new($emailConfigurationNode);
        $self->{contextConfigurationInterface}->setEmailServerConfigurationInterface($emailServerConfigurationView->getEmailConfigurationInterface());
    return $self;
}


sub _new1_2 {
    my ($class, $contextConfigurationInterface) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{contextConfigurationInterface} = $contextConfigurationInterface;
    return $self;
}


sub getContextConfigurationInterface {
    my ($self) = @_;
        return $self->{contextConfigurationInterface};
}


# throws Exception
sub toXmlNode {
    my ($self, $document) = @_;
        my $node = $document->createElement(($java::lang::Object::jloaded{'org::allbinary::business::context::configuration::ContextConfigurationData'} // java::lang::Object::jload('org::allbinary::business::context::configuration::ContextConfigurationData'))->getInstance()->{NAME});
        my $emailServerConfigurationView = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfigurationView'} // java::lang::Object::jload('org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfigurationView'))->new($self->getContextConfigurationInterface()->getEmailServerConfigurationInterface());
        $node->appendChild($emailServerConfigurationView->toXmlNode($document));
        return $node;
}

use java::lang::Object ();
use org::allbinary::data::tree::dom::DomNodeInterface ();
# lazy: use org::allbinary::data::tree::dom::DomSearchHelper ();
use org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfigurationData ();
# lazy: use org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfigurationInterface ();
# lazy: use org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfigurationView ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
# lazy: use org::w3c::dom::NodeList ();
# lazy: use org::allbinary::business::context::configuration::ContextConfiguration ();
# lazy: use org::allbinary::business::context::configuration::ContextConfigurationData ();

1;

