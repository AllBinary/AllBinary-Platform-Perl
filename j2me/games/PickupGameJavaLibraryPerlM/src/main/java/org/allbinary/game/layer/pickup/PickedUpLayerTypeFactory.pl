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

package org::allbinary::game::layer::pickup::PickedUpLayerTypeFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::game::layer::pickup::PickedUpLayerTypeFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{NONE} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::pickup::PickedUpLayerType'} // java::lang::Object::jload('org::allbinary::game::layer::pickup::PickedUpLayerType'))->new(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{NULL_STRING});
    $self->{BEAM} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::pickup::PickedUpLayerType'} // java::lang::Object::jload('org::allbinary::game::layer::pickup::PickedUpLayerType'))->new("BEAM");
    $self->{MINE} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::pickup::PickedUpLayerType'} // java::lang::Object::jload('org::allbinary::game::layer::pickup::PickedUpLayerType'))->new("MINE");
    $self->{PROJECTILE} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::pickup::PickedUpLayerType'} // java::lang::Object::jload('org::allbinary::game::layer::pickup::PickedUpLayerType'))->new("PROJECTILE");
    $self->{ENHANCEMENT} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::pickup::PickedUpLayerType'} // java::lang::Object::jload('org::allbinary::game::layer::pickup::PickedUpLayerType'))->new("Enhancement");
    $self->{MORPH} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::pickup::PickedUpLayerType'} // java::lang::Object::jload('org::allbinary::game::layer::pickup::PickedUpLayerType'))->new("Morph");
    $self->{PART} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::pickup::PickedUpLayerType'} // java::lang::Object::jload('org::allbinary::game::layer::pickup::PickedUpLayerType'))->new("Part");
    $self->{HEAL} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::pickup::PickedUpLayerType'} // java::lang::Object::jload('org::allbinary::game::layer::pickup::PickedUpLayerType'))->new("Heal");
    $self->{LIFE} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::pickup::PickedUpLayerType'} // java::lang::Object::jload('org::allbinary::game::layer::pickup::PickedUpLayerType'))->new("Life");
    $self->{POINTS} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::pickup::PickedUpLayerType'} // java::lang::Object::jload('org::allbinary::game::layer::pickup::PickedUpLayerType'))->new("Points");
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::layer::pickup::PickedUpLayerTypeFactory::instance;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::game::layer::pickup::PickedUpLayerType ();

1;

