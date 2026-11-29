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

package org::allbinary::logic::io::NullReader;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $NULL_READER, 'java::lang::LazyStatic', sub { 'org::allbinary::logic::io::NullReader'->new() };

sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    return $self;
}


# throws IOException
sub read_j0 {
    my ($self) = @_;
        return unpack('l', pack('L', (-1) & 0xffffffff));
}


# throws IOException
sub read_j3 {
    my ($self, $cbuf, $off, $len) = @_;
        return unpack('l', pack('L', (-1) & 0xffffffff));
}

sub read {
    my ($invocant, @arguments) = @_;
    return read_j0($invocant, @arguments) if scalar(@arguments) == 0;
    return read_j3($invocant, @arguments) if scalar(@arguments) == 3;
    return $invocant->SUPER::read(@arguments) if __PACKAGE__->can('SUPER::read');
    die "No method read takes " . scalar(@arguments) . " arguments";
}


# throws IOException
sub ready {
    my ($self) = @_;
    return $self->SUPER::ready(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::ready');
        return 0;
}


# throws IOException
sub skip {
    my ($self, $n) = @_;
    return $self->SUPER::skip(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::skip');
        return 0;
}


sub close {
    my ($self) = @_;
    return $self->SUPER::close(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::close');
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# use java::io::IOException ();
# use java::io::Reader ();

1;

