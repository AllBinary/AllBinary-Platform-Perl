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

package org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileAction;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::data::tree::dom::DomNodeInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{name} = undef unless exists $self->{name};
    $self->{genericProfileActionScript} = undef unless exists $self->{genericProfileActionScript};
    $self->{genericProfileActionJPanel} = undef unless exists $self->{genericProfileActionJPanel};
}

sub new {
    my ($class, @arguments) = @_;
    return _new2($class, @arguments) if scalar(@arguments) == 2;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    die "No constructor of GenericProfileAction takes " . scalar(@arguments) . " arguments";
}


sub _new2 {
    my ($class, $genericProfileActionJPanel, $node) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        my $actionNameNode = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomSearchHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomSearchHelper'))->getNode(($org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionData::NAME // java::lang::Object::jstatic('org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionData', 'NAME')), $node->getChildNodes());
        if (defined($actionNameNode)) {
            $self->{name} = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomNodeHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomNodeHelper'))->getTextNodeValue($actionNameNode);
        } else {
            die java::lang::Throwable::jnew('java::lang::Exception', "Profile Action Name Node Null");
        }
        $self->setGenericProfileActionScript(($java::lang::Object::jloaded{'org::allbinary::input::automation::module::generic::configuration::profile::actions::script::GenericProfileActionScript'} // java::lang::Object::jload('org::allbinary::input::automation::module::generic::configuration::profile::actions::script::GenericProfileActionScript'))->new($self->{genericProfileActionJPanel}, $node));
    return $self;
}


sub _new1 {
    my ($class, $name) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{name} = $name;
        $self->setGenericProfileActionScript(($java::lang::Object::jloaded{'org::allbinary::input::automation::module::generic::configuration::profile::actions::script::GenericProfileActionScript'} // java::lang::Object::jload('org::allbinary::input::automation::module::generic::configuration::profile::actions::script::GenericProfileActionScript'))->new($self->{genericProfileActionJPanel}));
    return $self;
}


sub getName {
    my ($self) = @_;
        return $self->{name};
}


sub setName {
    my ($self, $name) = @_;
        $self->{name} = $name;
}


sub toHashMap {
    my ($self) = @_;
        my $hashMap = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
        $hashMap->put(($org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionData::NAME // java::lang::Object::jstatic('org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionData', 'NAME')), $self->{name});
        $self->{logUtil}->putF("HashMap: " . (java::lang::Object::jstring($hashMap) // 'null'), $self, "toHashMap()");
        return $hashMap;
}


# throws Exception
sub toXmlNode {
    my ($self, $document) = @_;
        my $node = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::ModDomHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::ModDomHelper'))->createNodeWithValueNodes($document, ($org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionData::NAME // java::lang::Object::jstatic('org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionData', 'NAME')), $self->toHashMap());
        $node->appendChild($self->getGenericProfileActionScript()->toXmlNode($document));
        return $node;
}


sub getGenericProfileActionScript {
    my ($self) = @_;
        return $self->{genericProfileActionScript};
}


sub setGenericProfileActionScript {
    my ($self, $genericProfileActionScript) = @_;
        $self->{genericProfileActionScript} = $genericProfileActionScript;
}

use java::lang::Object ();
use java::util::HashMap ();
# lazy: use org::allbinary::data::tree::dom::DomNodeHelper ();
use org::allbinary::data::tree::dom::DomNodeInterface ();
# lazy: use org::allbinary::data::tree::dom::DomSearchHelper ();
# lazy: use org::allbinary::data::tree::dom::ModDomHelper ();
# lazy: use org::allbinary::input::automation::module::generic::configuration::profile::actions::script::GenericProfileActionScript ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
use org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionData ();

1;

