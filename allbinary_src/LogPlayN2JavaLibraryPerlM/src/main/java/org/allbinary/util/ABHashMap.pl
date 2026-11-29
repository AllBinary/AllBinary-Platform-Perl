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

package org::allbinary::util::ABHashMap;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::util::HashMap';


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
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


sub get {
    my ($self, $key) = @_;
    return $self->SUPER::get(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::get');
        return $self->SUPER::get($key);
}


sub containsKey {
    my ($self, $key) = @_;
    return $self->SUPER::containsKey(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::containsKey');
        return $self->SUPER::containsKey($key);
}


sub put {
    my ($self, $key, $value) = @_;
    return $self->SUPER::put(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::put');
        return $self->SUPER::put($key, $value);
}


sub putAll {
    my ($self, $map) = @_;
    return $self->SUPER::putAll(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::putAll');
        $self->SUPER::putAll($map);
}


sub remove {
    my ($self, $key) = @_;
    return $self->SUPER::remove(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::remove');
        return $self->SUPER::remove($key);
}


sub clear {
    my ($self) = @_;
    return $self->SUPER::clear(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::clear');
        $self->SUPER::clear();
}


sub containsValue {
    my ($self, $value) = @_;
    return $self->SUPER::containsValue(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::containsValue');
        return $self->SUPER::containsValue($value);
}


sub keySet {
    my ($self) = @_;
    return $self->SUPER::keySet(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::keySet');
        return $self->SUPER::keySet();
}


sub entrySet {
    my ($self) = @_;
    return $self->SUPER::entrySet(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::entrySet');
        return $self->SUPER::entrySet();
}


sub getOrDefault {
    my ($self, $key, $defaultValue) = @_;
    return $self->SUPER::getOrDefault(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::getOrDefault');
        return $self->SUPER::getOrDefault($key, $defaultValue);
}


sub putIfAbsent {
    my ($self, $key, $value) = @_;
    return $self->SUPER::putIfAbsent(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::putIfAbsent');
        return $self->SUPER::putIfAbsent($key, $value);
}


sub clone {
    my ($self) = @_;
    return $self->SUPER::clone(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::clone');
        return $self->SUPER::clone();
}

use java::lang::Object ();
use java::util::HashMap ();
# use java::util::Map ();
use java::util::Set ();
# use jsinterop::annotations::JsType ();

1;

