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

package org::allbinary::business::user::modules::UserFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::business::user::UserFactoryInterface';



sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


# throws Exception
sub getInstance {
    my ($self, $hashMap) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::business::user::modules::User'} // java::lang::Object::jload('org::allbinary::business::user::modules::User'))->_new1_2($hashMap);
}

use java::lang::Object ();
use java::util::HashMap ();
use org::allbinary::business::user::UserFactoryInterface ();
# lazy: use org::allbinary::business::user::UserInterface ();
# lazy: use org::allbinary::business::user::modules::User ();

1;

