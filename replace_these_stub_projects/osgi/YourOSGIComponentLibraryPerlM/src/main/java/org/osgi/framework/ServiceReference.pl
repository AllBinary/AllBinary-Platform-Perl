# Generated Code Do Not Modify

# Java interface
package org::osgi::framework::ServiceReference;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';



sub getProperty {
    my ($self, $key) = @_;
    return $self->SUPER::getProperty(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getProperty');
    die "abstract method getProperty";
}


sub getPropertyKeys {
    my ($self) = @_;
    return $self->SUPER::getPropertyKeys(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getPropertyKeys');
    die "abstract method getPropertyKeys";
}


1;

