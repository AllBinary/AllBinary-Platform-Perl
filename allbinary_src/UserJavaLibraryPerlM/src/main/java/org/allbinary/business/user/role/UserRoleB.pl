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

package org::allbinary::business::user::role::UserRoleB;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::business::user::role::UserRole';

tie our $roleVector, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new() };


sub new {
    my ($class, $aBasicUserRole, $aUserFactoryInterface) = @_;
    my $self = $class->SUPER::new($aBasicUserRole, $aUserFactoryInterface);
        # super(...) made $self above
        $org::allbinary::business::user::role::UserRoleB::roleVector->add($self);
    return $self;
}


# throws Exception
sub getRole {
    my ($class, $role) = @_;
        ($java::lang::Object::jloaded{'org::allbinary::business::user::role::UserRoleFactory'} // java::lang::Object::jload('org::allbinary::business::user::role::UserRoleFactory'))->getInstance();
        if (!(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance()->isEmpty($role))) {
            my $roleVector = 'org::allbinary::business::user::role::UserRoleB'->getAll();
            my $size = $roleVector->size();
            for (my $index = 0; $index < $size; $index++) {
                my $userRole = $roleVector->get($index);
                if (($role cmp java::lang::Object::jstring($userRole)) == 0) {
                    return $userRole;
                }
            }
        }
        die java::lang::Throwable::jnew('java::lang::Exception', "Unable to get role - Unknown Role = " . ($role // 'null'));
}


sub getAll {
    my ($class) = @_;
        ($java::lang::Object::jloaded{'org::allbinary::business::user::role::UserRoleFactory'} // java::lang::Object::jload('org::allbinary::business::user::role::UserRoleFactory'))->getInstance();
        return $org::allbinary::business::user::role::UserRoleB::roleVector;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::business::user::UserFactoryInterface ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::string::StringValidationUtil ();
use org::allbinary::business::user::role::UserRole ();
# lazy: use org::allbinary::business::user::role::UserRoleFactory ();

1;

