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

package org::allbinary::data::tree::dom::DomNodeHelper;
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


sub getFirstChildElement {
    my ($class, $parentNode) = @_;
        my $node = $parentNode->getFirstChild();
        if (defined($node) && $node->getNodeType() != ($org::w3c::dom::Node::ELEMENT_NODE // java::lang::Object::jstatic('org::w3c::dom::Node', 'ELEMENT_NODE'))) {
            my $nodeList = $parentNode->getChildNodes();
            for (my $index = 0; $index < $nodeList->getLength(); $index++) {
                $node = $nodeList->item($index);
                if ($node->getNodeType() == 1) {
                    last;
                }
            }
        }
        return $node;
}


sub getTextNodeValue_j1 {
    my ($class, $node) = @_;
        my $nodeTextNode = $node->getFirstChild();
        if (defined($nodeTextNode)) {
            return $nodeTextNode->getNodeValue();
        } else {
            return ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
        }
}


# throws Exception
sub getTextNodeValue_j2 {
    my ($class, $nodeName, $nodeList) = @_;
        my $node = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomSearchHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomSearchHelper'))->getNode($nodeName, $nodeList);
        return 'org::allbinary::data::tree::dom::DomNodeHelper'->getTextNodeValue($node);
}

sub getTextNodeValue {
    my ($invocant, @arguments) = @_;
    return getTextNodeValue_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return getTextNodeValue_j2($invocant, @arguments) if scalar(@arguments) == 2;
    die "No method getTextNodeValue takes " . scalar(@arguments) . " arguments";
}


sub getTextNodesValue {
    my ($class, $node) = @_;
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        my $nodeList = $node->getChildNodes();
        for (my $index = 0; $index < $nodeList->getLength(); $index++) {
            my $nodeTextNode = $nodeList->item($index);
            if ($nodeTextNode->getNodeType() == ($org::w3c::dom::Node::TEXT_NODE // java::lang::Object::jstatic('org::w3c::dom::Node', 'TEXT_NODE'))) {
                if (defined($nodeTextNode)) {
                    $stringBuffer->append($nodeTextNode->getNodeValue());
                }
            }
        }
        return java::lang::Object::jstring($stringBuffer);
}

use java::lang::Object ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
use org::w3c::dom::Node ();
# lazy: use org::w3c::dom::NodeList ();
# lazy: use org::allbinary::data::tree::dom::DomSearchHelper ();

1;

