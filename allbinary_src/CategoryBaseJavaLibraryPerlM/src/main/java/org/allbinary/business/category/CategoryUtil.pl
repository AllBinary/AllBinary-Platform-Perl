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

package org::allbinary::business::category::CategoryUtil;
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


sub getPathLevel {
    my ($class, $categoryPath) = @_;
        my $count = ($java::lang::Object::jloaded{'org::apache::commons::lang3::StringUtils'} // java::lang::Object::jload('org::apache::commons::lang3::StringUtils'))->countMatches(java::lang::Object::jstring($categoryPath), ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPathData'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPathData'))->getInstance()->{SEPARATOR});
        return $count;
}


sub getNameFromNode {
    my ($class, $node) = @_;
        my $attributes = $node->getAttributes();
        my $attrNode = $attributes->getNamedItem(($java::lang::Object::jloaded{'org::allbinary::business::category::CategoryData'} // java::lang::Object::jload('org::allbinary::business::category::CategoryData'))->getInstance()->{LABEL});
        if (defined($attrNode)) {
            return $attrNode->getValue();
        } else {
            my $labelNode = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomSearchHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomSearchHelper'))->getNodeNoThrow(($java::lang::Object::jloaded{'org::allbinary::business::category::CategoryData'} // java::lang::Object::jload('org::allbinary::business::category::CategoryData'))->getInstance()->{LABEL}, $node->getChildNodes());
            if (defined($labelNode)) {
                return ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomNodeHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomNodeHelper'))->getTextNodeValue($labelNode);
            }
        }
        return ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
}

use java::lang::Object ();
# lazy: use org::allbinary::data::tree::dom::DomNodeHelper ();
# lazy: use org::allbinary::data::tree::dom::DomSearchHelper ();
# lazy: use org::allbinary::logic::io::path::AbPath ();
# lazy: use org::allbinary::logic::io::path::AbPathData ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::apache::commons::lang3::StringUtils ();
# lazy: use org::w3c::dom::Attr ();
# lazy: use org::w3c::dom::NamedNodeMap ();
# lazy: use org::w3c::dom::Node ();
# lazy: use org::allbinary::business::category::CategoryData ();

1;

