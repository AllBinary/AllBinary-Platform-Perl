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

package org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfigurationView;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::data::tree::dom::DomNodeInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{emailServerConfigurationInterface} = undef unless exists $self->{emailServerConfigurationInterface};
}

sub new {
    my ($class, @arguments) = @_;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    die "No constructor of EmailServerConfigurationView takes " . scalar(@arguments) . " arguments";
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
        my $server = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomNodeHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomNodeHelper'))->getTextNodeValue(($org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfigurationData::SERVER // java::lang::Object::jstatic('org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfigurationData', 'SERVER')), $childNodeList);
        my $accountName = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomNodeHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomNodeHelper'))->getTextNodeValue(($org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfigurationData::ACCOUNT // java::lang::Object::jstatic('org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfigurationData', 'ACCOUNT')), $childNodeList);
        my $password = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomNodeHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomNodeHelper'))->getTextNodeValue(($org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfigurationData::PASSWORD // java::lang::Object::jstatic('org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfigurationData', 'PASSWORD')), $childNodeList);
        $self->{emailServerConfigurationInterface} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfiguration'} // java::lang::Object::jload('org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfiguration'))->new($accountName, $password, $server);
    return $self;
}


sub _new1_2 {
    my ($class, $emailServerConfigurationInterface) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{emailServerConfigurationInterface} = $emailServerConfigurationInterface;
    return $self;
}


sub getEmailConfigurationInterface {
    my ($self) = @_;
        return $self->{emailServerConfigurationInterface};
}


# throws Exception
sub toXmlNode {
    my ($self, $document) = @_;
        my $emailConfigurationMapping = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfigurationMapping'} // java::lang::Object::jload('org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfigurationMapping'))->new($self->{emailServerConfigurationInterface});
        my $hashMap = $emailConfigurationMapping->toHashMap();
        my $node = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::ModDomHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::ModDomHelper'))->createNodeWithValueNodes($document, ($org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfigurationData::NAME // java::lang::Object::jstatic('org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfigurationData', 'NAME')), $hashMap);
        return $node;
}

use java::lang::Object ();
use java::util::HashMap ();
# lazy: use org::allbinary::data::tree::dom::DomNodeHelper ();
use org::allbinary::data::tree::dom::DomNodeInterface ();
# lazy: use org::allbinary::data::tree::dom::ModDomHelper ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
# lazy: use org::w3c::dom::NodeList ();
use org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfigurationData ();
# lazy: use org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfiguration ();
# lazy: use org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfigurationMapping ();

1;

