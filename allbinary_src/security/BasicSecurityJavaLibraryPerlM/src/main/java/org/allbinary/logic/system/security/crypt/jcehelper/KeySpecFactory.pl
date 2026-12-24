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

package org::allbinary::logic::system::security::crypt::jcehelper::KeySpecFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::logic::system::security::crypt::jcehelper::KeySpecFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{DES} = "DES";
    $self->{DESEDE} = "DESede";
    $self->{BLOWFISH} = "Blowfish";
}


sub getInstance_j0 {
    my ($class) = @_;
        return $org::allbinary::logic::system::security::crypt::jcehelper::KeySpecFactory::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance_j2 {
    my ($self, $algorithm, $keyData) = @_;
        try {
            my $tsUtil = ($java::lang::Object::jloaded{'org::allbinary::TsUtil'} // java::lang::Object::jload('org::allbinary::TsUtil'))->getInstance();
            if ($tsUtil->compareTo($algorithm, $self->{DES}) == 0) {
                return 'javax::crypto::spec::DESKeySpec'->new($keyData);
            } elsif ($tsUtil->compareTo($algorithm, $self->{DESEDE}) == 0) {
                return 'javax::crypto::spec::DESedeKeySpec'->new($keyData);
            } else {
                die java::lang::Throwable::jnew('java::lang::RuntimeException');
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->putOE($commonStrings->{EXCEPTION}, $self, $commonStrings->{GET_INSTANCE}, $e);
            die java::lang::Throwable::jnew('java::lang::RuntimeException');
            } else { die $jexception; }}
}

sub getInstance {
    my ($invocant, @arguments) = @_;
    return getInstance_j0($invocant, @arguments) if scalar(@arguments) == 0;
    return getInstance_j2($invocant, @arguments) if scalar(@arguments) == 2;
    die "No method getInstance takes " . scalar(@arguments) . " arguments";
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# use java::security::spec::KeySpec ();
# use javax::crypto::spec::DESKeySpec ();
# use javax::crypto::spec::DESedeKeySpec ();
# lazy: use org::allbinary::TsUtil ();
# lazy: use org::allbinary::logic::communication::log::PreLogUtil ();
# lazy: use org::allbinary::string::CommonStrings ();

1;

