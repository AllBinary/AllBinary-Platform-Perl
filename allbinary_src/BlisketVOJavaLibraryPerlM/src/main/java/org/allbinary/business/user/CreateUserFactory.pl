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

package org::allbinary::business::user::CreateUserFactory;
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
    my ($class, $hashMap) = @_;
        if (defined($hashMap)) {
            my $roleString = $hashMap->get(($org::allbinary::business::user::role::UserRoleData::NAME // java::lang::Object::jstatic('org::allbinary::business::user::role::UserRoleData', 'NAME')));
            if (!(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance()->isEmpty($roleString))) {
                my $role = ($java::lang::Object::jloaded{'org::allbinary::business::user::role::UserRoleB'} // java::lang::Object::jload('org::allbinary::business::user::role::UserRoleB'))->getRole($roleString);
                return $role->getUserFactory()->getInstance($hashMap);
            } else {
                die java::lang::Throwable::jnew('java::lang::Exception', "No Role Specified");
            }
        } else {
            die java::lang::Throwable::jnew('java::lang::Exception', "Null HashMap");
        }
}

use java::lang::Object ();
use java::util::HashMap ();
# lazy: use org::allbinary::business::user::role::UserRole ();
# lazy: use org::allbinary::business::user::role::UserRoleB ();
use org::allbinary::business::user::role::UserRoleData ();
# lazy: use org::allbinary::logic::string::StringValidationUtil ();

1;

