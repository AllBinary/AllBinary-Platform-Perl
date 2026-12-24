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

package org::allbinary::logic::visual::transform::AbTransformer;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::logic::visual::transform::BasicTransformerInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{transformInfoInterface} = undef unless exists $self->{transformInfoInterface};
    $self->{inputStream} = undef unless exists $self->{inputStream};
    $self->{uriResolver} = undef unless exists $self->{uriResolver};
}


sub new {
    my ($class, $transformInfoInterface) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{transformInfoInterface} = $transformInfoInterface;
    return $self;
}


sub getTransformInfoInterface {
    my ($self) = @_;
        return $self->{transformInfoInterface};
}


sub setInputStream {
    my ($self, $inputStream) = @_;
        $self->{inputStream} = $inputStream;
}


sub setURIResolver {
    my ($self, $uriResolver) = @_;
        $self->{uriResolver} = $uriResolver;
}


sub getInputStream {
    my ($self) = @_;
        return $self->{inputStream};
}


sub getURIResolver {
    my ($self) = @_;
        return $self->{uriResolver};
}


sub getStreamSource {
    my ($self) = @_;
        return 'javax::xml::transform::stream::StreamSource'->new($self->getInputStream());
}


# throws Exception
sub translate {
    my ($self, $xmlDocumentStr) = @_;
        try {
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{XMLLOGGING})) {
                $self->{logUtil}->putF("xml: \n" . ($xmlDocumentStr // 'null'), $self, "translate(String xmlDocumentStr)");
            }
            if (!defined($self->getURIResolver())) {
                die java::lang::Throwable::jnew('java::lang::Exception', "No URIResolver");
            }
            my $result = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::XslHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::XslHelper'))->getInstance()->translate($self->getURIResolver(), 'javax::xml::transform::stream::StreamSource'->new($self->getInputStream()), 'javax::xml::transform::stream::StreamSource'->new('java::io::StringBufferInputStream'->new($xmlDocumentStr)));
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{XSLLOGGING})) {
                $self->{logUtil}->putF("translated xml: " . ($result // 'null'), $self, "translate(String xmlDocumentStr)");
            }
            my $transformInfoObjectConfigGeneratorInterface = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::objectConfig::generator::TransformInfoObjectConfigGeneratorFactory'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::objectConfig::generator::TransformInfoObjectConfigGeneratorFactory'))->getInstance()->getInstance($self->getTransformInfoInterface());
            return $transformInfoObjectConfigGeneratorInterface->process($result);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEWERROR})) {
                $self->{logUtil}->put($self->{transformInfoInterface}->log(), $self, "translate(document)", $e);
            }
            die $e;
            } else { die $jexception; }}
}

use java::lang::Object ();
use java::io::InputStream ();
# use java::io::StringBufferInputStream ();
# use javax::xml::transform::URIResolver ();
# use javax::xml::transform::stream::StreamSource ();
# lazy: use org::allbinary::data::tree::dom::XslHelper ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoInterface ();
# lazy: use org::allbinary::logic::visual::transform::info::objectConfig::generator::TransformInfoObjectConfigGenerator ();
# lazy: use org::allbinary::logic::visual::transform::info::objectConfig::generator::TransformInfoObjectConfigGeneratorFactory ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use org::allbinary::logic::visual::transform::BasicTransformerInterface ();

1;

