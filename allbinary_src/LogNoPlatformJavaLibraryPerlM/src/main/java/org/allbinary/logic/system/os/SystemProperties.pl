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

#NoPlatform
package org::allbinary::logic::system::os::SystemProperties;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::logic::system::os::SystemProperties'->new() };


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::logic::system::os::SystemProperties::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


sub getName {
    my ($self) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub getArch {
    my ($self) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub getVersion {
    my ($self) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub getUserHomePath {
    my ($self) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}

use java::lang::Object ();
use java::lang::LazyStatic ();

1;

