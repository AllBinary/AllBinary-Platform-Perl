# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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

package org::allbinary::emulator::swt::SWTProcessor;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use Time::HiRes ();
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::emulator::swt::SWTProcessor'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{runnable} = ($java::lang::Object::jloaded{'org::allbinary::thread::NullRunnable'} // java::lang::Object::jload('org::allbinary::thread::NullRunnable'))->getInstance();
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::emulator::swt::SWTProcessor::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub process {
    my ($self, $display) = @_;
        $display->sleep();
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::thread::NullRunnable ();
# lazy: use org::eclipse::swt::widgets::Display ();

1;

