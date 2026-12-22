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

# Java interface
package org::allbinary::data::tables::workflow::WorkFlowEntityInterface;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::data::tables::BasicDataTableInterface';



sub get_j1 {
    my ($self, $storeName) = @_;
    die "abstract method get";
}


# throws Exception, LicensingException
sub get_j2 {
    my ($self, $name, $storeName) = @_;
    die "abstract method get";
}

sub get {
    my ($invocant, @arguments) = @_;
    return get_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return get_j2($invocant, @arguments) if scalar(@arguments) == 2;
    return $invocant->SUPER::get(@arguments) if __PACKAGE__->can('SUPER::get');
    die "No method get takes " . scalar(@arguments) . " arguments";
}


sub delete {
    my ($self, $name, $storeName) = @_;
    return $self->SUPER::delete(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::delete');
    die "abstract method delete";
}


sub insert {
    my ($self, $values) = @_;
    return $self->SUPER::insert(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::util::BasicArrayList'))) && __PACKAGE__->can('SUPER::insert');
    die "abstract method insert";
}


sub update {
    my ($self, $updatedValues) = @_;
    return $self->SUPER::update(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::update');
    die "abstract method update";
}

use java::util::HashMap ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
use org::allbinary::data::tables::BasicDataTableInterface ();
# lazy: use org::allbinary::logic::control::workflow::WorkFlowInterface ();
# lazy: use org::allbinary::logic::system::security::licensing::LicensingException ();

1;

