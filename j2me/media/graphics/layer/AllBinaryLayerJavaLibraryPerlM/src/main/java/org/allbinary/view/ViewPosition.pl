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

package org::allbinary::view::ViewPosition;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::view::ViewPositionBase';


sub _init_fields {
    my ($self) = @_;
    $self->{allbinaryLayer} = ($org::allbinary::layer::AllBinaryLayer::NULL_ALLBINARY_LAYER // java::lang::Object::jstatic('org::allbinary::layer::AllBinaryLayer', 'NULL_ALLBINARY_LAYER'));
}


sub getInstanceD {
    my ($class) = @_;
        return 'org::allbinary::view::ViewPosition'->new(0, 0, 0);
}


sub new {
    my ($class, $x, $y, $z) = @_;
    my $self = $class->SUPER::new($x, $y, $z);
    _init_fields($self);
        # super(...) made $self above
    return $self;
}


sub getX {
    my ($self) = @_;
    return $self->SUPER::getX(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getX');
        return unpack('l', pack('L', ($self->{allbinaryLayer}->getXP()) & 0xffffffff));
}


sub getY {
    my ($self) = @_;
    return $self->SUPER::getY(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getY');
        return unpack('l', pack('L', ($self->{allbinaryLayer}->getYP()) & 0xffffffff));
}


sub getZ {
    my ($self) = @_;
    return $self->SUPER::getZ(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getZ');
        return unpack('l', pack('L', ($self->{allbinaryLayer}->getZP()) & 0xffffffff));
}


sub getX2 {
    my ($self) = @_;
    return $self->SUPER::getX2(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getX2');
        return unpack('l', pack('L', ($self->getX() + $self->{allbinaryLayer}->getWidth()) & 0xffffffff));
}


sub getY2 {
    my ($self) = @_;
    return $self->SUPER::getY2(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getY2');
        return unpack('l', pack('L', ($self->getY() + $self->{allbinaryLayer}->getHeight()) & 0xffffffff));
}


sub getZ2 {
    my ($self) = @_;
    return $self->SUPER::getZ2(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getZ2');
        return unpack('l', pack('L', (int(($self->getZ() + $self->{allbinaryLayer}->getDepth()))) & 0xffffffff));
}


sub setAllbinaryLayer {
    my ($self, $allbinaryLayer) = @_;
    return $self->SUPER::setAllbinaryLayer(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setAllbinaryLayer');
        $self->{allbinaryLayer} = $allbinaryLayer;
}

use java::lang::Object ();
use org::allbinary::layer::AllBinaryLayer ();
use org::allbinary::view::ViewPositionBase ();

1;

