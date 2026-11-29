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

package org::allbinary::view::ViewPositionBase;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::graphics::GPoint';

tie our $NULL_VIEW_POSITION, 'java::lang::LazyStatic', sub { 'org::allbinary::view::ViewPositionBase'->new(0, 0, 0) };


sub new {
    my ($class, $x, $y, $z) = @_;
    my $self = $class->SUPER::new($x, $y, $z);
        # super(...) made $self above
    return $self;
}


sub getX2 {
    my ($self) = @_;
    return $self->SUPER::getX2(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getX2');
        return unpack('l', pack('L', ($self->getX()) & 0xffffffff));
}


sub getY2 {
    my ($self) = @_;
    return $self->SUPER::getY2(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getY2');
        return unpack('l', pack('L', ($self->getY()) & 0xffffffff));
}


sub getZ2 {
    my ($self) = @_;
    return $self->SUPER::getZ2(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getZ2');
        return unpack('l', pack('L', ($self->getZ()) & 0xffffffff));
}


sub setAllbinaryLayer {
    my ($self, $allbinaryLayer) = @_;
    return $self->SUPER::setAllbinaryLayer(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setAllbinaryLayer');
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use org::allbinary::graphics::GPoint ();

1;

