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

package views::CustomUriTransformView;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::logic::visual::transform::TransformInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = 'org::allbinary::logic::communication::log::LogUtil'->getInstance();
    $self->{commonStrings} = 'org::allbinary::string::CommonStrings'->getInstance();
    $self->{abeClientInformation} = 'org::allbinary::logic::system::security::licensing::ServiceClientInformationInterfaceFactory'->getInstance();
    $self->{transformInfoInterface} = undef unless exists $self->{transformInfoInterface};
    $self->{transformDocumentInterface} = undef unless exists $self->{transformDocumentInterface};
    $self->{NO_TYPE} = 0;
}


sub new {
    my ($class, $transformInfoInterface) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'->getInstance()->{VIEW})) {
            $self->{logUtil}->putF("View Name: " . $transformInfoInterface->getName(), $self, $self->{commonStrings}->{CONSTRUCTOR});
        }
        $self->setTransformInfoInterface($transformInfoInterface);
        $self->setTransformDocumentInterface('org::allbinary::logic::visual::transform::data::TransformDocumentFactory'->getInstance());
    return $self;
}


sub getTypeId {
    my ($self) = @_;
        return unpack('l', pack('L', ($self->{NO_TYPE}) & 0xffffffff));
}


sub getTransformInfoInterface {
    my ($self) = @_;
        return $self->{transformInfoInterface};
}


sub setTransformInfoInterface {
    my ($self, $transformInfoInterface) = @_;
        $self->{transformInfoInterface} = $transformInfoInterface;
}


sub getTransformDocumentInterface {
    my ($self) = @_;
        return $self->{transformDocumentInterface};
}


sub setTransformDocumentInterface {
    my ($self, $transformDocumentInterface) = @_;
        $self->{transformDocumentInterface} = $transformDocumentInterface;
}


sub toXmlDoc {
    my ($self) = @_;
        return $self->{transformDocumentInterface}->getDoc();
}


# throws Exception
sub getDoc {
    my ($self) = @_;
        my $document = $self->getTransformInfoInterface()->getDataDocument();
        my $dataNode = $self->getTransformDocumentInterface()->getDoc()->importNode($document->getFirstChild(), 1);
        if (defined($dataNode)) {
            $self->getTransformDocumentInterface()->getBaseNode()->appendChild($dataNode);
        }
        return $self->getTransformDocumentInterface()->getDoc();
}


# throws Exception
sub view {
    my ($self) = @_;
        try {
            my $success = 'org::allbinary::data::tree::dom::document::XmlDocumentHelper'->toString($self->getDoc());
            my $result = 'org::allbinary::logic::visual::transform::TransformInfoCustomUriTransformer'->new($self->{abeClientInformation}, $self->getTransformInfoInterface())->translate($success);
            return $result;
        } catch ($e) {
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'->getInstance()->{VIEWERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "view()", $e);
            }
            die $e;
        }
}

use java::lang::Object ();
use org::allbinary::data::tree::dom::document::XmlDocumentHelper ();
use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
use org::allbinary::logic::system::security::licensing::ServiceClientInformationInterfaceFactory ();
use org::allbinary::logic::visual::transform::TransformInfoCustomUriTransformer ();
use org::allbinary::logic::visual::transform::TransformInterface ();
use org::allbinary::logic::visual::transform::data::TransformDocumentFactory ();
use org::allbinary::logic::visual::transform::data::TransformDocumentInterface ();
use org::allbinary::logic::visual::transform::info::TransformInfoInterface ();
use org::allbinary::string::CommonStrings ();
use org::w3c::dom::Document ();
use org::w3c::dom::Node ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();

1;

