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

package org::allbinary::business::user::commerce::shipping::ShippingMethodData;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

our $DESCRIPTION = "SHIPPINGMETHOD_DESCRIPTION";
our $DEFAULT = "SHIPPINGMETHOD_DEFAULT";
our $NAME = "SHIPPINGMETHOD_NAME";
our $GROUP = "SHIPPINGMETHOD_GROUP";
our $COST = "SHIPPINGMETHOD_COST";


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}

use java::lang::Object ();

1;

