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

package org::allbinary::logic::system::security::licensing::LicenseTypeFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::logic::system::security::licensing::LicenseTypeFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{UNKNOWN} = ($java::lang::Object::jloaded{'org::allbinary::logic::system::security::licensing::LicenseType'} // java::lang::Object::jload('org::allbinary::logic::system::security::licensing::LicenseType'))->new(($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance()->{UNKNOWN});
    $self->{DEMO} = ($java::lang::Object::jloaded{'org::allbinary::logic::system::security::licensing::LicenseType'} // java::lang::Object::jload('org::allbinary::logic::system::security::licensing::LicenseType'))->new("Demo");
    $self->{NORMAL} = ($java::lang::Object::jloaded{'org::allbinary::logic::system::security::licensing::LicenseType'} // java::lang::Object::jload('org::allbinary::logic::system::security::licensing::LicenseType'))->new("Normal");
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance_j0 {
    my ($class) = @_;
        return $org::allbinary::logic::system::security::licensing::LicenseTypeFactory::instance;
}


sub getInstance_j1 {
    my ($self, $name) = @_;
        if (($self->{DEMO}->getName() cmp $name) == 0) {
            return $self->{DEMO};
        } elsif (($self->{NORMAL}->getName() cmp $name) == 0) {
            return $self->{NORMAL};
        }
        return $self->{UNKNOWN};
}

sub getInstance {
    my ($invocant, @arguments) = @_;
    return getInstance_j0($invocant, @arguments) if scalar(@arguments) == 0;
    return getInstance_j1($invocant, @arguments) if scalar(@arguments) == 1;
    die "No method getInstance takes " . scalar(@arguments) . " arguments";
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::system::security::licensing::LicenseType ();

1;

