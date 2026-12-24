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

package org::allbinary::business::user::role::BasicUserRole;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{m_int_RoleId} = 0 unless exists $self->{m_int_RoleId};
    $self->{role} = undef unless exists $self->{role};
    $self->{displayValue} = undef unless exists $self->{displayValue};
    $self->{sessionTimeout} = 0 unless exists $self->{sessionTimeout};
    $self->{sessionInactivityTimeout} = 0 unless exists $self->{sessionInactivityTimeout};
}

sub new {
    my ($class, @arguments) = @_;
    return _new4($class, @arguments) if scalar(@arguments) == 4;
    return _new5($class, @arguments) if scalar(@arguments) == 5;
    die "No constructor of BasicUserRole takes " . scalar(@arguments) . " arguments";
}


sub _new4 {
    my ($class, $aRole, $a_int_RoleId, $aSessionTimeout, $aSessionInactivityTimeout) = @_;
    my $self = _new5($class, $aRole, $aRole, $a_int_RoleId, $aSessionTimeout, $aSessionInactivityTimeout);
        # this(...) made $self above
    return $self;
}


sub _new5 {
    my ($class, $aRole, $aDisplayValue, $a_int_RoleId, $aSessionTimeout, $aSessionInactivityTimeout) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{m_int_RoleId} = $a_int_RoleId;
        $self->{role} = $aRole;
        $self->{displayValue} = $aDisplayValue;
        $self->{sessionTimeout} = $aSessionTimeout;
        $self->{sessionInactivityTimeout} = $aSessionInactivityTimeout;
        ($java::lang::Object::jloaded{'org::allbinary::business::user::role::BasicUserRoles'} // java::lang::Object::jload('org::allbinary::business::user::role::BasicUserRoles'))->getInstance()->{roleVector}->add($self);
    return $self;
}


sub getRoleId {
    my ($self) = @_;
        return $self->{m_int_RoleId};
}


sub getRole {
    my ($self) = @_;
        return $self->{role};
}


sub getSessionTimeout {
    my ($self) = @_;
        return $self->{sessionTimeout};
}


sub getSessionInactivityTimeout {
    my ($self) = @_;
        return $self->{sessionInactivityTimeout};
}


sub equals {
    my ($self, $basicUserRole) = @_;
        if ($self->getRoleId() == $basicUserRole->getRoleId()) {
            return 1;
        }
        return 0;
}


sub toString {
    my ($self) = @_;
        return $self->getRole();
}

use java::lang::Object ();
# use java::io::Serializable ();
# lazy: use org::allbinary::business::user::role::BasicUserRoles ();

1;

