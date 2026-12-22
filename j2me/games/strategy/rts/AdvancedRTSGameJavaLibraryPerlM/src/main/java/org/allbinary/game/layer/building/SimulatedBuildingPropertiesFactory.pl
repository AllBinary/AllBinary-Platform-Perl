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

package org::allbinary::game::layer::building::SimulatedBuildingPropertiesFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::layer::building::BuildingPropertiesFactory';

tie our $instanceC, 'java::lang::LazyStatic', sub { 'org::allbinary::game::layer::building::SimulatedBuildingPropertiesFactory'->new() };

sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::layer::building::SimulatedBuildingPropertiesFactory::instanceC;
}


sub getEfficiencyPerLevel {
    my ($self, $buildingLayer) = @_;
    return $self->SUPER::getEfficiencyPerLevel(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getEfficiencyPerLevel');
        return 0;
}


sub getDamageFloaters {
    my ($self, $buildingLayer) = @_;
    return $self->SUPER::getDamageFloaters(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getDamageFloaters');
        my $damageFloaters = ($java::lang::Object::jloaded{'org::allbinary::game::combat::damage::DamageFloaters'} // java::lang::Object::jload('org::allbinary::game::combat::damage::DamageFloaters'))->getInstance();
        $self->{damageFloatersPaintableInterface} = $damageFloaters;
        return $damageFloaters;
}


# throws Exception
sub getHealthBar {
    my ($self, $buildingLayer) = @_;
    return $self->SUPER::getHealthBar(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getHealthBar');
        return ($java::lang::Object::jloaded{'org::allbinary::graphics::paint::NullPaintable'} // java::lang::Object::jload('org::allbinary::graphics::paint::NullPaintable'))->getInstance();
}


sub getHashtable {
    my ($self) = @_;
    return $self->SUPER::getHashtable(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getHashtable');
        return ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->{NULL_TABLE};
}


sub getTrackingEvent {
    my ($self, $buildingLayer) = @_;
    return $self->SUPER::getTrackingEvent(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getTrackingEvent');
        return ($java::lang::Object::jloaded{'org::allbinary::game::tracking::TrackingEvent'} // java::lang::Object::jload('org::allbinary::game::tracking::TrackingEvent'))->new(($java::lang::Object::jloaded{'org::allbinary::game::tracking::TrackingEventHandler'} // java::lang::Object::jload('org::allbinary::game::tracking::TrackingEventHandler'))->getInstance());
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::game::combat::damage::DamageFloaters ();
# lazy: use org::allbinary::game::tracking::TrackingEvent ();
# lazy: use org::allbinary::game::tracking::TrackingEventHandler ();
# lazy: use org::allbinary::graphics::paint::NullPaintable ();
# lazy: use org::allbinary::graphics::paint::Paintable ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::util::ABHashtable ();
use org::allbinary::game::layer::building::BuildingPropertiesFactory ();

1;

