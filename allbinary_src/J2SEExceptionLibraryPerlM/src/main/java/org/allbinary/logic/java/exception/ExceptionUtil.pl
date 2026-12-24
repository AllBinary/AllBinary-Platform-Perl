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

#ActualPlatform
package org::allbinary::logic::java::exception::ExceptionUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::logic::java::exception::ExceptionUtil'->new() };
tie our $PRETEND_EXCEPTION, 'java::lang::LazyStatic', sub { java::lang::Throwable::jnew('java::lang::Exception', "Not Really An Exception") };

sub _init_fields {
    my ($self) = @_;
    $self->{NONE} = "No Stack Trace";
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::logic::java::exception::ExceptionUtil::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getStackTrace {
    my ($self, $e) = @_;
        if (defined($e)) {
            my $byteArrayOutputStream = 'java::io::ByteArrayOutputStream'->new();
            my $printStream = 'java::io::PrintStream'->new($byteArrayOutputStream);
            $printStream->println($e);
            my $output = java::lang::Object::jstring($byteArrayOutputStream);
            return ("" . $output);
        }
        return $self->{NONE};
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use java::io::ByteArrayOutputStream ();
use java::io::PrintStream ();

1;

