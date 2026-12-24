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

package org::allbinary::business::context::configuration::ContextConfigurationInterfaceFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::business::context::configuration::ContextConfigurationInterfaceFactory'->new() };


sub getInstance_j0 {
    my ($class) = @_;
        return $org::allbinary::business::context::configuration::ContextConfigurationInterfaceFactory::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


# throws Exception
sub getInstance_j1_1 {
    my ($self, $document) = @_;
        my $contextConfigurationData = ($java::lang::Object::jloaded{'org::allbinary::business::context::configuration::ContextConfigurationData'} // java::lang::Object::jload('org::allbinary::business::context::configuration::ContextConfigurationData'))->getInstance();
        my $contextConfigurationNode = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomSearchHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomSearchHelper'))->getNode($contextConfigurationData->{NAME}, $document->getChildNodes());
        return ($java::lang::Object::jloaded{'org::allbinary::business::context::configuration::ContextConfigurationView'} // java::lang::Object::jload('org::allbinary::business::context::configuration::ContextConfigurationView'))->_new1_1($contextConfigurationNode)->getContextConfigurationInterface();
}
BEGIN { *getInstance_jsig_Document = \&getInstance_j1_1; }


# throws Exception
sub getInstance_j1_2 {
    my ($self, $contextName) = @_;
        my $abPath = ($java::lang::Object::jloaded{'org::allbinary::business::context::configuration::ContextConfigurationPathUtil'} // java::lang::Object::jload('org::allbinary::business::context::configuration::ContextConfigurationPathUtil'))->getAbPath($contextName);
        my $contextConfigurationData = ($java::lang::Object::jloaded{'org::allbinary::business::context::configuration::ContextConfigurationData'} // java::lang::Object::jload('org::allbinary::business::context::configuration::ContextConfigurationData'))->getInstance();
        my $documentString = ($java::lang::Object::jloaded{'org::allbinary::logic::control::crypt::file::CryptFileReader'} // java::lang::Object::jload('org::allbinary::logic::control::crypt::file::CryptFileReader'))->new($contextConfigurationData->{UNCRYPTED_EXTENSION}, $contextConfigurationData->{ENCRYPTED_EXTENSION})->get($abPath);
        my $document = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::document::DomDocumentHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::document::DomDocumentHelper'))->create($documentString);
        return $self->getInstance_jsig_Document($document);
}
BEGIN { *getInstance_jsig_String = \&getInstance_j1_2; }

sub getInstance {
    my ($invocant, @arguments) = @_;
    return getInstance_j0($invocant, @arguments) if scalar(@arguments) == 0;
    return getInstance_j1($invocant, @arguments) if scalar(@arguments) == 1;
    die "No method getInstance takes " . scalar(@arguments) . " arguments";
}

sub getInstance_j1 {
    my ($invocant, @arguments) = @_;
    return getInstance_j1_1($invocant, @arguments) if 1 && (!defined($arguments[0]) || UNIVERSAL::isa($arguments[0], 'org::w3c::dom::Document'));
    return getInstance_j1_2($invocant, @arguments);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::data::tree::dom::DomSearchHelper ();
# lazy: use org::allbinary::data::tree::dom::document::DomDocumentHelper ();
# lazy: use org::allbinary::logic::control::crypt::file::CryptFileReader ();
# lazy: use org::allbinary::logic::io::path::AbPath ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
# lazy: use org::allbinary::business::context::configuration::ContextConfigurationData ();
# lazy: use org::allbinary::business::context::configuration::ContextConfigurationView ();
# lazy: use org::allbinary::business::context::configuration::ContextConfigurationPathUtil ();

1;

