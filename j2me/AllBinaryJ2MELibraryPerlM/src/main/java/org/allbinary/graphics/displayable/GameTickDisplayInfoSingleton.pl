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

package org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{displayInfoSingleton} = ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::DisplayInfoSingleton'} // java::lang::Object::jload('org::allbinary::graphics::displayable::DisplayInfoSingleton'))->getInstance();
    $self->{lastWidth} = $self->{displayInfoSingleton}->getLastWidth();
    $self->{lastHeight} = $self->{displayInfoSingleton}->getLastHeight();
    $self->{lastHalfWidth} = $self->{displayInfoSingleton}->getLastHalfWidth();
    $self->{lastHalfHeight} = $self->{displayInfoSingleton}->getLastHalfHeight();
}

sub new {
    my ($class) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::graphics::displayable::GameTickDisplayInfoSingleton::instance;
}


sub update {
    my ($self) = @_;
        $self->{lastWidth} = $self->{displayInfoSingleton}->getLastWidth();
        $self->{lastHeight} = $self->{displayInfoSingleton}->getLastHeight();
        $self->{lastHalfWidth} = $self->{displayInfoSingleton}->getLastHalfWidth();
        $self->{lastHalfHeight} = $self->{displayInfoSingleton}->getLastHalfHeight();
}


sub getLastWidth {
    my ($self) = @_;
        return unpack('l', pack('L', ($self->{lastWidth}) & 0xffffffff));
}


sub getLastHeight {
    my ($self) = @_;
        return unpack('l', pack('L', ($self->{lastHeight}) & 0xffffffff));
}


sub getLastHalfWidth {
    my ($self) = @_;
        return unpack('l', pack('L', ($self->{lastHalfWidth}) & 0xffffffff));
}


sub getLastHalfHeight {
    my ($self) = @_;
        return unpack('l', pack('L', ($self->{lastHalfHeight}) & 0xffffffff));
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::graphics::displayable::DisplayInfoSingleton ();

1;

