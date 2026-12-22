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
package org::allbinary::data::tables::user::quoterequest::QuoteRequestEntityInterface;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::data::tables::BasicDataTableInterface';



# throws Exception
sub get {
    my ($self, $userName, $id) = @_;
    return $self->SUPER::get(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::get');
    die "abstract method get";
}


sub getIds {
    my ($self, $userName) = @_;
    return $self->SUPER::getIds(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getIds');
    die "abstract method getIds";
}


sub deleteWhere {
    my ($self, $key, $value) = @_;
    return $self->SUPER::deleteWhere(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::deleteWhere');
    die "abstract method deleteWhere";
}


sub insert {
    my ($self, $values) = @_;
    return $self->SUPER::insert(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::util::BasicArrayList'))) && __PACKAGE__->can('SUPER::insert');
    die "abstract method insert";
}


sub update {
    my ($self, $userName, $updatedValues) = @_;
    return $self->SUPER::update(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::update');
    die "abstract method update";
}

use java::util::HashMap ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::business::user::quoterequest::QuoteRequest ();
use org::allbinary::data::tables::BasicDataTableInterface ();

1;

