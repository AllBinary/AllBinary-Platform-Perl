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

package org::allbinary::input::automation::module::generic::configuration::profile::GenericProfile;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{name} = undef unless exists $self->{name};
    $self->{vector} = undef unless exists $self->{vector};
    $self->{genericProfileActions} = undef unless exists $self->{genericProfileActions};
}

sub new {
    my ($class, @arguments) = @_;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    die "No constructor of GenericProfile takes " . scalar(@arguments) . " arguments";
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
        $self->setName(($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomNodeHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomNodeHelper'))->getTextNodeValue($node));
        $self->{vector} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        my $nodeList = $node->getChildNodes();
        $self->{logUtil}->putF("Name: " . ($self->getName() // 'null') . " Child Nodes: " . $nodeList->getLength(), $self, "Contructor");
        for (my $index = 0; $index < $nodeList->getLength(); $index++) {
            my $profileNode = $nodeList->item($index);
            if (($profileNode->getNodeName() cmp ($org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerData::NAME // java::lang::Object::jstatic('org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerData', 'NAME'))) == 0) {
                my $genericProfileDataWorkerType = ($java::lang::Object::jloaded{'org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType'} // java::lang::Object::jload('org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType'))->getInstance($profileNode);
                $self->{logUtil}->putF("Adding GenericProfileDataWorkerType: " . (java::lang::Object::jstring($genericProfileDataWorkerType) // 'null'), $self, "Contructor");
                $self->{vector}->add($genericProfileDataWorkerType);
            }
        }
    return $self;
}


sub _new1_2 {
    my ($class, $name) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->setName($name);
        $self->{vector} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    return $self;
}


sub getGenericProfileDataWorkerTypeVector {
    my ($self) = @_;
        return $self->{vector};
}


sub add {
    my ($self, $genericProfileDataWorkerType) = @_;
        if (!($self->{vector}->contains($genericProfileDataWorkerType))) {
            $self->{vector}->add($genericProfileDataWorkerType);
        }
}


sub remove {
    my ($self, $genericProfileDataWorkerType) = @_;
        $self->{vector}->remove($genericProfileDataWorkerType);
}


# throws Exception
sub toXmlNode {
    my ($self, $document) = @_;
        my $node = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::ModDomHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::ModDomHelper'))->createTextNode($document, ($org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileData::NAME // java::lang::Object::jstatic('org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileData', 'NAME')), $self->{name});
        my $size = $self->{vector}->size();
        for (my $index = 0; $index < $size; $index++) {
            my $genericProfileDataWorkerType = $self->{vector}->get($index);
            $node->appendChild($genericProfileDataWorkerType->toXmlNode($document));
        }
        return $node;
}


sub getName {
    my ($self) = @_;
        return $self->{name};
}


sub setName {
    my ($self, $name) = @_;
        $self->{name} = $name;
}


sub getGenericProfileActions {
    my ($self) = @_;
        return $self->{genericProfileActions};
}


sub setGenericProfileActions {
    my ($self, $genericProfileActions) = @_;
        $self->{genericProfileActions} = $genericProfileActions;
}

use java::lang::Object ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::data::tree::dom::DomNodeHelper ();
# lazy: use org::allbinary::data::tree::dom::ModDomHelper ();
# lazy: use org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActions ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
# lazy: use org::w3c::dom::NodeList ();
use org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerData ();
# lazy: use org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType ();
use org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileData ();

1;

