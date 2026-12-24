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

package org::allbinary::data::tree::dom::ModDomHelper;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use Scalar::Util ();
use parent -norequire,'java::lang::Object';



sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


# throws Exception
sub createTextNode {
    my ($class, $document, $name, $text) = @_;
        my $newValueNode = $document->createElement($name);
        my $newValueTextNode = $document->createTextNode($text);
        $newValueNode->appendChild($newValueTextNode);
        return $newValueNode;
}


# throws Exception
sub createValueNode {
    my ($class, $document, $text) = @_;
        return 'org::allbinary::data::tree::dom::ModDomHelper'->createTextNode($document, ($org::allbinary::data::tree::dom::DomData::VALUE // java::lang::Object::jstatic('org::allbinary::data::tree::dom::DomData', 'VALUE')), $text);
}


# throws Exception
sub createNameNode {
    my ($class, $document, $text) = @_;
        return 'org::allbinary::data::tree::dom::ModDomHelper'->createTextNode($document, ($org::allbinary::data::tree::dom::DomData::NAME // java::lang::Object::jstatic('org::allbinary::data::tree::dom::DomData', 'NAME')), $text);
}


# throws Exception
sub createIndexNode {
    my ($class, $document, $index) = @_;
        return 'org::allbinary::data::tree::dom::ModDomHelper'->createTextNode($document, ($org::allbinary::data::tree::dom::DomData::INDEX // java::lang::Object::jstatic('org::allbinary::data::tree::dom::DomData', 'INDEX')), ("" . ($index)));
}


# throws Exception
sub createNameValueNodes_j4_1 {
    my ($class, $document, $elementName, $nameText, $valueText) = @_;
        my $newNode = $document->createElement($elementName);
        $newNode->appendChild('org::allbinary::data::tree::dom::ModDomHelper'->createNameNode($document, $nameText));
        $newNode->appendChild('org::allbinary::data::tree::dom::ModDomHelper'->createValueNode($document, $valueText));
        return $newNode;
}
BEGIN { *createNameValueNodes_jsig_Document_String_String_String = \&createNameValueNodes_j4_1; }


# throws Exception
sub createNameValueNodes_j3_1 {
    my ($class, $document, $elementNameAndNameText, $valueText) = @_;
        my $newNode = 'org::allbinary::data::tree::dom::ModDomHelper'->createNameValueNodes_jsig_Document_String_String_String($document, $elementNameAndNameText, $elementNameAndNameText, $valueText);
        return $newNode;
}
BEGIN { *createNameValueNodes_jsig_Document_String_String = \&createNameValueNodes_j3_1; }


# throws Exception
sub createNameValueIndexNodes_j4_1 {
    my ($class, $document, $elementNameAndNameText, $index, $valueText) = @_;
        my $newNode = 'org::allbinary::data::tree::dom::ModDomHelper'->createNameValueNodes_jsig_Document_String_String($document, $elementNameAndNameText, $valueText);
        $newNode->appendChild('org::allbinary::data::tree::dom::ModDomHelper'->createIndexNode($document, $index));
        return $newNode;
}
BEGIN { *createNameValueIndexNodes_jsig_Document_String_INT_String = \&createNameValueIndexNodes_j4_1; }


# throws Exception
sub createNameValueNodes_j3_2 {
    my ($class, $document, $rootNode, $hashMap) = @_;
        my $node = $document->createElement($rootNode);
        return 'org::allbinary::data::tree::dom::ModDomHelper'->createNameValueNodes_jsig_Document_Node_HashMap($document, $node, $hashMap);
}
BEGIN { *createNameValueNodes_jsig_Document_String_HashMap = \&createNameValueNodes_j3_2; }


# throws Exception
sub createNameValueNodes_j3_3 {
    my ($class, $document, $node, $hashMap) = @_;
        my $stringUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance();
        my $keySet = $hashMap->keySet();
        my $keyArray = $keySet->toArray();
        my $size = scalar(@{$keyArray});
        for (my $i = 0; $i < $size; $i++) {
            my $objectKey = $keyArray->[$i];
            my $name = $objectKey;
            my $anyType = $hashMap->get($objectKey);
            if (!defined($anyType)) {
                my $value = $stringUtil->{EMPTY_STRING};
                $node->appendChild('org::allbinary::data::tree::dom::ModDomHelper'->createNameValueNodes_jsig_Document_String_String($document, $name, $value));
            } elsif ((defined($anyType) && !ref($anyType))) {
                my $value = $stringUtil->getNonNull($anyType);
                $node->appendChild('org::allbinary::data::tree::dom::ModDomHelper'->createNameValueNodes_jsig_Document_String_String($document, $name, $value));
            } elsif ((Scalar::Util::blessed($anyType) && $anyType->isa('java::util::HashMap'))) {
                $node->appendChild('org::allbinary::data::tree::dom::ModDomHelper'->createNameValueNodes_jsig_Document_String_HashMap($document, $name, $hashMap));
            } else {
                die java::lang::Throwable::jnew('java::lang::Exception', "HashMap value is the wrong instance and is: " . (($java::lang::Object::jloaded{'org::allbinary::logic::java::anyType::clazz::ClassUtil'} // java::lang::Object::jload('org::allbinary::logic::java::anyType::clazz::ClassUtil'))->viewAll($anyType, ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{NEW_LINE}) // 'null'));
            }
        }
        return $node;
}
BEGIN { *createNameValueNodes_jsig_Document_Node_HashMap = \&createNameValueNodes_j3_3; }


# throws Exception
sub createNameValueNodes_j4_2 {
    my ($class, $document, $rootNodeName, $duplicateNodeName, $valueVector) = @_;
        my $stringUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance();
        my $node = $document->createElement($rootNodeName);
        my $size = $valueVector->size();
        for (my $i = 0; $i < $size; $i++) {
            my $value = $stringUtil->getNonNull($valueVector->get($i));
            $node->appendChild('org::allbinary::data::tree::dom::ModDomHelper'->createNameValueNodes_jsig_Document_String_String($document, $duplicateNodeName, $value));
        }
        return $node;
}
BEGIN { *createNameValueNodes_jsig_Document_String_String_BasicArrayList = \&createNameValueNodes_j4_2; }

sub createNameValueNodes {
    my ($invocant, @arguments) = @_;
    return createNameValueNodes_j4($invocant, @arguments) if scalar(@arguments) == 4;
    return createNameValueNodes_j3($invocant, @arguments) if scalar(@arguments) == 3;
    die "No method createNameValueNodes takes " . scalar(@arguments) . " arguments";
}

sub createNameValueNodes_j4 {
    my ($invocant, @arguments) = @_;
    return createNameValueNodes_j4_1($invocant, @arguments) if 1 && (!defined($arguments[0]) || UNIVERSAL::isa($arguments[0], 'org::w3c::dom::Document')) && !ref($arguments[1]) && !ref($arguments[2]) && !ref($arguments[3]);
    return createNameValueNodes_j4_2($invocant, @arguments);
}

sub createNameValueNodes_j3 {
    my ($invocant, @arguments) = @_;
    return createNameValueNodes_j3_1($invocant, @arguments) if 1 && (!defined($arguments[0]) || UNIVERSAL::isa($arguments[0], 'org::w3c::dom::Document')) && !ref($arguments[1]) && !ref($arguments[2]);
    return createNameValueNodes_j3_2($invocant, @arguments) if 1 && (!defined($arguments[0]) || UNIVERSAL::isa($arguments[0], 'org::w3c::dom::Document')) && !ref($arguments[1]) && (!defined($arguments[2]) || (ref($arguments[2]) && ref($arguments[2]) ne 'ARRAY'));
    return createNameValueNodes_j3_3($invocant, @arguments);
}


# throws Exception
sub createNameValueIndexNodes_j4_2 {
    my ($class, $document, $rootNodeName, $duplicateNodeName, $valueVector) = @_;
        my $stringUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance();
        my $node = $document->createElement($rootNodeName);
        my $size = $valueVector->size();
        for (my $index = 0; $index < $size; $index++) {
            my $value = $stringUtil->getNonNull($valueVector->get($index));
            $node->appendChild('org::allbinary::data::tree::dom::ModDomHelper'->createNameValueIndexNodes_jsig_Document_String_INT_String($document, $duplicateNodeName, $index, $value));
        }
        return $node;
}
BEGIN { *createNameValueIndexNodes_jsig_Document_String_String_BasicArrayList = \&createNameValueIndexNodes_j4_2; }

sub createNameValueIndexNodes {
    my ($invocant, @arguments) = @_;
    return createNameValueIndexNodes_j4($invocant, @arguments) if scalar(@arguments) == 4;
    die "No method createNameValueIndexNodes takes " . scalar(@arguments) . " arguments";
}

sub createNameValueIndexNodes_j4 {
    my ($invocant, @arguments) = @_;
    return createNameValueIndexNodes_j4_1($invocant, @arguments) if 1 && (!defined($arguments[0]) || UNIVERSAL::isa($arguments[0], 'org::w3c::dom::Document')) && !ref($arguments[1]) && !ref($arguments[2]) && !ref($arguments[3]);
    return createNameValueIndexNodes_j4_2($invocant, @arguments);
}


# throws Exception
sub createNodeWithValueNodes_j3_1 {
    my ($class, $document, $rootNode, $hashMap) = @_;
        my $node = $document->createElement($rootNode);
        return 'org::allbinary::data::tree::dom::ModDomHelper'->createNodeWithValueNodes_jsig_Document_Node_HashMap($document, $node, $hashMap);
}
BEGIN { *createNodeWithValueNodes_jsig_Document_String_HashMap = \&createNodeWithValueNodes_j3_1; }


# throws Exception
sub createNodeWithValueNodes_j3_2 {
    my ($class, $document, $node, $hashMap) = @_;
        my $stringUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance();
        my $keySet = $hashMap->keySet();
        my $keyArray = $keySet->toArray();
        my $size = scalar(@{$keyArray});
        for (my $i = 0; $i < $size; $i++) {
            my $name = $keyArray->[$i];
            my $anyType = $hashMap->get($name);
            my $value = $stringUtil->getNonNull($anyType);
            $node->appendChild('org::allbinary::data::tree::dom::ModDomHelper'->createTextNode($document, $name, $value));
        }
        return $node;
}
BEGIN { *createNodeWithValueNodes_jsig_Document_Node_HashMap = \&createNodeWithValueNodes_j3_2; }

sub createNodeWithValueNodes {
    my ($invocant, @arguments) = @_;
    return createNodeWithValueNodes_j3($invocant, @arguments) if scalar(@arguments) == 3;
    die "No method createNodeWithValueNodes takes " . scalar(@arguments) . " arguments";
}

sub createNodeWithValueNodes_j3 {
    my ($invocant, @arguments) = @_;
    return createNodeWithValueNodes_j3_1($invocant, @arguments) if 1 && (!defined($arguments[0]) || UNIVERSAL::isa($arguments[0], 'org::w3c::dom::Document')) && !ref($arguments[1]) && (!defined($arguments[2]) || (ref($arguments[2]) && ref($arguments[2]) ne 'ARRAY'));
    return createNodeWithValueNodes_j3_2($invocant, @arguments);
}

use java::lang::Object ();
use java::util::HashMap ();
use java::util::Set ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::logic::java::anyType::clazz::ClassUtil ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
use org::allbinary::data::tree::dom::DomData ();

1;

