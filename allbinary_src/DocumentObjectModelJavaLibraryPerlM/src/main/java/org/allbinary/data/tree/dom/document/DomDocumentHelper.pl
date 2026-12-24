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

package org::allbinary::data::tree::dom::document::DomDocumentHelper;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';



sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


sub init {
    my ($class) = @_;
        my $commonPhoneStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonPhoneStrings'} // java::lang::Object::jload('org::allbinary::string::CommonPhoneStrings'))->getInstance();
        'java::lang::System'->setProperty("jdk.xml.maxElementDepth", $commonPhoneStrings->{ZERO});
        'java::lang::System'->setProperty("jdk.xml.xpathExprOpLimit", $commonPhoneStrings->{ZERO});
        'java::lang::System'->setProperty("jdk.xml.xpathTotalOpLimit", $commonPhoneStrings->{ZERO});
        my $LIMIT = "500000";
        'java::lang::System'->setProperty("jdk.xml.maxGeneralEntitySizeLimit", $LIMIT);
        'java::lang::System'->setProperty("jdk.xml.totalEntitySizeLimit", $LIMIT);
}


sub create_j0 {
    my ($class) = @_;
        try {
            my $factory = 'javax::xml::parsers::DocumentBuilderFactory'->newInstance();
            my $builder = $factory->newDocumentBuilder();
            my $document = $builder->newDocument();
            return $document;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            return undef;
            } else { die $jexception; }}
}


# throws Exception
sub create_j1_1 {
    my ($class, $inputStream) = @_;
        try {
            my $factory = 'javax::xml::parsers::DocumentBuilderFactory'->newInstance();
            my $builder = $factory->newDocumentBuilder();
            my $document = $builder->parse($inputStream);
            return $document;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            die $e;
            } else { die $jexception; }}
}
BEGIN { *create_jsig_InputStream = \&create_j1_1; }


# throws Exception
sub create_j1_2 {
    my ($class, $xmlString) = @_;
        try {
            my $factory = 'javax::xml::parsers::DocumentBuilderFactory'->newInstance();
            my $builder = $factory->newDocumentBuilder();
            my $document = $builder->parse('java::io::StringBufferInputStream'->new($xmlString));
            return $document;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            die $e;
            } else { die $jexception; }}
}
BEGIN { *create_jsig_String = \&create_j1_2; }

sub create {
    my ($invocant, @arguments) = @_;
    return create_j0($invocant, @arguments) if scalar(@arguments) == 0;
    return create_j1($invocant, @arguments) if scalar(@arguments) == 1;
    die "No method create takes " . scalar(@arguments) . " arguments";
}

sub create_j1 {
    my ($invocant, @arguments) = @_;
    return create_j1_1($invocant, @arguments) if 1 && (!defined($arguments[0]) || UNIVERSAL::isa($arguments[0], 'java::io::InputStream'));
    return create_j1_2($invocant, @arguments);
}

use java::lang::Object ();
use java::io::InputStream ();
# use java::io::StringBufferInputStream ();
# use javax::xml::parsers::DocumentBuilder ();
# use javax::xml::parsers::DocumentBuilderFactory ();
# lazy: use org::allbinary::string::CommonPhoneStrings ();
# lazy: use org::w3c::dom::Document ();
use java::lang::System ();

1;

