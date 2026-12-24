# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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

package org::allbinary::game::layer::geological::resources::GeologicalResource;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{total} = 0 unless exists $self->{total};
    $self->{initTotal} = 0 unless exists $self->{initTotal};
}


sub new {
    my ($class, $initTotal) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{initTotal} = $initTotal;
        $self->init();
    return $self;
}


sub init {
    my ($self) = @_;
        $self->setTotal($self->{initTotal});
}


sub add {
    my ($self, $value) = @_;
        my $max = 2147483647;
        if ((((($self->getTotal() + $value) & 4294967295) ^ 2147483648) - 2147483648) > $max) {
            $self->setTotal($max);
        } else {
            $self->setTotal((((($self->getTotal() + $value) & 4294967295) ^ 2147483648) - 2147483648));
        }
}


sub remove {
    my ($self, $value) = @_;
        if ((((($self->getTotal() - $value) & 4294967295) ^ 2147483648) - 2147483648) < 0) {
            $self->setTotal(0);
        } else {
            $self->setTotal((((($self->getTotal() - $value) & 4294967295) ^ 2147483648) - 2147483648));
        }
}


sub getTotal {
    my ($self) = @_;
        return $self->{total};
}


sub setTotal {
    my ($self, $total) = @_;
        $self->{total} = $total;
}

use java::lang::Object ();

1;

