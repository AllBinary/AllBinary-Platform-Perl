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

package org::allbinary::business::user::role::StoreRoleFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::business::user::role::StoreRoleFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{roles} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    $self->{subscriberRoles} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    $self->{wholesaleRoles} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::business::user::role::StoreRoleFactory::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        my $basicUserRoleFactory = ($java::lang::Object::jloaded{'org::allbinary::business::user::role::BasicUserRoleFactory'} // java::lang::Object::jload('org::allbinary::business::user::role::BasicUserRoleFactory'))->getInstance();
        $self->{roles}->add($basicUserRoleFactory->{CUSTOMER});
        $self->{roles}->add($basicUserRoleFactory->{SUBSCRIBERCUSTOMER});
        $self->{roles}->add($basicUserRoleFactory->{WHOLESALECUSTOMER});
        $self->{subscriberRoles}->add($basicUserRoleFactory->{SUBSCRIBERCUSTOMER});
        $self->{wholesaleRoles}->add($basicUserRoleFactory->{WHOLESALECUSTOMER});
    return $self;
}


sub getRoles {
    my ($self) = @_;
        return $self->{roles};
}


sub getSubscriberRoles {
    my ($self) = @_;
        return $self->{subscriberRoles};
}


sub getWholesaleRoles {
    my ($self) = @_;
        return $self->{wholesaleRoles};
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::business::user::role::BasicUserRoleFactory ();

1;

