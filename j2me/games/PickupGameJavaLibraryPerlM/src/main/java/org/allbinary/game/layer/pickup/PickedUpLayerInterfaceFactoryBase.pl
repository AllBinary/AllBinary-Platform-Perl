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

package org::allbinary::game::layer::pickup::PickedUpLayerInterfaceFactoryBase;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::game::layer::pickup::PickedUpLayerInterfaceFactoryInterface';

tie our $NULL_PICKED_UP_LAYER_FACTORY_BASE, 'java::lang::LazyStatic', sub { 'org::allbinary::game::layer::pickup::PickedUpLayerInterfaceFactoryBase'->new() };

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


sub getIconLayer {
    my ($self) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub getAnimationInterface {
    my ($self) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub getPickedUpLayerType {
    my ($self) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::animation::Animation ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();
use org::allbinary::game::layer::pickup::PickedUpLayerInterfaceFactoryInterface ();

1;

