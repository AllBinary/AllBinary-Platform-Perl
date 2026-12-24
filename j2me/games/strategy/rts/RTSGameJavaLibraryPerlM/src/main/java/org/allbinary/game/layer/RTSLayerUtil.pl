# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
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

package org::allbinary::game::layer::RTSLayerUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::game::layer::RTSLayerUtil'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{groupCommonFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::identification::GroupCommonFactory'} // java::lang::Object::jload('org::allbinary::game::identification::GroupCommonFactory'))->getInstance();
    $self->{MAX_RELOAD_TIME} = do { use integer; 2147483647 / 100000 };
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::layer::RTSLayerUtil::instance;
}


sub createWeaponProperties {
    my ($self, $weaponProperties, $currentLevel, $lastLevel) = @_;
        my $reloadTime = $weaponProperties->getReloadTime();
        if ($lastLevel > $currentLevel) {
            $reloadTime = do { use integer; $reloadTime + 50 };
        } elsif ($lastLevel < $currentLevel) {
            $reloadTime = do { use integer; $reloadTime - 50 };
        }
        my $newWeaponProperties = ($java::lang::Object::jloaded{'org::allbinary::game::combat::weapon::WeaponProperties'} // java::lang::Object::jload('org::allbinary::game::combat::weapon::WeaponProperties'))->new($reloadTime, $weaponProperties->getTargetingTime(), $weaponProperties->getSpeed()->getUnscaled(), ((((((((int($weaponProperties->getDamage() / $lastLevel)) & 4294967295) ^ 2147483648) - 2147483648) * $currentLevel) & 4294967295) ^ 2147483648) - 2147483648), $weaponProperties->getDissipation());
        return $newWeaponProperties;
}


sub downgrade {
    my ($self, $rtsLayer) = @_;
        $rtsLayer->setLevel((((($rtsLayer->getLevel() - 1) & 4294967295) ^ 2147483648) - 2147483648));
        my $partInterfaceArray = $rtsLayer->getPartInterfaceArray();
        my $size = scalar(@{$partInterfaceArray});
        my $partInterface = undef;
        for (my $index = $size; (--$index < -2147483648 ? ($index = 2147483647) : $index) >= 0; ) {
            $partInterface = $partInterfaceArray->[$index];
            $partInterface->setWeaponProperties($self->createWeaponProperties($partInterface->getWeaponProperties(), $rtsLayer->getLevel(), (((($rtsLayer->getLevel() + 1) & 4294967295) ^ 2147483648) - 2147483648)));
        }
        $rtsLayer->select();
}


sub upgrade {
    my ($self, $rtsLayer) = @_;
        $rtsLayer->setLevel((((($rtsLayer->getLevel() + 1) & 4294967295) ^ 2147483648) - 2147483648));
        my $partInterfaceArray = $rtsLayer->getPartInterfaceArray();
        my $size = scalar(@{$partInterfaceArray});
        my $partInterface = undef;
        for (my $index = $size; (--$index < -2147483648 ? ($index = 2147483647) : $index) >= 0; ) {
            $partInterface = $partInterfaceArray->[$index];
            $partInterface->setWeaponProperties($self->createWeaponProperties($partInterface->getWeaponProperties(), $rtsLayer->getLevel(), (((($rtsLayer->getLevel() - 1) & 4294967295) ^ 2147483648) - 2147483648)));
        }
        $rtsLayer->select();
}


sub getCostExponential {
    my ($self, $cost) = @_;
        return (do { use integer; (do { use integer; do { use integer; $cost * $cost } * $cost }) / (do { use integer; $cost * 1000 }) });
}


sub getWeaponPropertiesCost {
    my ($self, $weaponProperties) = @_;
        my $cost = (do { use integer; (((($weaponProperties->getDamage() + $weaponProperties->getRange()) & 4294967295) ^ 2147483648) - 2147483648) + (do { use integer; (do { use integer; $self->{MAX_RELOAD_TIME} / $weaponProperties->getReloadTime() }) >> ((1) & 63) }) });
        $cost = $self->getCostExponential($cost);
        return (((($cost) & 4294967295) ^ 2147483648) - 2147483648);
}


sub getCost {
    my ($self, $rtsLayer) = @_;
        my $total = 0;
        my $partInterfaceArray = $rtsLayer->getPartInterfaceArray();
        my $size = scalar(@{$partInterfaceArray});
        my $partInterface = undef;
        my $weaponProperties = undef;
        for (my $index = (((($size - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
            $partInterface = $partInterfaceArray->[$index];
            $weaponProperties = $partInterface->getWeaponProperties();
            $total = (((($total + ($self->getWeaponPropertiesCost($weaponProperties))) & 4294967295) ^ 2147483648) - 2147483648);
        }
        return $total;
}


sub getDowngradeCost {
    my ($self, $rtsLayer) = @_;
        my $partInterfaceArray = $rtsLayer->getPartInterfaceArray();
        my $size = scalar(@{$partInterfaceArray});
        my $downgradeCost = 0;
        my $partInterface = undef;
        my $weaponProperties = undef;
        my $downgradeWeaponCost = 0;
        my $currentWeaponCost = 0;
        for (my $index = (((($size - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
            $partInterface = $partInterfaceArray->[$index];
            $weaponProperties = $partInterface->getWeaponProperties();
            $downgradeWeaponCost = $self->getWeaponPropertiesCost($self->createWeaponProperties($weaponProperties, (((($rtsLayer->getLevel() - 1) & 4294967295) ^ 2147483648) - 2147483648), $rtsLayer->getLevel()));
            $currentWeaponCost = $self->getWeaponPropertiesCost($weaponProperties);
            $downgradeCost = (((($downgradeCost + (((((($currentWeaponCost - $downgradeWeaponCost) & 4294967295) ^ 2147483648) - 2147483648)))) & 4294967295) ^ 2147483648) - 2147483648);
        }
        $downgradeCost = int((((($downgradeCost * 9) & 4294967295) ^ 2147483648) - 2147483648) / 10);
        $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append("Total Cost: ")->appendint($downgradeCost)), $self, "getDowngradeCost");
        return $downgradeCost;
}


sub getUpgradeCost {
    my ($self, $rtsLayer) = @_;
        my $upgradeCost = 0;
        my $partInterfaceArray = $rtsLayer->getPartInterfaceArray();
        my $size = scalar(@{$partInterfaceArray});
        my $partInterface = undef;
        my $weaponProperties = undef;
        my $upgradedWeaponCost = 0;
        my $currentWeaponCost = 0;
        for (my $index = (((($size - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
            $partInterface = $partInterfaceArray->[$index];
            $weaponProperties = $partInterface->getWeaponProperties();
            $upgradedWeaponCost = $self->getWeaponPropertiesCost($self->createWeaponProperties($weaponProperties, (((($rtsLayer->getLevel() + 1) & 4294967295) ^ 2147483648) - 2147483648), $rtsLayer->getLevel()));
            $currentWeaponCost = $self->getWeaponPropertiesCost($weaponProperties);
            $upgradeCost = (((($upgradeCost + (((((($upgradedWeaponCost - $currentWeaponCost) & 4294967295) ^ 2147483648) - 2147483648)))) & 4294967295) ^ 2147483648) - 2147483648);
        }
        $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append("Total Cost: ")->appendint($upgradeCost)), $self, "getUpgradeCost");
        return $upgradeCost;
}


# throws Exception
sub destroyAndClear {
    my ($self, $list) = @_;
        my $rtsLayer = undef;
        for (my $index = (((($list->size() - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
            $rtsLayer = $list->get($index);
            $rtsLayer->setDestroyed(1);
        }
        $list->clear();
}


sub createFakeRTSLayerHashtable {
    my ($self, $baseRaceTrackGeographicMap) = @_;
        my $hashtable = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashtable();
        my $layerManager = ($java::lang::Object::jloaded{'org::allbinary::game::layer::FakeLayerManager'} // java::lang::Object::jload('org::allbinary::game::layer::FakeLayerManager'))->new(($org::allbinary::game::GameInfo::NONE // java::lang::Object::jstatic('org::allbinary::game::GameInfo', 'NONE')));
        $layerManager->setGeographicMapInterface([$baseRaceTrackGeographicMap]);
        $hashtable->put(($org::allbinary::game::layer::AllBinaryGameLayerManager::ID // java::lang::Object::jstatic('org::allbinary::game::layer::AllBinaryGameLayerManager', 'ID')), $layerManager);
        $hashtable->put(($java::lang::Object::jloaded{'org::allbinary::direction::DirectionFactory'} // java::lang::Object::jload('org::allbinary::direction::DirectionFactory'))->getInstance()->{NAME}, ($java::lang::Object::jloaded{'org::allbinary::direction::DirectionFactory'} // java::lang::Object::jload('org::allbinary::direction::DirectionFactory'))->getInstance()->{LEFT});
        $hashtable->put($self->{groupCommonFactory}->{ID}, ($java::lang::Object::jloaded{'org::allbinary::game::identification::BasicGroupFactory'} // java::lang::Object::jload('org::allbinary::game::identification::BasicGroupFactory'))->getInstance()->{NONE_ARRAY});
        return $hashtable;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::game::identification::GroupCommonFactory ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::direction::DirectionFactory ();
use org::allbinary::game::GameInfo ();
# lazy: use org::allbinary::game::combat::weapon::WeaponProperties ();
# lazy: use org::allbinary::game::identification::BasicGroupFactory ();
# lazy: use org::allbinary::game::part::PartInterface ();
# lazy: use org::allbinary::game::part::weapon::BasicWeaponPart ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::media::graphics::geography::map::BasicGeographicMap ();
# lazy: use org::allbinary::media::graphics::geography::map::racetrack::BaseRaceTrackGeographicMap ();
# lazy: use org::allbinary::util::ABHashtable ();
# lazy: use org::allbinary::game::layer::FakeLayerManager ();
use org::allbinary::game::layer::AllBinaryGameLayerManager ();

1;

