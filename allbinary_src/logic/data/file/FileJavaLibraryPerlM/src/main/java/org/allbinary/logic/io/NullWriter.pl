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

package org::allbinary::logic::io::NullWriter;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $NULL_WRITER, 'java::lang::LazyStatic', sub { 'org::allbinary::logic::io::NullWriter'->new() };

sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    return $self;
}


# throws IOException
sub write_j1_1 {
    my ($self, $c) = @_;
}
BEGIN { *write_jsig_INT = \&write_j1_1; }


# throws IOException
sub write_j3_1 {
    my ($self, $cbuf, $off, $len) = @_;
}
BEGIN { *write_jsig_CHARArray_INT_INT = \&write_j3_1; }


# throws IOException
sub write_j1_2 {
    my ($self, $str) = @_;
}
BEGIN { *write_jsig_String = \&write_j1_2; }


# throws IOException
sub write_j3_2 {
    my ($self, $str, $off, $len) = @_;
}
BEGIN { *write_jsig_String_INT_INT = \&write_j3_2; }

sub write {
    my ($invocant, @arguments) = @_;
    return write_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return write_j3($invocant, @arguments) if scalar(@arguments) == 3;
    return $invocant->SUPER::write(@arguments) if __PACKAGE__->can('SUPER::write');
    die "No method write takes " . scalar(@arguments) . " arguments";
}

sub write_j1 {
    my ($invocant, @arguments) = @_;
    return write_j1_1($invocant, @arguments) if 1 && !ref($arguments[0]);
    return write_j1_2($invocant, @arguments);
}

sub write_j3 {
    my ($invocant, @arguments) = @_;
    return write_j3_1($invocant, @arguments) if 1 && (!defined($arguments[0]) || ref($arguments[0]) eq 'ARRAY') && !ref($arguments[1]) && !ref($arguments[2]);
    return write_j3_2($invocant, @arguments);
}


# throws IOException
sub flush {
    my ($self) = @_;
    return $self->SUPER::flush(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::flush');
}


# throws IOException
sub close {
    my ($self) = @_;
    return $self->SUPER::close(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::close');
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# use java::io::IOException ();
# use java::io::Writer ();

1;

