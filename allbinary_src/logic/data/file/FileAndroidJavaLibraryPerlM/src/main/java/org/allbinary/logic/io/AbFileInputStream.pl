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

package org::allbinary::logic::io::AbFileInputStream;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::io::InputStream';


sub _init_fields {
    my ($self) = @_;
    $self->{fileInputStream} = undef unless exists $self->{fileInputStream};
}


sub new {
    my ($class, $fileInputStream) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{fileInputStream} = $fileInputStream;
    return $self;
}


sub mark {
    my ($self, $readlimit) = @_;
    return $self->SUPER::mark(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::mark');
        $self->{fileInputStream}->mark($readlimit);
}


sub markSupported {
    my ($self) = @_;
    return $self->SUPER::markSupported(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::markSupported');
        return $self->{fileInputStream}->markSupported();
}


# throws IOException
sub reset {
    my ($self) = @_;
    return $self->SUPER::reset(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::reset');
        $self->{fileInputStream}->reset();
}


# throws IOException
sub available {
    my ($self) = @_;
    return $self->SUPER::available(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::available');
        return (((($self->{fileInputStream}->available()) & 4294967295) ^ 2147483648) - 2147483648);
}


# throws IOException
sub close {
    my ($self) = @_;
    return $self->SUPER::close(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::close');
        $self->{fileInputStream}->close();
}


sub getChannel {
    my ($self) = @_;
    return $self->SUPER::getChannel(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getChannel');
        return $self->{fileInputStream}->getChannel();
}


# throws IOException
sub read_j0 {
    my ($self) = @_;
        return (((($self->{fileInputStream}->read()) & 4294967295) ^ 2147483648) - 2147483648);
}


# throws IOException
sub read_j1 {
    my ($self, $b) = @_;
        return (((($self->{fileInputStream}->read($b)) & 4294967295) ^ 2147483648) - 2147483648);
}


# throws IOException
sub read_j3 {
    my ($self, $buffer, $offset, $count) = @_;
        return (((($self->{fileInputStream}->read($buffer, $offset, $count)) & 4294967295) ^ 2147483648) - 2147483648);
}

sub read {
    my ($invocant, @arguments) = @_;
    return read_j0($invocant, @arguments) if scalar(@arguments) == 0;
    return read_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return read_j3($invocant, @arguments) if scalar(@arguments) == 3;
    return $invocant->SUPER::read(@arguments) if __PACKAGE__->can('SUPER::read');
    die "No method read takes " . scalar(@arguments) . " arguments";
}


# throws IOException
sub skip {
    my ($self, $n) = @_;
    return $self->SUPER::skip(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::skip');
        return $self->{fileInputStream}->skip($n);
}

use java::lang::Object ();
use java::io::FileInputStream ();
# use java::io::FileNotFoundException ();
# use java::io::IOException ();
use java::io::InputStream ();
# use java::nio::channels::FileChannel ();

1;

