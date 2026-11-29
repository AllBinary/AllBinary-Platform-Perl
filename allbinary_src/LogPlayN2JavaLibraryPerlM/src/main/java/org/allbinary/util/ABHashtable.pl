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

package org::allbinary::util::ABHashtable;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::util::Hashtable';



sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
        # super(...) made $self above
    return $self;
}


sub size {
    my ($self) = @_;
    return $self->SUPER::size(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::size');
        return unpack('l', pack('L', ($self->SUPER::size()) & 0xffffffff));
}


sub isEmpty {
    my ($self) = @_;
    return $self->SUPER::isEmpty(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isEmpty');
        return $self->SUPER::isEmpty();
}


sub elements {
    my ($self) = @_;
    return $self->SUPER::elements(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::elements');
        return $self->SUPER::elements();
}


sub contains {
    my ($self, $value) = @_;
    return $self->SUPER::contains(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::contains');
        return $self->SUPER::contains($value);
}


sub containsValue {
    my ($self, $value) = @_;
    return $self->SUPER::containsValue(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::containsValue');
        return $self->SUPER::containsValue($value);
}


sub containsKey {
    my ($self, $key) = @_;
    return $self->SUPER::containsKey(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::containsKey');
        return $self->SUPER::containsKey($key);
}


sub get {
    my ($self, $key) = @_;
    return $self->SUPER::get(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::get');
        return $self->SUPER::get($key);
}


sub clear {
    my ($self) = @_;
    return $self->SUPER::clear(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::clear');
        $self->SUPER::clear();
}


sub clone {
    my ($self) = @_;
    return $self->SUPER::clone(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::clone');
        return $self->SUPER::clone();
}


sub toString {
    my ($self) = @_;
    return $self->SUPER::toString(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toString');
        return java::lang::Object::jstring($self);
}


sub equals {
    my ($self, $obj) = @_;
    return $self->SUPER::equals(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::equals');
        return java::lang::Object::jequals($self, $obj);
}


sub hashCode {
    my ($self) = @_;
    return $self->SUPER::hashCode(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::hashCode');
        return unpack('l', pack('L', ($self->SUPER::hashCode()) & 0xffffffff));
}

use java::lang::Object ();
use java::util::Enumeration ();
use java::util::Hashtable ();
# use jsinterop::annotations::JsType ();

1;

