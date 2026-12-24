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

package org::allbinary::business::user::modules::configuration::UserConfigurationDomDocumentMapping;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::data::tree::dom::document::mapping::DomDocumentMappingInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{userConfigurationInterface} = undef unless exists $self->{userConfigurationInterface};
}


sub new {
    my ($class, $userConfigurationInterface) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{userConfigurationInterface} = $userConfigurationInterface;
    return $self;
}


# throws Exception
sub toXmlDoc {
    my ($self) = @_;
        my $document = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::document::DomDocumentHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::document::DomDocumentHelper'))->create();
        my $node = ($java::lang::Object::jloaded{'org::allbinary::business::user::modules::configuration::UserConfigurationView'} // java::lang::Object::jload('org::allbinary::business::user::modules::configuration::UserConfigurationView'))->_new1_2($self->{userConfigurationInterface})->toXmlNode($document);
        $document->appendChild($node);
        return $document;
}


# throws Exception
sub toDomDocumentString {
    my ($self) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::document::XmlDocumentHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::document::XmlDocumentHelper'))->toString($self->toXmlDoc());
}

use java::lang::Object ();
# lazy: use org::allbinary::data::tree::dom::document::DomDocumentHelper ();
# lazy: use org::allbinary::data::tree::dom::document::XmlDocumentHelper ();
use org::allbinary::data::tree::dom::document::mapping::DomDocumentMappingInterface ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
# lazy: use org::allbinary::business::user::modules::configuration::UserConfigurationView ();

1;

