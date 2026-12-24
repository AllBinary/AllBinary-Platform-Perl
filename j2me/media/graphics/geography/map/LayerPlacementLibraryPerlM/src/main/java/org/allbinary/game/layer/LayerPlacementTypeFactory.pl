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

package org::allbinary::game::layer::LayerPlacementTypeFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::game::layer::LayerPlacementTypeFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{MAP} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::LayerPlacementType'} // java::lang::Object::jload('org::allbinary::game::layer::LayerPlacementType'))->new(2147483647);
    $self->{LEFT} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::LayerPlacementType'} // java::lang::Object::jload('org::allbinary::game::layer::LayerPlacementType'))->new(($java::lang::Object::jloaded{'org::allbinary::direction::DirectionFactory'} // java::lang::Object::jload('org::allbinary::direction::DirectionFactory'))->getInstance()->{LEFT}->getValue());
    $self->{DOWN} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::LayerPlacementType'} // java::lang::Object::jload('org::allbinary::game::layer::LayerPlacementType'))->new(($java::lang::Object::jloaded{'org::allbinary::direction::DirectionFactory'} // java::lang::Object::jload('org::allbinary::direction::DirectionFactory'))->getInstance()->{DOWN}->getValue());
    $self->{UP} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::LayerPlacementType'} // java::lang::Object::jload('org::allbinary::game::layer::LayerPlacementType'))->new(($java::lang::Object::jloaded{'org::allbinary::direction::DirectionFactory'} // java::lang::Object::jload('org::allbinary::direction::DirectionFactory'))->getInstance()->{UP}->getValue());
    $self->{RIGHT} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::LayerPlacementType'} // java::lang::Object::jload('org::allbinary::game::layer::LayerPlacementType'))->new(($java::lang::Object::jloaded{'org::allbinary::direction::DirectionFactory'} // java::lang::Object::jload('org::allbinary::direction::DirectionFactory'))->getInstance()->{RIGHT}->getValue());
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::layer::LayerPlacementTypeFactory::instance;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::direction::DirectionFactory ();
# lazy: use org::allbinary::game::layer::LayerPlacementType ();

1;

