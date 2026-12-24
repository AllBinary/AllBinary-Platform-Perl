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

package org::allbinary::business::context::modules::storefront::statistics::users::StoreFrontUsersStatistics;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::business::context::modules::storefront::statistics::users::StoreFrontUsersStatisticsInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{totalNumberOfUsers} = undef unless exists $self->{totalNumberOfUsers};
    $self->{totalUsersByRoleHashMap} = undef unless exists $self->{totalUsersByRoleHashMap};
}


sub new {
    my ($class, $storeFrontInterface) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{totalUsersByRoleHashMap} = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
        my $userEntityInterface = ($java::lang::Object::jloaded{'org::allbinary::data::tables::user::UserEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::user::UserEntityFactory'))->getInstance();
        my $userVector = $userEntityInterface->getCustomers();
        $self->{totalNumberOfUsers} = $userVector->size();
        my $size = $userVector->size();
        for (my $index = 0; $index < $size; $index++) {
            my $userInterface = $userVector->get($index);
            my $nextUserRole = $userInterface->getRole();
            my $currentNumberOfUsersForRole = $self->getNewTotal($nextUserRole);
            $self->{totalUsersByRoleHashMap}->put($nextUserRole, $currentNumberOfUsersForRole);
        }
    return $self;
}


sub getNewTotal {
    my ($self, $userRole) = @_;
        my $numberOfUsersForRoleLong = $self->{totalUsersByRoleHashMap}->get($userRole);
        if (!defined($numberOfUsersForRoleLong)) {
            $numberOfUsersForRoleLong = 0;
        }
        return do { use integer; int($numberOfUsersForRoleLong // java::lang::Object::jnpe()) + 1 };
}


sub getNumberOfUsers {
    my ($self) = @_;
        return $self->{totalNumberOfUsers};
}


sub getNumberOfUsersByRole {
    my ($self, $role) = @_;
        my $totalForRole = $self->{totalUsersByRoleHashMap}->get($role);
        return $totalForRole;
}


sub toHashMap {
    my ($self) = @_;
        my $hashMap = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
        $hashMap->put(($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::statistics::users::StoreFrontUsersStatisticsData'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::statistics::users::StoreFrontUsersStatisticsData'))->getInstance()->{NUMBEROFUSERS}, ("" . ($self->getNumberOfUsers())));
        my $setOfUserRoles = $self->{totalUsersByRoleHashMap}->keySet();
        my $nextUserRole = undef;
        my $userRoleArray = $setOfUserRoles->toArray();
        my $size = scalar(@{$userRoleArray});
        for (my $index = 0; $index < $size; $index++) {
            $nextUserRole = $userRoleArray->[$index];
            my $totalForRole = $self->{totalUsersByRoleHashMap}->get($nextUserRole);
            $hashMap->put(java::lang::Object::jstring($nextUserRole), ("" . ($totalForRole)));
        }
        return $hashMap;
}


sub toVector {
    my ($self) = @_;
        return undef;
}


sub getKey {
    my ($self) = @_;
        return undef;
}

use java::lang::Object ();
use java::util::HashMap ();
use java::util::Set ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontInterface ();
# lazy: use org::allbinary::business::user::UserInterface ();
# lazy: use org::allbinary::business::user::role::UserRole ();
# lazy: use org::allbinary::data::tables::user::UserEntityFactory ();
# lazy: use org::allbinary::data::tables::user::UserEntityInterface ();
# lazy: use org::allbinary::logic::StdUtil ();
use org::allbinary::business::context::modules::storefront::statistics::users::StoreFrontUsersStatisticsInterface ();
# lazy: use org::allbinary::business::context::modules::storefront::statistics::users::StoreFrontUsersStatisticsData ();

1;

