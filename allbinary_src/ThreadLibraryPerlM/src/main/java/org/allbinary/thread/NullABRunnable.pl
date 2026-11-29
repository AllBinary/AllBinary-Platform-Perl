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

package org::allbinary::thread::NullABRunnable;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::thread::ABRunnable';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::thread::NullABRunnable'->new() };

sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::thread::NullABRunnable::instance;
}


sub isRunning {
    my ($self) = @_;
    return $self->SUPER::isRunning(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isRunning');
        return 0;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use org::allbinary::thread::ABRunnable ();

1;

