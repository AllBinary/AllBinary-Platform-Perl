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

package org::allbinary::data::tree::dom::document::DocumentToNode;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

our $XMLROOT = "<?xml version=\"1.0\" encoding=\"UTF-8\"?>";
our $XMLROOTSTART = "<?xml";
our $XMLROOTEND = "?>";
our $XMLJSPROOTSTART = "<jsp:root";
our $XMLEND = ">";
our $XMLJSPROOTENDSTART = "</jsp:root";


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


# throws Exception
sub convertDocumentToNodeString {
    my ($class, $documentString) = @_;
        $documentString = 'org::allbinary::data::tree::dom::document::DocumentToNode'->remove($documentString, $org::allbinary::data::tree::dom::document::DocumentToNode::XMLJSPROOTSTART, $org::allbinary::data::tree::dom::document::DocumentToNode::XMLEND);
        $documentString = 'org::allbinary::data::tree::dom::document::DocumentToNode'->remove($documentString, $org::allbinary::data::tree::dom::document::DocumentToNode::XMLJSPROOTENDSTART, $org::allbinary::data::tree::dom::document::DocumentToNode::XMLEND);
        my $replaceXmlRoot = ($java::lang::Object::jloaded{'org::allbinary::logic::string::regex::replace::Replace'} // java::lang::Object::jload('org::allbinary::logic::string::regex::replace::Replace'))->new($XMLROOT, ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING});
        return $replaceXmlRoot->all($documentString);
}


sub removeXmlDefinitionFromDocumentString {
    my ($class, $documentString) = @_;
        return 'org::allbinary::data::tree::dom::document::DocumentToNode'->remove($documentString, $XMLROOTSTART, $XMLROOTEND);
}


sub remove {
    my ($class, $documentString, $start, $end) = @_;
        my $startIndex = 0;
        while ((($startIndex = index($documentString, $start))) != -1) {
            if ($startIndex >= 0) {
                my $endIndex = index($documentString, $end, $startIndex);
                if ($endIndex >= 0) {
                    my $startString = (($startIndex) <= length($documentString) && ($startIndex) >= 0 ? substr($documentString, 0, ($startIndex)) : java::lang::Object::jsubstring($documentString, 0, ($startIndex)));
                    my $resultString = (($endIndex + 1) >= 0 && ($endIndex + 1) <= length($documentString) ? substr($documentString, ($endIndex + 1)) : java::lang::Object::jsubstring($documentString, ($endIndex + 1)));
                    return ($startString // 'null') . ($resultString // 'null');
                }
            }
        }
        return $documentString;
}

use java::lang::Object ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::string::regex::replace::Replace ();

1;

