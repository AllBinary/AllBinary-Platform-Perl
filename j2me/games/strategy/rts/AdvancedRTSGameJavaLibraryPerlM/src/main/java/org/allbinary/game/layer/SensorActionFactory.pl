# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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

package org::allbinary::game::layer::SensorActionFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::game::layer::SensorActionFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{ATTACK} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::SensorAction'} // java::lang::Object::jload('org::allbinary::game::layer::SensorAction'))->new("Attack");
    $self->{EVADE} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::SensorAction'} // java::lang::Object::jload('org::allbinary::game::layer::SensorAction'))->new("Evade");
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::layer::SensorActionFactory::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::game::layer::SensorAction ();

1;

