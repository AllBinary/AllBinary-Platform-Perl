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

package org::allbinary::graphics::Line;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{p1} = undef unless exists $self->{p1};
    $self->{p2} = undef unless exists $self->{p2};
    $self->{deltaX} = 0.0 unless exists $self->{deltaX};
    $self->{deltaY} = 0.0 unless exists $self->{deltaY};
}


sub new {
    my ($class, $p1, $p2) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{p1} = ($java::lang::Object::jloaded{'org::allbinary::graphics::PointFactory'} // java::lang::Object::jload('org::allbinary::graphics::PointFactory'))->getInstance()->{ZERO_ZERO};
        $self->{p2} = $self->{p1};
        $self->setP1($p1);
        $self->setP2($p2);
    return $self;
}


sub getGradient {
    my ($self) = @_;
        return do { my $jl = $self->getDeltaY(); my $jr = $self->getDeltaX(); $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
}


sub update {
    my ($self) = @_;
        $self->{deltaX} = $self->getP1()->getX() - $self->getP2()->getX();
        $self->{deltaY} = $self->getP1()->getY() - $self->getP2()->getY();
}


sub getDeltaX {
    my ($self) = @_;
        return $self->{deltaX};
}


sub getDeltaY {
    my ($self) = @_;
        return $self->{deltaY};
}


sub getP1 {
    my ($self) = @_;
        return $self->{p1};
}


sub getP2 {
    my ($self) = @_;
        return $self->{p2};
}


sub setP1 {
    my ($self, $p1) = @_;
        $self->{p1} = $p1;
        $self->update();
}


sub setP2 {
    my ($self, $p2) = @_;
        $self->{p2} = $p2;
        $self->update();
}

use java::lang::Object ();
# lazy: use org::allbinary::graphics::PointFactory ();

1;

