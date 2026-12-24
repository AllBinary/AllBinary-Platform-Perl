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

package org::allbinary::logic::communication::http::request::NameSpaceRequestParamData;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

our $NAME = "NAMESPACE_REQUESTDATA_NAME";
our $VALUE = "INPUT_VALUE";
our $PROPERTIES = "_PROPERTIES_";
our $SEP = "_DOT_";
our $PROPERTIESSEPARATOR = "_PROPDOT_";
our $DOCUMENT = "NAMESPACE_REQUESTDATA_DOCUMENT";


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}

use java::lang::Object ();

1;

