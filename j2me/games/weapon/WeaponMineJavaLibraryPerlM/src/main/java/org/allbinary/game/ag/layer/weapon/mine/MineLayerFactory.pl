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

package org::allbinary::game::ag::layer::weapon::mine::MineLayerFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::layer::AllBinaryLayerFactoryInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{viewPositionFactoryInterface} = undef unless exists $self->{viewPositionFactoryInterface};
}


sub new {
    my ($class, $viewPositionFactoryInterface) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{viewPositionFactoryInterface} = $viewPositionFactoryInterface;
    return $self;
}


# throws Exception
sub getInstance {
    my ($self) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::game::ag::layer::weapon::mine::MineLayer'} // java::lang::Object::jload('org::allbinary::game::ag::layer::weapon::mine::MineLayer'))->new($self->{viewPositionFactoryInterface}->getInstance());
}

use java::lang::Object ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();
use org::allbinary::layer::AllBinaryLayerFactoryInterface ();
# lazy: use org::allbinary::view::ViewPositionFactoryInterface ();
# lazy: use org::allbinary::game::ag::layer::weapon::mine::MineLayer ();

1;

