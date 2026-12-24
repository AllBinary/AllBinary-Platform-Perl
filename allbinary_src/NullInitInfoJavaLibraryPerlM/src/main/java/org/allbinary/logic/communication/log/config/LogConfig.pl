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
sub getTypeVector {
    my ($self) = @_;
        my $logKeyVector = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        return $logKeyVector;
}

use java::lang::Object ();
# lazy: use org::allbinary::business::entry::EntryData ();
# lazy: use org::allbinary::data::tree::dom::DomNodeHelper ();
# lazy: use org::allbinary::data::tree::dom::DomSearchHelper ();
# lazy: use org::allbinary::logic::java::bool::BooleanUtil ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::w3c::dom::Node ();
# lazy: use org::allbinary::logic::communication::log::config::LogConfigData ();

1;

