# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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

package admin::taghelpers::Table;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','admin::taghelpers::TableInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


# throws Exception
sub drop {
    my ($self) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


# throws Exception
sub create {
    my ($self) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


# throws Exception
sub restore {
    my ($self) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


# throws Exception
sub backup {
    my ($self) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


# throws Exception
sub insert {
    my ($self) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


# throws Exception
sub delete {
    my ($self) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


# throws Exception
sub update {
    my ($self) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}

use java::lang::Object ();
# lazy: use org::allbinary::string::CommonStrings ();
use admin::taghelpers::TableInterface ();

1;

