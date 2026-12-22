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
package org::allbinary::business::advertisement::product::AdvertisementProductInterface;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';



sub getType {
    my ($self) = @_;
    die "abstract method getType";
}


sub getLink {
    my ($self) = @_;
    die "abstract method getLink";
}


sub getNumber {
    my ($self) = @_;
    die "abstract method getNumber";
}


sub getTwoDimensionalConstraint {
    my ($self) = @_;
    die "abstract method getTwoDimensionalConstraint";
}

# lazy: use org::allbinary::logic::control::contraints::size::TwoDimensionalConstraintInterface ();

1;

