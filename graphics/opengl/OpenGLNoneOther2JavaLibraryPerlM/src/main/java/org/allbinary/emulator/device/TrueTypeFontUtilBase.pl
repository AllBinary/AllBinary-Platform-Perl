# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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

package org::allbinary::emulator::device::TrueTypeFontUtilBase;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';



sub new {
    my ($class, $scale) = @_;
    my $self = bless({}, $class);
    return $self;
}


sub getAsTextureSize {
    my ($self, $textureSize) = @_;
        return unpack('l', pack('L', (-1) & 0xffffffff));
}


sub getCellSize {
    my ($self, $cellSize) = @_;
        return unpack('l', pack('L', (-1) & 0xffffffff));
}

use java::lang::Object ();

1;

