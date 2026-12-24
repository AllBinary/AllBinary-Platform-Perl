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

package org::allbinary::logic::communication::ftp::configuration::FtpConfigurationView;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::data::tree::dom::DomNodeInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{ftpConfigurationInterface} = undef unless exists $self->{ftpConfigurationInterface};
}

sub new {
    my ($class, @arguments) = @_;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    die "No constructor of FtpConfigurationView takes " . scalar(@arguments) . " arguments";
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
        $self->setFtpConfigurationInterface(($java::lang::Object::jloaded{'org::allbinary::logic::communication::ftp::configuration::FtpConfiguration'} // java::lang::Object::jload('org::allbinary::logic::communication::ftp::configuration::FtpConfiguration'))->new());
        my $chileNodeList = $node->getChildNodes();
        my $server = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomNodeHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomNodeHelper'))->getTextNodeValue(($org::allbinary::logic::communication::ftp::configuration::FtpConfigurationData::SERVER // java::lang::Object::jstatic('org::allbinary::logic::communication::ftp::configuration::FtpConfigurationData', 'SERVER')), $chileNodeList);
        $self->getFtpConfigurationInterface()->setServer($server);
        my $userName = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomNodeHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomNodeHelper'))->getTextNodeValue(($org::allbinary::logic::communication::ftp::configuration::FtpConfigurationData::USERNAME // java::lang::Object::jstatic('org::allbinary::logic::communication::ftp::configuration::FtpConfigurationData', 'USERNAME')), $chileNodeList);
        $self->getFtpConfigurationInterface()->setUserName($userName);
        my $password = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomNodeHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomNodeHelper'))->getTextNodeValue(($org::allbinary::logic::communication::ftp::configuration::FtpConfigurationData::PASSWORD // java::lang::Object::jstatic('org::allbinary::logic::communication::ftp::configuration::FtpConfigurationData', 'PASSWORD')), $chileNodeList);
        $self->getFtpConfigurationInterface()->setPassword($password);
        my $path = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomNodeHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomNodeHelper'))->getTextNodeValue(($org::allbinary::logic::communication::ftp::configuration::FtpConfigurationData::PATH // java::lang::Object::jstatic('org::allbinary::logic::communication::ftp::configuration::FtpConfigurationData', 'PATH')), $chileNodeList);
        $self->getFtpConfigurationInterface()->setPath($path);
    return $self;
}


sub _new1_2 {
    my ($class, $ftpConfigurationInterface) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->setFtpConfigurationInterface($ftpConfigurationInterface);
    return $self;
}


# throws Exception
sub toXmlNode {
    my ($self, $document) = @_;
        my $ftpConfigurationMapping = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::ftp::configuration::FtpConfigurationMapping'} // java::lang::Object::jload('org::allbinary::logic::communication::ftp::configuration::FtpConfigurationMapping'))->new($self->getFtpConfigurationInterface());
        my $hashMap = $ftpConfigurationMapping->toHashMap();
        my $node = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::ModDomHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::ModDomHelper'))->createNameValueNodes($document, ($org::allbinary::logic::communication::ftp::configuration::FtpConfigurationData::NAME // java::lang::Object::jstatic('org::allbinary::logic::communication::ftp::configuration::FtpConfigurationData', 'NAME')), $hashMap);
        return $node;
}


sub getFtpConfigurationInterface {
    my ($self) = @_;
        return $self->{ftpConfigurationInterface};
}


sub setFtpConfigurationInterface {
    my ($self, $ftpConfigurationInterface) = @_;
        $self->{ftpConfigurationInterface} = $ftpConfigurationInterface;
}

use java::lang::Object ();
use java::util::HashMap ();
# lazy: use org::allbinary::data::tree::dom::DomNodeHelper ();
use org::allbinary::data::tree::dom::DomNodeInterface ();
# lazy: use org::allbinary::data::tree::dom::ModDomHelper ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
# lazy: use org::w3c::dom::NodeList ();
# lazy: use org::allbinary::logic::communication::ftp::configuration::FtpConfiguration ();
use org::allbinary::logic::communication::ftp::configuration::FtpConfigurationData ();
# lazy: use org::allbinary::logic::communication::ftp::configuration::FtpConfigurationMapping ();

1;

