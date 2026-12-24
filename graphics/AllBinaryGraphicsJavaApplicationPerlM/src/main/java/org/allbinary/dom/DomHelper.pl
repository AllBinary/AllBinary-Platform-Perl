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

package org::allbinary::dom::DomHelper;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::dom::DomHelper'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::dom::DomHelper::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub createDocument_j0 {
    my ($self) = @_;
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
sub createDocument_j1 {
    my ($self, $xmlFile) = @_;
        try {
            my $factory = 'javax::xml::parsers::DocumentBuilderFactory'->newInstance();
            my $builder = $factory->newDocumentBuilder();
            my $document = $builder->parse($xmlFile);
            return $document;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            die $e;
            } else { die $jexception; }}
}

sub createDocument {
    my ($invocant, @arguments) = @_;
    return createDocument_j0($invocant, @arguments) if scalar(@arguments) == 0;
    return createDocument_j1($invocant, @arguments) if scalar(@arguments) == 1;
    die "No method createDocument takes " . scalar(@arguments) . " arguments";
}


# throws Exception
sub toString {
    my ($self, $document) = @_;
        try {
            my $domSource = 'javax::xml::transform::dom::DOMSource'->new($document);
            my $byteArrayOutputStream = 'java::io::ByteArrayOutputStream'->new();
            my $streamResult = 'javax::xml::transform::stream::StreamResult'->new($byteArrayOutputStream);
            my $copyTransformerFactory = 'javax::xml::transform::TransformerFactory'->newInstance();
            my $copyTransformer = $copyTransformerFactory->newTransformer();
            $copyTransformer->transform($domSource, $streamResult);
            return java::lang::Object::jstring($byteArrayOutputStream);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            die $e;
            } else { die $jexception; }}
}


# throws Exception
sub save {
    my ($self, $file, $document) = @_;
        try {
            my $copyTransformerFactory = 'javax::xml::transform::TransformerFactory'->newInstance();
            my $copyTransformer = $copyTransformerFactory->newTransformer();
            my $domSource = 'javax::xml::transform::dom::DOMSource'->new($document);
            $file->createNewFile();
            my $streamResult = 'javax::xml::transform::stream::StreamResult'->new($file);
            $copyTransformer->transform($domSource, $streamResult);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            die $e;
            } else { die $jexception; }}
}


# throws Exception
sub getChildNodeList {
    my ($self, $nodeName, $nodeList) = @_;
        my $numberOfNodes = $nodeList->getLength();
        for (my $index = 0; $index < $numberOfNodes; $index++) {
            my $node = $nodeList->item($index);
            if (($node->getNodeName() cmp $nodeName) == 0) {
                return $node->getChildNodes();
            }
        }
        die java::lang::Throwable::jnew('java::lang::Exception', ($nodeName // 'null') . " Node Not Found");
}


# throws Exception
sub getChildrenWithoutTextNodes {
    my ($self, $nodeName, $nodeList) = @_;
        my $list = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        my $childNodeList = $self->getChildNodeList($nodeName, $nodeList);
        my $numberOfChildren = $childNodeList->getLength();
        for (my $index = 0; $index < $numberOfChildren; $index++) {
            my $node = $childNodeList->item($index);
            if ($node->getNodeType() != ($org::w3c::dom::Node::TEXT_NODE // java::lang::Object::jstatic('org::w3c::dom::Node', 'TEXT_NODE'))) {
                $list->add($node);
            }
        }
        return $list;
}


# throws Exception
sub getWithoutTextNodes {
    my ($self, $nodeList) = @_;
        my $list = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        my $numberOfChildren = $nodeList->getLength();
        for (my $index = 0; $index < $numberOfChildren; $index++) {
            my $node = $nodeList->item($index);
            if ($node->getNodeType() != ($org::w3c::dom::Node::TEXT_NODE // java::lang::Object::jstatic('org::w3c::dom::Node', 'TEXT_NODE'))) {
                $list->add($node);
            }
        }
        return $list;
}


# throws Exception
sub searchNodeList_j2_1 {
    my ($self, $nodeName, $nodeList) = @_;
        my $numberOfNodes = $nodeList->getLength();
        for (my $index = 0; $index < $numberOfNodes; $index++) {
            my $node = $nodeList->item($index);
            $self->{logUtil}->putF("NodeName: " . ($node->getNodeName() // 'null'), $self, "searchNodeList");
            if (($node->getNodeName() cmp $nodeName) == 0) {
                return $node;
            }
        }
        die java::lang::Throwable::jnew('java::lang::Exception', ($nodeName // 'null') . " Node Not Found in search");
}
BEGIN { *searchNodeList_jsig_String_NodeList = \&searchNodeList_j2_1; }


# throws Exception
sub searchNodeList_j2_2 {
    my ($self, $nodeName, $nodeList) = @_;
        my $numberOfNodes = $nodeList->size();
        for (my $index = 0; $index < $numberOfNodes; $index++) {
            my $node = $nodeList->get($index);
            $self->{logUtil}->putF("NodeName: " . ($node->getNodeName() // 'null'), $self, "searchNodeList");
            if (($node->getNodeName() cmp $nodeName) == 0) {
                return $node;
            }
        }
        die java::lang::Throwable::jnew('java::lang::Exception', ($nodeName // 'null') . " Node Not Found in search");
}
BEGIN { *searchNodeList_jsig_String_BasicArrayList = \&searchNodeList_j2_2; }

sub searchNodeList {
    my ($invocant, @arguments) = @_;
    return searchNodeList_j2($invocant, @arguments) if scalar(@arguments) == 2;
    die "No method searchNodeList takes " . scalar(@arguments) . " arguments";
}

sub searchNodeList_j2 {
    my ($invocant, @arguments) = @_;
    return searchNodeList_j2_1($invocant, @arguments) if 1 && !ref($arguments[0]) && (!defined($arguments[1]) || UNIVERSAL::isa($arguments[1], 'org::w3c::dom::NodeList'));
    return searchNodeList_j2_2($invocant, @arguments);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use java::io::ByteArrayOutputStream ();
use java::io::File ();
# use javax::xml::parsers::DocumentBuilder ();
# use javax::xml::parsers::DocumentBuilderFactory ();
# use javax::xml::transform::Transformer ();
# use javax::xml::transform::TransformerFactory ();
# use javax::xml::transform::dom::DOMSource ();
# use javax::xml::transform::stream::StreamResult ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::w3c::dom::Document ();
use org::w3c::dom::Node ();
# lazy: use org::w3c::dom::NodeList ();

1;

