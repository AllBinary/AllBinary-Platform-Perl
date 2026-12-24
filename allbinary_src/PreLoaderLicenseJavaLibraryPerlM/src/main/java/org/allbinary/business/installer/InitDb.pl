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

#Warning you must have sql root access
package org::allbinary::business::installer::InitDb;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{anyType} = undef unless exists $self->{anyType};
    $self->{METHOD_CALL_GET_HOST_NAME} = "getHostName";
    $self->{METHOD_CALL_ADD_USERS} = "addUsers";
    $self->{METHOD_CALL_ADD_DATABASES} = "addDatabases";
    $self->{METHOD_CALL_ADD_TABLES} = "addTables";
    $self->{METHOD_CALL_TEMP_MAIN_PATH} = "useTemporaryMainPath";
    $self->{METHOD_CALL_MAIN_PATH} = "useNormalMainPath";
}

sub new {
    my ($class, @arguments) = @_;
    return _new0($class, @arguments) if scalar(@arguments) == 0;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    die "No constructor of InitDb takes " . scalar(@arguments) . " arguments";
}


sub _new0 {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub _new1 {
    my ($class, $dbConnectionInfo) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub setHelper {
    my ($self, $anyType) = @_;
        $self->{anyType} = $anyType;
}


sub getHelper {
    my ($self) = @_;
        return $self->{anyType};
}


sub getHostName {
    my ($self) = @_;
        try {
            my $dynamicClass = ref($self->{anyType});
            my $method = $dynamicClass->getMethod($self->{METHOD_CALL_GET_HOST_NAME}, undef);
            my $result = $method->invoke($self->{anyType}, undef);
            return $result;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            return undef;
            } else { die $jexception; }}
}


sub addUsers {
    my ($self) = @_;
        try {
            my $dynamicClass = ref($self->{anyType});
            my $method = $dynamicClass->getMethod($self->{METHOD_CALL_ADD_USERS}, undef);
            my $result = $method->invoke($self->{anyType}, undef);
            return ($result // java::lang::Object::jnpe());
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            return 0;
            } else { die $jexception; }}
}


sub addDatabases {
    my ($self) = @_;
        try {
            my $dynamicClass = ref($self->{anyType});
            my $method = $dynamicClass->getMethod($self->{METHOD_CALL_ADD_DATABASES}, undef);
            my $result = $method->invoke($self->{anyType}, undef);
            return ($result // java::lang::Object::jnpe());
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            return 0;
            } else { die $jexception; }}
}


sub addTables {
    my ($self) = @_;
        try {
            my $dynamicClass = ref($self->{anyType});
            my $method = $dynamicClass->getMethod($self->{METHOD_CALL_ADD_TABLES}, undef);
            my $result = $method->invoke($self->{anyType}, undef);
            return ($result // java::lang::Object::jnpe());
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            return 0;
            } else { die $jexception; }}
}


sub useTemporaryMainPath {
    my ($self) = @_;
        try {
            my $dynamicClass = ref($self->{anyType});
            my $method = $dynamicClass->getMethod($self->{METHOD_CALL_TEMP_MAIN_PATH}, undef);
            my $result = $method->invoke($self->{anyType}, undef);
            return ($result // java::lang::Object::jnpe());
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            return 0;
            } else { die $jexception; }}
}


sub useNormalMainPath {
    my ($self) = @_;
        try {
            my $dynamicClass = ref($self->{anyType});
            my $method = $dynamicClass->getMethod($self->{METHOD_CALL_MAIN_PATH}, undef);
            my $result = $method->invoke($self->{anyType}, undef);
            return ($result // java::lang::Object::jnpe());
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            return 0;
            } else { die $jexception; }}
}

use java::lang::Object ();
# use java::lang::reflect::Method ();
# lazy: use org::allbinary::business::init::db::DbConnectionInfo ();
# lazy: use org::allbinary::logic::system::security::licensing::LicensingException ();

1;

