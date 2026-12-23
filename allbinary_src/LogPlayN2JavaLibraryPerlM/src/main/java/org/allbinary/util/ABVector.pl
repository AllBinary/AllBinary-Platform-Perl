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

package org::allbinary::util::ABVector;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::util::Vector';


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    return $self;
}


sub ensureCapacity {
    my ($self, $minCapacity) = @_;
    return $self->SUPER::ensureCapacity(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::ensureCapacity');
        $self->SUPER::ensureCapacity($minCapacity);
}


sub capacity {
    my ($self) = @_;
    return $self->SUPER::capacity(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::capacity');
        return (((($self->SUPER::capacity()) & 4294967295) ^ 2147483648) - 2147483648);
}


sub size {
    my ($self) = @_;
    return $self->SUPER::size(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::size');
        return $self->SUPER::size();
}


sub isEmpty {
    my ($self) = @_;
    return $self->SUPER::isEmpty(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isEmpty');
        return $self->SUPER::isEmpty();
}


sub contains {
    my ($self, $obj) = @_;
    return $self->SUPER::contains(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::contains');
        return $self->SUPER::contains($obj);
}


sub indexOf {
    my ($self, $obj) = @_;
    return $self->SUPER::indexOf(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::indexOf');
        return (((($self->SUPER::indexOf($obj)) & 4294967295) ^ 2147483648) - 2147483648);
}


sub lastIndexOf {
    my ($self, $obj) = @_;
    return $self->SUPER::lastIndexOf(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::lastIndexOf');
        return (((($self->SUPER::lastIndexOf($obj)) & 4294967295) ^ 2147483648) - 2147483648);
}


sub elementAt {
    my ($self, $index) = @_;
    return $self->SUPER::elementAt(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::elementAt');
        return $self->SUPER::elementAt($index);
}


sub firstElement {
    my ($self) = @_;
    return $self->SUPER::firstElement(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::firstElement');
        return $self->SUPER::firstElement();
}


sub lastElement {
    my ($self) = @_;
    return $self->SUPER::lastElement(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::lastElement');
        return $self->SUPER::lastElement();
}


sub setElementAt {
    my ($self, $obj, $index) = @_;
    return $self->SUPER::setElementAt(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::setElementAt');
        $self->SUPER::setElementAt($obj, $index);
}


sub removeElementAt {
    my ($self, $index) = @_;
    return $self->SUPER::removeElementAt(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::removeElementAt');
        $self->SUPER::removeElementAt($index);
}


sub addElement {
    my ($self, $obj) = @_;
    return $self->SUPER::addElement(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::addElement');
        $self->SUPER::addElement($obj);
}


sub insertElementAt {
    my ($self, $obj, $index) = @_;
    return $self->SUPER::insertElementAt(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::insertElementAt');
        $self->SUPER::insertElementAt($obj, $index);
}


sub removeElement {
    my ($self, $obj) = @_;
    return $self->SUPER::removeElement(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::removeElement');
        return $self->SUPER::removeElement($obj);
}


sub removeAllElements {
    my ($self) = @_;
    return $self->SUPER::removeAllElements(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::removeAllElements');
        $self->SUPER::removeAllElements();
}


sub clone {
    my ($self) = @_;
    return $self->SUPER::clone(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::clone');
        return $self->SUPER::clone();
}


sub toArray {
    my ($self) = @_;
    return $self->SUPER::toArray(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toArray');
        return $self->SUPER::toArray();
}


sub set {
    my ($self, $index, $element) = @_;
    return $self->SUPER::set(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::set');
        return $self->SUPER::set($index, $element);
}


sub add_j1 {
    my ($self, $element) = @_;
        return $self->SUPER::add($element);
}


sub remove_j1_1 {
    my ($self, $obj) = @_;
        return $self->SUPER::remove($obj);
}
BEGIN { *remove_jsig_Object = \&remove_j1_1; }


sub add_j2 {
    my ($self, $index, $element) = @_;
        $self->SUPER::add($index, $element);
}

sub add {
    my ($invocant, @arguments) = @_;
    return add_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return add_j2($invocant, @arguments) if scalar(@arguments) == 2;
    return $invocant->SUPER::add(@arguments) if __PACKAGE__->can('SUPER::add');
    die "No method add takes " . scalar(@arguments) . " arguments";
}


sub remove_j1_2 {
    my ($self, $index) = @_;
        return $self->SUPER::remove($index);
}
BEGIN { *remove_jsig_INT = \&remove_j1_2; }

sub remove {
    my ($invocant, @arguments) = @_;
    return remove_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return $invocant->SUPER::remove(@arguments) if __PACKAGE__->can('SUPER::remove');
    die "No method remove takes " . scalar(@arguments) . " arguments";
}

sub remove_j1 {
    my ($invocant, @arguments) = @_;
    return remove_j1_1($invocant, @arguments) if 1 && (!defined($arguments[0]) || (ref($arguments[0]) && ref($arguments[0]) ne 'ARRAY'));
    return remove_j1_2($invocant, @arguments);
}


sub clear {
    my ($self) = @_;
    return $self->SUPER::clear(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::clear');
        $self->SUPER::clear();
}


sub equals {
    my ($self, $obj) = @_;
    return $self->SUPER::equals(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::equals');
        return $self->SUPER::equals($obj);
}


sub hashCode {
    my ($self) = @_;
    return $self->SUPER::hashCode(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::hashCode');
        return $self->SUPER::hashCode();
}


sub toString {
    my ($self) = @_;
    return $self->SUPER::toString(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toString');
        return $self->SUPER::toString();
}


sub removeRange {
    my ($self, $fromIndex, $toIndex) = @_;
    return $self->SUPER::removeRange(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::removeRange');
        $self->SUPER::removeRange($fromIndex, $toIndex);
}

use java::lang::Object ();
use java::util::Vector ();
# use jsinterop::annotations::JsType ();

1;

