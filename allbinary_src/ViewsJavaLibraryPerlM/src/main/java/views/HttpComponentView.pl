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

package views::HttpComponentView;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::visual::transform::info::TransformInfoHttpComposite','org::allbinary::logic::visual::transform::TransformInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = 'org::allbinary::logic::communication::log::LogUtil'->getInstance();
    $self->{abeClientInformation} = 'org::allbinary::logic::system::security::licensing::ServiceClientInformationInterfaceFactory'->getInstance();
    $self->{domNodeInterfaceVector} = undef unless exists $self->{domNodeInterfaceVector};
    $self->{transformDocumentInterface} = undef unless exists $self->{transformDocumentInterface};
    $self->{NO_TYPE} = 0;
}


sub new {
    my ($class, $transformInfoInterface) = @_;
    my $self = $class->SUPER::new($transformInfoInterface);
    _init_fields($self);
        # super(...) made $self above
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'->getInstance()->{VIEW})) {
            $self->{logUtil}->putF("View Name: " . $transformInfoInterface->getName(), $self, $self->{commonStrings}->{CONSTRUCTOR});
        }
        $self->{domNodeInterfaceVector} = 'org::allbinary::util::BasicArrayListD'->new();
        $self->setTransformDocumentInterface('org::allbinary::logic::visual::transform::data::TransformHttpRequestDocumentFactory'->getInstance($self->getPageContext(), $self->getWeblisketSession()));
    return $self;
}


sub getTypeId {
    my ($self) = @_;
    return $self->SUPER::getTypeId(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTypeId');
        return unpack('l', pack('L', ($self->{NO_TYPE}) & 0xffffffff));
}


sub getTransformDocumentInterface {
    my ($self) = @_;
    return $self->SUPER::getTransformDocumentInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTransformDocumentInterface');
        return $self->{transformDocumentInterface};
}


sub setTransformDocumentInterface {
    my ($self, $transformDocumentInterface) = @_;
    return $self->SUPER::setTransformDocumentInterface(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::visual::transform::data::TransformDocumentInterface'))) && __PACKAGE__->can('SUPER::setTransformDocumentInterface');
        $self->{transformDocumentInterface} = $transformDocumentInterface;
}


sub addDomNodeInterface {
    my ($self, $domNodeInterface) = @_;
    return $self->SUPER::addDomNodeInterface(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::data::tree::dom::DomNodeInterface'))) && __PACKAGE__->can('SUPER::addDomNodeInterface');
        $self->{domNodeInterfaceVector}->add($domNodeInterface);
}


# throws Exception
sub toXmlDoc {
    my ($self) = @_;
    return $self->SUPER::toXmlDoc(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toXmlDoc');
        try {
            my $size = $self->{domNodeInterfaceVector}->size();
            for (my $index = 0; $index < $size; $index++) {
                my $domNodeInterface = $self->{domNodeInterfaceVector}->get($index);
                $self->{transformDocumentInterface}->getBaseNode()->appendChild($domNodeInterface->toXmlNode($self->{transformDocumentInterface}->getDoc()));
            }
            return $self->getTransformDocumentInterface()->getDoc();
        } catch ($e) {
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'->getInstance()->{VIEWERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "toXmlDoc()", $e);
            }
            die $e;
        }
}


# throws Exception
sub getDoc {
    my ($self) = @_;
    return $self->SUPER::getDoc(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getDoc');
        my $document = $self->getTransformInfoInterface()->getDataDocument();
        my $node = 'org::allbinary::data::tree::dom::DomNodeHelper'->getFirstChildElement($document);
        if (defined($node)) {
            my $dataNode = $self->getTransformDocumentInterface()->getDoc()->importNode($node, 1);
            if (defined($dataNode)) {
                $self->getTransformDocumentInterface()->getBaseNode()->appendChild($dataNode);
            }
        }
        return $self->getTransformDocumentInterface()->getDoc();
}


# throws Exception
sub view {
    my ($self) = @_;
    return $self->SUPER::view(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::view');
        try {
            $self->toXmlDoc();
            my $success = 'org::allbinary::data::tree::dom::document::XmlDocumentHelper'->toString($self->getDoc());
            my $result = 'org::allbinary::logic::visual::transform::BasicTransformer'->new($self->{abeClientInformation}, $self->getTransformInfoInterface())->translate($success);
            return $result;
        } catch ($e) {
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'->getInstance()->{TAGHELPERERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "view()", $e);
            }
            die $e;
        }
}


# throws Exception
sub getTransformInfoInterface {
    my ($self) = @_;
    return $self->SUPER::getTransformInfoInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTransformInfoInterface');
        return $self->SUPER::getTransformInfoInterface();
}

use java::lang::Object ();
use org::allbinary::util::BasicArrayList ();
use org::allbinary::util::BasicArrayListD ();
use org::allbinary::data::tree::dom::DomNodeHelper ();
use org::allbinary::data::tree::dom::DomNodeInterface ();
use org::allbinary::data::tree::dom::document::XmlDocumentHelper ();
use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
use org::allbinary::logic::system::security::licensing::ServiceClientInformationInterfaceFactory ();
use org::allbinary::logic::visual::transform::BasicTransformer ();
use org::allbinary::logic::visual::transform::TransformInterface ();
use org::allbinary::logic::visual::transform::data::TransformDocumentInterface ();
use org::allbinary::logic::visual::transform::data::TransformHttpRequestDocumentFactory ();
use org::allbinary::logic::visual::transform::info::TransformInfoHttpComposite ();
use org::allbinary::logic::visual::transform::info::TransformInfoInterface ();
use org::w3c::dom::Document ();
use org::w3c::dom::Node ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();

1;

