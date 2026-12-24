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

package org::allbinary::logic::io::file::filter::VisitorFileFilter;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{booleanVisitorInterface} = undef unless exists $self->{booleanVisitorInterface};
}


sub new {
    my ($class, $booleanVisitorInterface) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{booleanVisitorInterface} = $booleanVisitorInterface;
    return $self;
}


sub accept_j1_1 {
    my ($self, $file) = @_;
        my $abFile = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::FileWrapperUtil'} // java::lang::Object::jload('org::allbinary::logic::io::file::FileWrapperUtil'))->wrapFile($file);
        my $isFileAcceptable = (($self->{booleanVisitorInterface}->visit($abFile)) // java::lang::Object::jnpe());
        return $isFileAcceptable || $file->isDirectory();
}
BEGIN { *accept_jsig_File = \&accept_j1_1; }


sub accept_j1_2 {
    my ($self, $file) = @_;
        my $isFileAcceptable = (($self->{booleanVisitorInterface}->visit($file)) // java::lang::Object::jnpe());
        return $isFileAcceptable || $file->isDirectory();
}
BEGIN { *accept_jsig_AbFile = \&accept_j1_2; }

sub accept {
    my ($invocant, @arguments) = @_;
    return accept_j1($invocant, @arguments) if scalar(@arguments) == 1;
    die "No method accept takes " . scalar(@arguments) . " arguments";
}

sub accept_j1 {
    my ($invocant, @arguments) = @_;
    return accept_j1_1($invocant, @arguments) if 1 && (!defined($arguments[0]) || (ref($arguments[0]) && ref($arguments[0]) ne 'ARRAY'));
    return accept_j1_2($invocant, @arguments);
}

use java::lang::Object ();
use java::io::File ();
# use java::io::FileFilter ();
# lazy: use org::allbinary::logic::io::file::AbFile ();
# lazy: use org::allbinary::logic::io::file::FileWrapperUtil ();
# lazy: use org::allbinary::logic::util::visitor::VisitorInterface ();

1;

