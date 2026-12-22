# 
# AllBinary Open License Version 1 
# Copyright (c) 2026 AllBinary 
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

package org::allbinary::util::ABStack;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::util::Stack';


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    return $self;
}


sub push {
    my ($self, $item) = @_;
    return $self->SUPER::push(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::push');
        return $self->SUPER::push($item);
}


sub pop {
    my ($self) = @_;
    return $self->SUPER::pop(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::pop');
        return $self->SUPER::pop();
}


sub peek {
    my ($self) = @_;
    return $self->SUPER::peek(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::peek');
        return $self->SUPER::peek();
}


sub empty {
    my ($self) = @_;
    return $self->SUPER::empty(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::empty');
        return $self->SUPER::empty();
}


sub search {
    my ($self, $obj) = @_;
    return $self->SUPER::search(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::search');
        return (((($self->SUPER::search($obj)) & 4294967295) ^ 2147483648) - 2147483648);
}


sub removeElement {
    my ($self, $obj) = @_;
    return $self->SUPER::removeElement(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::removeElement');
        return $self->SUPER::removeElement($obj);
}

use java::lang::Object ();
use java::util::Stack ();
# use jsinterop::annotations::JsType ();

1;

