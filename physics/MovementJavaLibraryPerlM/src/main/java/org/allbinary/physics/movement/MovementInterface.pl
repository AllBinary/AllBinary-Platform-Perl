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
package org::allbinary::physics::movement::MovementInterface;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';



sub init {
    my ($self, $speedBasicDecimal, $angle, $otherAngle) = @_;
    die "abstract method init";
}


# throws Exception
sub process {
    my ($self, $layer) = @_;
    die "abstract method process";
}


sub stop {
    my ($self) = @_;
    die "abstract method stop";
}

# lazy: use org::allbinary::game::layer::AllBinaryGameLayer ();
# lazy: use org::allbinary::logic::math::BasicDecimal ();

1;

