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

#name="inputAutomationConfiguration", 
package org::allbinary::input::automation::configuration::InputAutomationConfiguration;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

our $FILENAME = "InputAutomationConfig.xml";

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{installed} = 0 unless exists $self->{installed};
    $self->{inputAutomationModuleConfigurationList} = undef unless exists $self->{inputAutomationModuleConfigurationList};
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getFile {
    my ($class) = @_;
        return 'java::io::File'->new($FILENAME);
}


sub isInstalled {
    my ($self) = @_;
        return $self->{installed};
}


sub setInstalled {
    my ($self, $installed) = @_;
        $self->{installed} = $installed;
        $self->{logUtil}->putF("Installed: " . ($installed ? "true" : "false"), $self, "setIntalled");
}


sub getInputAutomationModuleConfigurationList {
    my ($self) = @_;
        return $self->{inputAutomationModuleConfigurationList};
}


# throws Exception
sub save {
    my ($self) = @_;
        my $document = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::document::DomDocumentHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::document::DomDocumentHelper'))->create();
        my $file = 'java::io::File'->new($FILENAME);
        ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::FileUtil'} // java::lang::Object::jload('org::allbinary::logic::io::file::FileUtil'))->getInstance()->copy(($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPath'))->new($file->getAbsolutePath(), ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}), ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPath'))->new(($file->getAbsolutePath() // 'null') . ".bak.xml", ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}));
        my $jaxbContext = 'javax::xml::bind::JAXBContext'->newInstance('org::allbinary::input::automation::configuration::InputAutomationConfiguration');
        my $marshaller = $jaxbContext->createMarshaller();
        $marshaller->setProperty(($javax::xml::bind::Marshaller::JAXB_FORMATTED_OUTPUT // java::lang::Object::jstatic('javax::xml::bind::Marshaller', 'JAXB_FORMATTED_OUTPUT')), 1);
        $marshaller->marshal($self, $document);
        ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::document::DomDocumentFileHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::document::DomDocumentFileHelper'))->save(($java::lang::Object::jloaded{'org::allbinary::logic::io::file::FileWrapperUtil'} // java::lang::Object::jload('org::allbinary::logic::io::file::FileWrapperUtil'))->wrapFile($file), $document);
}

use java::lang::Object ();
use java::io::File ();
# use java::util::List ();
# use javax::xml::bind::JAXBContext ();
# use javax::xml::bind::Marshaller ();
# use javax::xml::bind::annotation::XmlAccessType ();
# use javax::xml::bind::annotation::XmlAccessorType ();
# use javax::xml::bind::annotation::XmlElement ();
# use javax::xml::bind::annotation::XmlRootElement ();
# use javax::xml::bind::annotation::XmlType ();
# lazy: use org::allbinary::data::tree::dom::document::DomDocumentFileHelper ();
# lazy: use org::allbinary::data::tree::dom::document::DomDocumentHelper ();
# lazy: use org::allbinary::input::automation::module::configuration::InputAutomationModuleConfiguration ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::io::file::FileUtil ();
# lazy: use org::allbinary::logic::io::file::FileWrapperUtil ();
# lazy: use org::allbinary::logic::io::path::AbPath ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::w3c::dom::Document ();

1;

