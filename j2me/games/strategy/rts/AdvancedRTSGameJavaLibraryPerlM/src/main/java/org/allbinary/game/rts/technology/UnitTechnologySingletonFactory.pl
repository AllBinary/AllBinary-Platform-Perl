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

package org::allbinary::game::rts::technology::UnitTechnologySingletonFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::game::rts::technology::UnitTechnologySingletonFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{damage} = 0 unless exists $self->{damage};
    $self->{health} = 0 unless exists $self->{health};
    $self->{reload} = 0 unless exists $self->{reload};
    $self->{repair} = 0 unless exists $self->{repair};
    $self->{speed} = 0 unless exists $self->{speed};
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::rts::technology::UnitTechnologySingletonFactory::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
    return $self;
}


sub init {
    my ($self) = @_;
        $self->setDamage(0);
        $self->setHealth(0);
        $self->setReload(0);
        $self->setRepair(0);
        $self->setSpeed(0);
}


sub getDamage {
    my ($self) = @_;
        return unpack('l', pack('L', ($self->{damage}) & 0xffffffff));
}


sub setDamage {
    my ($self, $damage) = @_;
        $self->{damage} = $damage;
}


sub getHealth {
    my ($self) = @_;
        return unpack('l', pack('L', ($self->{health}) & 0xffffffff));
}


sub setHealth {
    my ($self, $health) = @_;
        $self->{health} = $health;
}


sub getReload {
    my ($self) = @_;
        return unpack('l', pack('L', ($self->{reload}) & 0xffffffff));
}


sub setReload {
    my ($self, $reload) = @_;
        $self->{reload} = $reload;
}


sub getRepair {
    my ($self) = @_;
        return unpack('l', pack('L', ($self->{repair}) & 0xffffffff));
}


sub setRepair {
    my ($self, $repair) = @_;
        $self->{repair} = $repair;
}


sub getSpeed {
    my ($self) = @_;
        return unpack('l', pack('L', ($self->{speed}) & 0xffffffff));
}


sub setSpeed {
    my ($self, $speed) = @_;
        $self->{speed} = $speed;
}

use java::lang::Object ();
use java::lang::LazyStatic ();

1;

