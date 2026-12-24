# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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

package org::allbinary::data::tree::dom::document::XmlDocumentHelper;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::data::tree::dom::document::XmlDocumentHelper'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{INDENT_NUMBER} = "indent-number";
    $self->{indent} = 0 unless exists $self->{indent};
    $self->{ignoreDeclaration} = 0 unless exists $self->{ignoreDeclaration};
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::data::tree::dom::document::XmlDocumentHelper::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->init(4, 1);
    return $self;
}


sub init {
    my ($self, $indent, $ignoreDeclaration) = @_;
        $self->{indent} = $indent;
        $self->{ignoreDeclaration} = $ignoreDeclaration;
}


# throws TransformerConfigurationException
sub createTransformer_j2 {
    my ($self, $indent, $ignoreDeclaration) = @_;
        my $booleanFactory = ($java::lang::Object::jloaded{'org::allbinary::logic::java::bool::BooleanFactory'} // java::lang::Object::jload('org::allbinary::logic::java::bool::BooleanFactory'))->getInstance();
        my $transformerFactory = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::XslHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::XslHelper'))->getInstance()->newTransformerFactory();
        try {
            $transformerFactory->setAttribute($self->{INDENT_NUMBER}, $indent);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::IllegalArgumentException')) { my $e = $jexception;
            } else { die $jexception; }}
        my $transformer = $transformerFactory->newTransformer();
        $transformer->setOutputProperty(($javax::xml::transform::OutputKeys::ENCODING // java::lang::Object::jstatic('javax::xml::transform::OutputKeys', 'ENCODING')), ($java::lang::Object::jloaded{'org::allbinary::logic::java::characters::CharacterSetData'} // java::lang::Object::jload('org::allbinary::logic::java::characters::CharacterSetData'))->getInstance()->{UTF_8});
        $transformer->setOutputProperty(($javax::xml::transform::OutputKeys::OMIT_XML_DECLARATION // java::lang::Object::jstatic('javax::xml::transform::OutputKeys', 'OMIT_XML_DECLARATION')), ($ignoreDeclaration ? $booleanFactory->{YES} : $booleanFactory->{NO}));
        $transformer->setOutputProperty(($javax::xml::transform::OutputKeys::INDENT // java::lang::Object::jstatic('javax::xml::transform::OutputKeys', 'INDENT')), $booleanFactory->{YES});
        return $transformer;
}


# throws TransformerConfigurationException
sub createTransformer_j0 {
    my ($self) = @_;
        my $currentIndent = 0;
        my $currentIgnoreDeclaration = 0;
        {; # synchronized ($self)
            $currentIndent = $self->{indent};
            $currentIgnoreDeclaration = $self->{ignoreDeclaration};
        }
        return $self->createTransformer($currentIndent, $currentIgnoreDeclaration);
}

sub createTransformer {
    my ($invocant, @arguments) = @_;
    return createTransformer_j2($invocant, @arguments) if scalar(@arguments) == 2;
    return createTransformer_j0($invocant, @arguments) if scalar(@arguments) == 0;
    die "No method createTransformer takes " . scalar(@arguments) . " arguments";
}


# throws Exception
sub format {
    my ($self, $xmlString) = @_;
        return $self->formatWithTransformer($xmlString, $self->createTransformer());
}


# throws Exception
sub formatWithTransformer {
    my ($self, $xmlString, $transformer) = @_;
        my $src = ($java::lang::Object::jloaded{'org::xml::sax::InputSource'} // java::lang::Object::jload('org::xml::sax::InputSource'))->new('java::io::StringReader'->new($xmlString));
        my $document = 'javax::xml::parsers::DocumentBuilderFactory'->newInstance()->newDocumentBuilder()->parse($src);
        my $out = 'java::io::StringWriter'->new();
        $transformer->transform('javax::xml::transform::dom::DOMSource'->new($document), 'javax::xml::transform::stream::StreamResult'->new($out));
        return java::lang::Object::jstring($out);
}


# throws Exception
sub toString {
    my ($class, $document) = @_;
        try {
            my $domSource = 'javax::xml::transform::dom::DOMSource'->new($document);
            my $byteArrayOutputStream = 'java::io::ByteArrayOutputStream'->new();
            my $streamResult = 'javax::xml::transform::stream::StreamResult'->new($byteArrayOutputStream);
            my $copyTransformerFactory = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::XslHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::XslHelper'))->getInstance()->newTransformerFactory();
            my $copyTransformer = $copyTransformerFactory->newTransformer();
            $copyTransformer->transform($domSource, $streamResult);
            return java::lang::Object::jstring($byteArrayOutputStream);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            die $e;
            } else { die $jexception; }}
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use java::io::ByteArrayOutputStream ();
use java::io::StringReader ();
# use java::io::StringWriter ();
# use java::io::Writer ();
# use javax::xml::parsers::DocumentBuilderFactory ();
# use javax::xml::transform::OutputKeys ();
# use javax::xml::transform::Transformer ();
# use javax::xml::transform::TransformerConfigurationException ();
# use javax::xml::transform::TransformerFactory ();
# use javax::xml::transform::dom::DOMSource ();
# use javax::xml::transform::stream::StreamResult ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::java::bool::BooleanFactory ();
# lazy: use org::allbinary::logic::java::characters::CharacterSetData ();
# lazy: use org::allbinary::data::tree::dom::XslHelper ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::xml::sax::InputSource ();

1;

