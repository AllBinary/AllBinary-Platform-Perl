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

package org::allbinary::graphics::CustomGPoint;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::graphics::GPoint';

tie our $NULL_CUSTOM_POINT, 'java::lang::LazyStatic', sub { 'org::allbinary::graphics::CustomGPoint'->new(0, 0, 0) };

sub _init_fields {
    my ($self) = @_;
    $self->{cx} = 0 unless exists $self->{cx};
    $self->{cy} = 0 unless exists $self->{cy};
    $self->{cz} = 0 unless exists $self->{cz};
}


sub getInstance {
    my ($class, $point) = @_;
        return 'org::allbinary::graphics::CustomGPoint'->new($point->getX(), $point->getY(), $point->getZ());
}


sub getInstance3 {
    my ($class, $x, $y) = @_;
        return 'org::allbinary::graphics::CustomGPoint'->new($x, $y, 3);
}


sub new {
    my ($class, $x, $y, $z) = @_;
    my $self = $class->SUPER::new($x, $y, $z);
    _init_fields($self);
        # super(...) made $self above
    return $self;
}


sub setX {
    my ($self, $x) = @_;
    return $self->SUPER::setX(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setX');
        $self->{cx} = $x;
}


sub getX {
    my ($self) = @_;
    return $self->SUPER::getX(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getX');
        return unpack('l', pack('L', ($self->{cx}) & 0xffffffff));
}


sub setY {
    my ($self, $y) = @_;
    return $self->SUPER::setY(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setY');
        $self->{cy} = $y;
}


sub getY {
    my ($self) = @_;
    return $self->SUPER::getY(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getY');
        return unpack('l', pack('L', ($self->{cy}) & 0xffffffff));
}


sub setZ {
    my ($self, $z) = @_;
    return $self->SUPER::setZ(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setZ');
        $self->{cz} = $z;
}


sub getZ {
    my ($self) = @_;
    return $self->SUPER::getZ(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getZ');
        return unpack('l', pack('L', ($self->{cz}) & 0xffffffff));
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use org::allbinary::graphics::GPoint ();

1;

