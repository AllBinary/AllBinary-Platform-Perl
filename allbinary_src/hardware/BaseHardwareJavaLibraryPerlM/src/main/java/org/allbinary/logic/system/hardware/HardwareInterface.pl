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
package org::allbinary::logic::system::hardware::HardwareInterface;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';



sub getComponent {
    my ($self, $index) = @_;
    die "abstract method getComponent";
}


sub toString {
    my ($self) = @_;
    die "abstract method toString";
}


sub compareTo {
    my ($self, $hardwareInterface) = @_;
    die "abstract method compareTo";
}


sub difference {
    my ($self, $hardwareInterface) = @_;
    die "abstract method difference";
}

# lazy: use org::allbinary::logic::system::hardware::components::interfaces::HardwareComponentInterface ();
# lazy: use org::allbinary::util::ABHashtable ();

1;

