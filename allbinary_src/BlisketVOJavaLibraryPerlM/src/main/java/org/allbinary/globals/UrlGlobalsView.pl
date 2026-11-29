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

package org::allbinary::globals::UrlGlobalsView;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::data::tree::dom::DomNodeInterface';



sub new {
    my ($class) = @_;
    my $self = bless({}, $class);
    return $self;
}


# throws Exception
sub toXmlNode {
    my ($self, $document) = @_;
        my $hashMap = 'org::allbinary::logic::StdUtil'->getInstance()->createHashMap();
        $hashMap->put(($org::allbinary::globals::UrlGlobalsData::WEBAPPPATH // java::lang::Object::jstatic('org::allbinary::globals::UrlGlobalsData', 'WEBAPPPATH')), 'org::allbinary::globals::URLGLOBALS'->getWebappPath());
        my $node = 'org::allbinary::data::tree::dom::ModDomHelper'->createNameValueNodes($document, ($org::allbinary::globals::UrlGlobalsData::NAME // java::lang::Object::jstatic('org::allbinary::globals::UrlGlobalsData', 'NAME')), $hashMap);
        return $node;
}

use java::lang::Object ();
use java::util::HashMap ();
use org::allbinary::data::tree::dom::DomNodeInterface ();
use org::allbinary::data::tree::dom::ModDomHelper ();
use org::allbinary::logic::StdUtil ();
use org::w3c::dom::Document ();
use org::w3c::dom::Node ();
use org::allbinary::globals::UrlGlobalsData ();
use org::allbinary::globals::URLGLOBALS ();

1;

