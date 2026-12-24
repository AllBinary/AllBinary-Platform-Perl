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

package org::allbinary::game::layer::building::BuildingPropertiesFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::game::layer::building::BuildingPropertiesFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{damageFloatersPaintableInterface} = ($java::lang::Object::jloaded{'org::allbinary::graphics::paint::NullPaintable'} // java::lang::Object::jload('org::allbinary::graphics::paint::NullPaintable'))->getInstance();
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::layer::building::BuildingPropertiesFactory::instance;
}


sub getEfficiencyPerLevel {
    my ($self, $buildingLayer) = @_;
        return ((((((((int(10000 / $buildingLayer->getMaxLevel())) & 4294967295) ^ 2147483648) - 2147483648) + do { use integer; 10000 % $buildingLayer->getMaxLevel() }) & 4294967295) ^ 2147483648) - 2147483648);
}


sub getDamageFloaters {
    my ($self, $buildingLayer) = @_;
        my $damageFloaters = ($java::lang::Object::jloaded{'org::allbinary::game::combat::damage::DamageFloaters'} // java::lang::Object::jload('org::allbinary::game::combat::damage::DamageFloaters'))->getInstance();
        if (($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::Features'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::Features'))->getInstance()->isFeature(($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::GameFeatureFactory'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::GameFeatureFactory'))->getInstance()->{DAMAGE_FLOATERS})) {
            $damageFloaters = ($java::lang::Object::jloaded{'org::allbinary::game::combat::damage::PtsDamageFloaters'} // java::lang::Object::jload('org::allbinary::game::combat::damage::PtsDamageFloaters'))->new($buildingLayer);
            $self->{damageFloatersPaintableInterface} = $damageFloaters;
        } else {
            $damageFloaters = ($java::lang::Object::jloaded{'org::allbinary::game::combat::damage::DamageFloaters'} // java::lang::Object::jload('org::allbinary::game::combat::damage::DamageFloaters'))->new();
        }
        return $damageFloaters;
}


# throws Exception
sub getHealthBar {
    my ($self, $buildingLayer) = @_;
        my $healthBar = ($java::lang::Object::jloaded{'org::allbinary::graphics::paint::NullPaintable'} // java::lang::Object::jload('org::allbinary::graphics::paint::NullPaintable'))->getInstance();
        if (($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::Features'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::Features'))->getInstance()->isFeature(($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::GameFeatureFactory'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::GameFeatureFactory'))->getInstance()->{HEALTH_BARS})) {
            $healthBar = ($java::lang::Object::jloaded{'org::allbinary::game::health::HealthBar'} // java::lang::Object::jload('org::allbinary::game::health::HealthBar'))->new($buildingLayer, $buildingLayer->getHealthInterface(), ($java::lang::Object::jloaded{'org::allbinary::game::health::HealthBarTwodAnimation'} // java::lang::Object::jload('org::allbinary::game::health::HealthBarTwodAnimation'))->new($buildingLayer, ($java::lang::Object::jloaded{'org::allbinary::game::graphics::hud::BasicHudFactory'} // java::lang::Object::jload('org::allbinary::game::graphics::hud::BasicHudFactory'))->getInstance()->{BOTTOMLEFT}), -1);
        }
        return $healthBar;
}


sub getHashtable {
    my ($self) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashtable();
}


sub getTrackingEvent {
    my ($self, $buildingLayer) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::game::tracking::TrackingEvent'} // java::lang::Object::jload('org::allbinary::game::tracking::TrackingEvent'))->new($buildingLayer);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::game::combat::damage::DamageFloaters ();
# lazy: use org::allbinary::game::combat::damage::PtsDamageFloaters ();
# lazy: use org::allbinary::game::configuration::feature::Features ();
# lazy: use org::allbinary::game::configuration::feature::GameFeatureFactory ();
# lazy: use org::allbinary::game::graphics::hud::BasicHudFactory ();
# lazy: use org::allbinary::game::health::HealthBar ();
# lazy: use org::allbinary::game::health::HealthBarTwodAnimation ();
# lazy: use org::allbinary::game::tracking::TrackingEvent ();
# lazy: use org::allbinary::graphics::paint::NullPaintable ();
# lazy: use org::allbinary::graphics::paint::Paintable ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::util::ABHashtable ();

1;

