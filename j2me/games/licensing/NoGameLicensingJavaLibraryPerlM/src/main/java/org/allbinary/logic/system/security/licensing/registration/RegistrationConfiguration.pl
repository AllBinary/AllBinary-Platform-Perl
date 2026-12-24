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

package org::allbinary::logic::system::security::licensing::registration::RegistrationConfiguration;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $SINGLETON, 'java::lang::LazyStatic', sub { 'org::allbinary::logic::system::security::licensing::registration::RegistrationConfiguration'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{registrationCode} = "No Registration Code";
    $self->{NAME} = "registrationid";
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::logic::system::security::licensing::registration::RegistrationConfiguration::SINGLETON;
}


# throws Exception
sub read {
    my ($self) = @_;
}


# throws Exception
sub write {
    my ($self) = @_;
}


sub toString {
    my ($self) = @_;
        return java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append("Registration Code: ")->append($self->getRegistrationCode()));
}


sub setRegistrationCode {
    my ($self, $registrationCode) = @_;
        $self->{registrationCode} = $registrationCode;
}


sub getRegistrationCode {
    my ($self) = @_;
        return $self->{registrationCode};
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::logic::string::StringMaker ();

1;

