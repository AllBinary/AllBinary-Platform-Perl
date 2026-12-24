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

package org::allbinary::logic::communication::log::config::LogConfig;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{isEnabled} = 0 unless exists $self->{isEnabled};
    $self->{name} = undef unless exists $self->{name};
    $self->{description} = undef unless exists $self->{description};
    $self->{path} = undef unless exists $self->{path};
    $self->{fileName} = undef unless exists $self->{fileName};
}

sub new {
    my ($class, @arguments) = @_;
    return _new4($class, @arguments) if scalar(@arguments) == 4;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    die "No constructor of LogConfig takes " . scalar(@arguments) . " arguments";
}


sub _new4 {
    my ($class, $aName, $aDescription, $aPath, $aFileName) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{isEnabled} = 0;
        $self->{name} = $aName;
        $self->{description} = $aDescription;
        $self->{path} = $aPath;
        $self->{fileName} = $aFileName;
    return $self;
}


sub _new1 {
    my ($class, $node) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        my $enabledValueNode = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomSearchHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomSearchHelper'))->getNode(($java::lang::Object::jloaded{'org::allbinary::business::entry::EntryData'} // java::lang::Object::jload('org::allbinary::business::entry::EntryData'))->getInstance()->{ENABLE}, $node->getChildNodes());
        my $isEnabledString = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomNodeHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomNodeHelper'))->getTextNodeValue($enabledValueNode);
        $self->{isEnabled} = ($java::lang::Object::jloaded{'org::allbinary::logic::java::bool::BooleanUtil'} // java::lang::Object::jload('org::allbinary::logic::java::bool::BooleanUtil'))->getInstance()->getFromString($isEnabledString);
        my $logConfigData = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::LogConfigData'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::LogConfigData'))->getInstance();
        my $nameValueNode = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomSearchHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomSearchHelper'))->getNode($logConfigData->{NAME}, $node->getChildNodes());
        $self->{name} = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomNodeHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomNodeHelper'))->getTextNodeValue($nameValueNode);
        my $descriptionValueNode = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomSearchHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomSearchHelper'))->getNode($logConfigData->{DESCRIPTION}, $node->getChildNodes());
        $self->{description} = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomNodeHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomNodeHelper'))->getTextNodeValue($descriptionValueNode);
        my $fileValueNode = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomSearchHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomSearchHelper'))->getNode($logConfigData->{FILE}, $node->getChildNodes());
        $self->{fileName} = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomNodeHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomNodeHelper'))->getTextNodeValue($fileValueNode);
    return $self;
}


sub getName {
    my ($self) = @_;
        return $self->{name};
}


sub isEnabled {
    my ($self) = @_;
        return $self->{isEnabled};
}


sub enable {
    my ($self) = @_;
        $self->{isEnabled} = 1;
}


sub disable {
    my ($self) = @_;
        $self->{isEnabled} = 0;
}


sub getDescription {
    my ($self) = @_;
        return $self->{description};
}


sub getFileName {
    my ($self) = @_;
        return $self->{fileName};
}


sub setName {
    my ($self, $value) = @_;
        $self->{name} = $value;
}


sub setDescription {
    my ($self, $value) = @_;
        $self->{description} = $value;
}


sub setPath {
    my ($self, $value) = @_;
        $self->{path} = $value;
}


sub setFileName {
    my ($self, $value) = @_;
        $self->{fileName} = $value;
}


# throws Exception
sub getDoc {
    my ($self) = @_;
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::globals::URLGLOBALS'} // java::lang::Object::jload('org::allbinary::globals::URLGLOBALS'))->getWebappPath());
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::globals::PATH_GLOBALS'} // java::lang::Object::jload('org::allbinary::globals::PATH_GLOBALS'))->getInstance()->{INIT_PATH});
        $stringBuffer->append($self->getFileName());
        my $file = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::AbFile'} // java::lang::Object::jload('org::allbinary::logic::io::file::AbFile'))->createAbFile(java::lang::Object::jstring($stringBuffer));
        my $document = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::document::DomDocumentHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::document::DomDocumentHelper'))->create(($java::lang::Object::jloaded{'org::allbinary::logic::io::AbFileLocalInputStream'} // java::lang::Object::jload('org::allbinary::logic::io::AbFileLocalInputStream'))->new($file));
        return $document;
}


# throws Exception
sub getTypeVector {
    my ($self) = @_;
        my $logKeyVector = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        my $document = $self->getDoc();
        my $logConfigTypesNodeList = $document->getElementsByTagName(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypesData'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypesData'))->getInstance()->{NAME});
        my $logConfigTypesNode = $logConfigTypesNodeList->item(0);
        my $logConfigTypeNodeVector = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomSearchHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomSearchHelper'))->getAllNodes(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeData'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeData'))->getInstance()->{NAME}, $logConfigTypesNode->getChildNodes());
        my $size = $logConfigTypeNodeVector->size();
        for (my $i = 0; $i < $size; $i++) {
            my $node = $logConfigTypeNodeVector->get($i);
            my $logType = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypes'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypes'))->getInstance($node);
            $logKeyVector->add($logType);
        }
        return $logKeyVector;
}

use java::lang::Object ();
# lazy: use org::allbinary::business::entry::EntryData ();
# lazy: use org::allbinary::data::tree::dom::DomNodeHelper ();
# lazy: use org::allbinary::data::tree::dom::DomSearchHelper ();
# lazy: use org::allbinary::data::tree::dom::document::DomDocumentHelper ();
# lazy: use org::allbinary::globals::PATH_GLOBALS ();
# lazy: use org::allbinary::globals::URLGLOBALS ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigType ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeData ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypesData ();
# lazy: use org::allbinary::logic::io::AbFileLocalInputStream ();
# lazy: use org::allbinary::logic::io::file::AbFile ();
# lazy: use org::allbinary::logic::java::bool::BooleanUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
# lazy: use org::w3c::dom::NodeList ();
# lazy: use org::allbinary::logic::communication::log::config::LogConfigData ();

1;

