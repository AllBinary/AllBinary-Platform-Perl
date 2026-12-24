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

#import org.allbinary.data.tree.dom.document.DomDocumentHelper;
package org::allbinary::data::tree::dom::XslHelper;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::data::tree::dom::XslHelper'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{processor} = ($org::allbinary::data::tree::dom::Processor::JAXP // java::lang::Object::jstatic('org::allbinary::data::tree::dom::Processor', 'JAXP'));
}


sub getProcessor {
    my ($self) = @_;
        return $self->{processor};
}


sub setProcessor {
    my ($self, $processor) = @_;
        $self->{processor} = 'java::util::Objects'->requireNonNull($processor);
}


sub newTransformerFactory {
    my ($self) = @_;
        return $self->{processor}->newTransformerFactory();
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::data::tree::dom::XslHelper::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


# throws Exception
sub translate_j3_1 {
    my ($self, $xsltStreamSource, $xmlStreamSource, $streamResult) = @_;
        try {
            my $transformerFactory = $self->newTransformerFactory();
            my $transformer = $transformerFactory->newTransformer($xsltStreamSource);
            $transformer->transform($xmlStreamSource, $streamResult);
            return $streamResult->getOutputStream();
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            die $e;
            } else { die $jexception; }}
}
BEGIN { *translate_jsig_StreamSource_StreamSource_StreamResult = \&translate_j3_1; }


# throws Exception
sub translate_j4 {
    my ($self, $resolver, $xsltStreamSource, $xmlStreamSource, $streamResult) = @_;
        try {
            my $tFactory = $self->newTransformerFactory();
            $tFactory->setURIResolver($resolver);
            my $transformer = $tFactory->newTransformer($xsltStreamSource);
            $transformer->transform($xmlStreamSource, $streamResult);
            return $streamResult->getOutputStream();
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            die $e;
            } else { die $jexception; }}
}


# throws Exception
sub translateTemplate {
    my ($self, $templates, $xmlStreamSource) = @_;
        try {
            my $outputStream = 'java::io::ByteArrayOutputStream'->new();
            my $streamResult = 'javax::xml::transform::stream::StreamResult'->new($outputStream);
            $templates->newTransformer()->transform($xmlStreamSource, $streamResult);
            return java::lang::Object::jstring($streamResult->getOutputStream());
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            die $e;
            } else { die $jexception; }}
}


# throws Exception
sub translate_j2_1 {
    my ($self, $xsltStreamSource, $xmlDocument) = @_;
        try {
            my $outputStream = 'java::io::ByteArrayOutputStream'->new();
            return java::lang::Object::jstring($self->translate_jsig_StreamSource_StreamSource_StreamResult($xsltStreamSource, 'javax::xml::transform::stream::StreamSource'->new('java::io::StringBufferInputStream'->new(($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::document::XmlDocumentHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::document::XmlDocumentHelper'))->toString($xmlDocument))), 'javax::xml::transform::stream::StreamResult'->new($outputStream)));
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            die $e;
            } else { die $jexception; }}
}
BEGIN { *translate_jsig_StreamSource_Document = \&translate_j2_1; }


# throws Exception
sub translate_j2_2 {
    my ($self, $xsltStreamSource, $xmlStreamSource) = @_;
        try {
            my $outputStream = 'java::io::ByteArrayOutputStream'->new();
            return java::lang::Object::jstring($self->translate_jsig_StreamSource_StreamSource_StreamResult($xsltStreamSource, $xmlStreamSource, 'javax::xml::transform::stream::StreamResult'->new($outputStream)));
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            die $e;
            } else { die $jexception; }}
}
BEGIN { *translate_jsig_StreamSource_StreamSource = \&translate_j2_2; }


# throws Exception
sub translate_j3_2 {
    my ($self, $resolver, $xsltStreamSource, $xmlStreamSource) = @_;
        try {
            my $outputStream = 'java::io::ByteArrayOutputStream'->new();
            return java::lang::Object::jstring($self->translate($resolver, $xsltStreamSource, $xmlStreamSource, 'javax::xml::transform::stream::StreamResult'->new($outputStream)));
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            die $e;
            } else { die $jexception; }}
}
BEGIN { *translate_jsig_URIResolver_StreamSource_StreamSource = \&translate_j3_2; }

sub translate {
    my ($invocant, @arguments) = @_;
    return translate_j3($invocant, @arguments) if scalar(@arguments) == 3;
    return translate_j4($invocant, @arguments) if scalar(@arguments) == 4;
    return translate_j2($invocant, @arguments) if scalar(@arguments) == 2;
    die "No method translate takes " . scalar(@arguments) . " arguments";
}

sub translate_j3 {
    my ($invocant, @arguments) = @_;
    return translate_j3_1($invocant, @arguments) if 1 && (!defined($arguments[0]) || (ref($arguments[0]) && ref($arguments[0]) ne 'ARRAY')) && (!defined($arguments[1]) || (ref($arguments[1]) && ref($arguments[1]) ne 'ARRAY')) && (!defined($arguments[2]) || (ref($arguments[2]) && ref($arguments[2]) ne 'ARRAY'));
    return translate_j3_2($invocant, @arguments);
}

sub translate_j2 {
    my ($invocant, @arguments) = @_;
    return translate_j2_1($invocant, @arguments) if 1 && (!defined($arguments[0]) || (ref($arguments[0]) && ref($arguments[0]) ne 'ARRAY')) && (!defined($arguments[1]) || UNIVERSAL::isa($arguments[1], 'org::w3c::dom::Document'));
    return translate_j2_2($invocant, @arguments);
}


# throws Exception
sub export {
    my ($self, $outputFile, $xsltFilePath, $xmlDocument) = @_;
        try {
            $outputFile->createNewFile();
            $self->translate_jsig_StreamSource_StreamSource_StreamResult('javax::xml::transform::stream::StreamSource'->new($xsltFilePath), 'javax::xml::transform::stream::StreamSource'->new('java::io::StringBufferInputStream'->new(($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::document::XmlDocumentHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::document::XmlDocumentHelper'))->toString($xmlDocument))), 'javax::xml::transform::stream::StreamResult'->new($outputFile));
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            die $e;
            } else { die $jexception; }}
}
{
    package org::allbinary::data::tree::dom::Processor;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'java::lang::Object';
    
    our $QUIXSLT_FACTORY_PROPERTY = "allbinary.xslt.quixslt.factory";
    tie our $GAE, 'java::lang::LazyStatic', sub { __PACKAGE__->named("GAE", "org.apache.xalan.processor.TransformerFactoryImpl") };
    tie our $JAXP, 'java::lang::LazyStatic', sub { 'org::allbinary::data::tree::dom::Processor'->new("JAXP", # Otherwise - expression - MethodReferenceExpr
) };
    tie our $JDK_XSLTC, 'java::lang::LazyStatic', sub { __PACKAGE__->named("JDK_XSLTC", "com.sun.org.apache.xalan.internal.xsltc.trax.TransformerFactoryImpl") };
    tie our $SAXON, 'java::lang::LazyStatic', sub { __PACKAGE__->named("SAXON", "net.sf.saxon.TransformerFactoryImpl") };
    tie our $XALAN, 'java::lang::LazyStatic', sub { __PACKAGE__->named("XALAN", "org.apache.xalan.xsltc.trax.TransformerFactoryImpl") };
    tie our $QUIXSLT, 'java::lang::LazyStatic', sub { 'org::allbinary::data::tree::dom::Processor'->new("QUIXSLT", # Otherwise - expression - MethodReferenceExpr
) };

    sub _init_fields {
        my ($self) = @_;
        $self->{name} = undef unless exists $self->{name};
        $self->{factory} = undef unless exists $self->{factory};
    }
    

    sub new {
        my ($class, $name, $factory) = @_;
        my $self = bless({}, $class);
        _init_fields($self);
            $self->{name} = $name;
            $self->{factory} = $factory;
        return $self;
    }
    

    sub named {
        my ($class, $name, $factoryClass) = @_;
            return 'org::allbinary::data::tree::dom::Processor'->new($name, # Otherwise - expression - LambdaExpr
);
    }
    

    sub loadFactory {
        my ($class, $factoryClass) = @_;
            return 'javax::xml::transform::TransformerFactory'->newInstance($factoryClass, 'java::lang::Thread'->currentThread()->getContextClassLoader());
    }
    

    sub newQuiXsltFactory {
        my ($class) = @_;
            my $factoryClass = ('java::lang::System'->getProperty($QUIXSLT_FACTORY_PROPERTY, "") =~ s/^\s+|\s+$//gr);
            if ((length($factoryClass) == 0)) {
                die java::lang::Throwable::jnew('javax::xml::transform::TransformerFactoryConfigurationError', "QuiXSLT requires a JAXP adapter on the classpath. Set " . ($QUIXSLT_FACTORY_PROPERTY // 'null') . " to its TransformerFactory class name.");
            }
            return __PACKAGE__->loadFactory($factoryClass);
    }
    

    sub newTransformerFactory {
        my ($self) = @_;
            return $self->{factory}->get();
    }
    

    sub toString {
        my ($self) = @_;
            return $self->{name};
    }
    }

{
    # Caches a single stylesheet and recompiles it when the selected processor changes. 
    package org::allbinary::data::tree::dom::TemplatesCache;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'java::lang::Object';
    

    sub _init_fields {
        my ($self) = @_;
        $self->{resolver} = undef unless exists $self->{resolver};
        $self->{processor} = undef unless exists $self->{processor};
        $self->{templates} = undef unless exists $self->{templates};
    }
    

    sub new {
        my ($class, $resolver) = @_;
        my $self = bless({}, $class);
        _init_fields($self);
            $self->{resolver} = $resolver;
        return $self;
    }
    

    # throws Exception
    sub get {
        my ($self, $stylesheet) = @_;
            my $selected = 'org::allbinary::data::tree::dom::XslHelper'->getInstance()->getProcessor();
            if (!defined($self->{templates}) || !java::lang::Object::jsame($self->{processor}, $selected)
            ) {
                my $factory = $selected->newTransformerFactory();
                $factory->setURIResolver($self->{resolver});
                $self->{templates} = $factory->newTemplates($stylesheet->call());
                $self->{processor} = $selected;
            }
            return $self->{templates};
    }
    }


use java::lang::Object ();
use java::lang::LazyStatic ();
use java::io::ByteArrayOutputStream ();
use java::io::File ();
# use java::io::OutputStream ();
# use java::io::StringBufferInputStream ();
# use java::util::Objects ();
# use java::util::concurrent::Callable ();
# use java::util::function::Supplier ();
# use javax::xml::transform::Source ();
# use javax::xml::transform::Templates ();
# use javax::xml::transform::Transformer ();
# use javax::xml::transform::TransformerFactory ();
# use javax::xml::transform::TransformerFactoryConfigurationError ();
# use javax::xml::transform::URIResolver ();
# use javax::xml::transform::stream::StreamResult ();
# use javax::xml::transform::stream::StreamSource ();
# lazy: use org::allbinary::data::tree::dom::document::XmlDocumentHelper ();
# lazy: use org::w3c::dom::Document ();
use java::lang::Thread ();
use java::lang::System ();

1;

