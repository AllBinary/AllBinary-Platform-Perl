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

package org::allbinary::data::tree::dom::BasicErrorNodeUtil;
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


# throws Exception
sub get {
    my ($class, $document, $errorText) = @_;
        try {
            my $node = $document->createElement(($java::lang::Object::jloaded{'org::allbinary::business::error::ErrorData'} // java::lang::Object::jload('org::allbinary::business::error::ErrorData'))->getInstance()->{NAME});
            $node->appendChild(($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::ModDomHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::ModDomHelper'))->createNameValueNodes_jsig_Document_String_String($document, ($java::lang::Object::jloaded{'org::allbinary::business::error::ErrorData'} // java::lang::Object::jload('org::allbinary::business::error::ErrorData'))->getInstance()->{TEXT}, $errorText));
            return $node;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            die java::lang::Throwable::jnew('java::lang::Exception', "Error Node Creation Failure");
            } else { die $jexception; }}
}

use java::lang::Object ();
# lazy: use org::allbinary::business::error::ErrorData ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
# lazy: use org::allbinary::data::tree::dom::ModDomHelper ();

1;

