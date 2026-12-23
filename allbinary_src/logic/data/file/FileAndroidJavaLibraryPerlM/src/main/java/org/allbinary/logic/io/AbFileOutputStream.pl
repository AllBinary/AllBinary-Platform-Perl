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

package org::allbinary::logic::io::AbFileOutputStream;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{fileOutputStream} = undef unless exists $self->{fileOutputStream};
}


# throws FileNotFoundException
sub createFromAbFile {
    my ($class, $file) = @_;
        return 'org::allbinary::logic::io::AbFileOutputStream'->new('java::io::FileOutputStream'->new(($java::lang::Object::jloaded{'org::allbinary::logic::io::file::AbFileNativeUtil'} // java::lang::Object::jload('org::allbinary::logic::io::file::AbFileNativeUtil'))->get($file)));
}


# throws FileNotFoundException
sub createFromAbFileAppend {
    my ($class, $file, $append) = @_;
        return 'org::allbinary::logic::io::AbFileOutputStream'->new('java::io::FileOutputStream'->new($file->getPath()));
}


# throws FileNotFoundException
sub createFromFilePath {
    my ($class, $name) = @_;
        return 'org::allbinary::logic::io::AbFileOutputStream'->new('java::io::FileOutputStream'->new($name));
}


# throws FileNotFoundException
sub createFromFilePathAppend {
    my ($class, $name, $append) = @_;
        return 'org::allbinary::logic::io::AbFileOutputStream'->new('java::io::FileOutputStream'->new($name));
}


sub new {
    my ($class, $fileOutputStream) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{fileOutputStream} = $fileOutputStream;
    return $self;
}


# throws IOException
sub close {
    my ($self) = @_;
    return $self->SUPER::close(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::close');
        $self->{fileOutputStream}->close();
}


sub getChannel {
    my ($self) = @_;
    return $self->SUPER::getChannel(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getChannel');
        return $self->{fileOutputStream}->getChannel();
}


# throws IOException
sub write_j1_1 {
    my ($self, $buffer) = @_;
        $self->{fileOutputStream}->write($buffer);
}
BEGIN { *write_jsig_BYTEArray = \&write_j1_1; }


# throws IOException
sub write_j3 {
    my ($self, $buffer, $offset, $count) = @_;
        $self->{fileOutputStream}->write($buffer, $offset, $count);
}


# throws IOException
sub write_j1_2 {
    my ($self, $b) = @_;
        $self->{fileOutputStream}->write($b);
}
BEGIN { *write_jsig_INT = \&write_j1_2; }

sub write {
    my ($invocant, @arguments) = @_;
    return write_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return write_j3($invocant, @arguments) if scalar(@arguments) == 3;
    return $invocant->SUPER::write(@arguments) if __PACKAGE__->can('SUPER::write');
    die "No method write takes " . scalar(@arguments) . " arguments";
}

sub write_j1 {
    my ($invocant, @arguments) = @_;
    return write_j1_1($invocant, @arguments) if 1 && (!defined($arguments[0]) || ref($arguments[0]) eq 'ARRAY');
    return write_j1_2($invocant, @arguments);
}

use java::lang::Object ();
# use java::io::FileNotFoundException ();
use java::io::FileOutputStream ();
# use java::io::IOException ();
# use java::io::OutputStream ();
# use java::nio::channels::FileChannel ();
# lazy: use org::allbinary::logic::io::file::AbFile ();
# lazy: use org::allbinary::logic::io::file::AbFileNativeUtil ();

1;

