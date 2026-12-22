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

# Java interface
package org::allbinary::data::tables::user::UserEntityInterface;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::data::tables::BasicDataTableInterface';



# throws Exception
sub getAdministrators {
    my ($self) = @_;
    return $self->SUPER::getAdministrators(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getAdministrators');
    die "abstract method getAdministrators";
}


# throws Exception
sub getStoreManagers {
    my ($self, $storeFrontInterface) = @_;
    return $self->SUPER::getStoreManagers(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::business::context::modules::storefront::StoreFrontInterface'))) && __PACKAGE__->can('SUPER::getStoreManagers');
    die "abstract method getStoreManagers";
}


# throws Exception
sub getCustomers {
    my ($self) = @_;
    return $self->SUPER::getCustomers(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getCustomers');
    die "abstract method getCustomers";
}


# throws Exception
sub getUsersWithRole {
    my ($self, $userRole) = @_;
    return $self->SUPER::getUsersWithRole(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::business::user::role::UserRole'))) && __PACKAGE__->can('SUPER::getUsersWithRole');
    die "abstract method getUsersWithRole";
}


# throws Exception
sub getUsers {
    my ($self, $storeFrontInterface) = @_;
    return $self->SUPER::getUsers(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::business::context::modules::storefront::StoreFrontInterface'))) && __PACKAGE__->can('SUPER::getUsers');
    die "abstract method getUsers";
}


# throws Exception
sub getUser {
    my ($self, $userName) = @_;
    return $self->SUPER::getUser(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getUser');
    die "abstract method getUser";
}


sub login {
    my ($self, $userName, $password) = @_;
    return $self->SUPER::login(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::login');
    die "abstract method login";
}


sub deleteWhere {
    my ($self, $key, $value) = @_;
    return $self->SUPER::deleteWhere(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::deleteWhere');
    die "abstract method deleteWhere";
}


sub insert {
    my ($self, $values) = @_;
    return $self->SUPER::insert(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::util::BasicArrayList'))) && __PACKAGE__->can('SUPER::insert');
    die "abstract method insert";
}


sub update {
    my ($self, $userName, $updatedValues) = @_;
    return $self->SUPER::update(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::update');
    die "abstract method update";
}

use java::util::HashMap ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontInterface ();
# lazy: use org::allbinary::business::user::UserInterface ();
# lazy: use org::allbinary::business::user::role::UserRole ();
use org::allbinary::data::tables::BasicDataTableInterface ();

1;

