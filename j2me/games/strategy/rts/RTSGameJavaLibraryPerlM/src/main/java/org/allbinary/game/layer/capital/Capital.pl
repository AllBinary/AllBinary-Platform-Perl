# 
# AllBinary Open License Version 1 
# Copyright (c) 2002 AllBinary 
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

package org::allbinary::game::layer::capital::Capital;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{value} = 0 unless exists $self->{value};
}


sub new {
    my ($class) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
    return $self;
}


sub getTotalMoney {
    my ($self) = @_;
        return unpack('l', pack('L', ($self->{value}) & 0xffffffff));
}


sub removeMoney {
    my ($self, $points) = @_;
        $self->{value} -= $points;
}


sub addMoney {
    my ($self, $points) = @_;
        $self->{value} += $points;
}

use java::lang::Object ();

1;

