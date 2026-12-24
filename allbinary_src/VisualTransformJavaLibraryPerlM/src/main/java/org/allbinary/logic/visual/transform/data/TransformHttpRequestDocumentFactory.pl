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

package org::allbinary::logic::visual::transform::data::TransformHttpRequestDocumentFactory;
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
sub getInstance {
    my ($class, $pageContext, $weblisketSession) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::data::TransformHttpRequestDocument'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::data::TransformHttpRequestDocument'))->new($pageContext, $weblisketSession);
}

use java::lang::Object ();
# use javax::servlet::jsp::PageContext ();
# lazy: use org::allbinary::logic::communication::http::request::session::WeblisketSession ();
# lazy: use org::allbinary::logic::visual::transform::data::TransformHttpRequestDocument ();

1;

