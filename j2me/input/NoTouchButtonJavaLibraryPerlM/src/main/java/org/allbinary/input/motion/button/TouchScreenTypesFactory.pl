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

package org::allbinary::input::motion::button::TouchScreenTypesFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::input::motion::button::TouchScreenTypesFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{FINGER} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchScreenType'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchScreenType'))->new("Finger");
    $self->{NOTOUCH} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchScreenType'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchScreenType'))->new("No Touch");
    $self->{STYLUS} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchScreenType'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchScreenType'))->new("Stylus");
    $self->{UNDEFINED} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchScreenType'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchScreenType'))->new("Undefined");
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::input::motion::button::TouchScreenTypesFactory::instance;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::input::motion::button::TouchScreenType ();

1;

