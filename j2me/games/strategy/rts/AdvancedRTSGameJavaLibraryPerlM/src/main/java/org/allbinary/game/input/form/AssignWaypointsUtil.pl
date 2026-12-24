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

package org::allbinary::game::input::form::AssignWaypointsUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::game::input::form::AssignWaypointsUtil'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{WAYPOINT_EVENT} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::RTSLayerEvent'} // java::lang::Object::jload('org::allbinary::game::layer::RTSLayerEvent'))->new(($org::allbinary::game::layer::NullPathFindingLayer::NULL_PATH_FINDING_LAYER // java::lang::Object::jstatic('org::allbinary::game::layer::NullPathFindingLayer', 'NULL_PATH_FINDING_LAYER')));
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::input::form::AssignWaypointsUtil::instance;
}


sub set {
    my ($self, $unitLayer, $ownerAdvancedRTSGameLayer) = @_;
        try {
            my $list = $ownerAdvancedRTSGameLayer->getWaypointBehavior()->getOwnedWaypointList();
            my $unitWaypointBehavior = $unitLayer->getWaypointBehavior();
            for (my $index = (((($list->size() - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
                my $ownedWaypointLayer = $list->get($index);
                $self->{WAYPOINT_EVENT}->setRtsLayer($ownedWaypointLayer);
                $unitWaypointBehavior->onWaypointEvent($self->{WAYPOINT_EVENT});
            }
            my $waypointLayer = ($java::lang::Object::jloaded{'org::allbinary::game::input::form::PrimaryWaypointHelper'} // java::lang::Object::jload('org::allbinary::game::input::form::PrimaryWaypointHelper'))->getInstance()->getWaypointLayer();
            if (!java::lang::Object::jsame($waypointLayer, ($org::allbinary::game::layer::NullPathFindingLayer::NULL_PATH_FINDING_LAYER // java::lang::Object::jstatic('org::allbinary::game::layer::NullPathFindingLayer', 'NULL_PATH_FINDING_LAYER')))
            ) {
                $self->{WAYPOINT_EVENT}->setRtsLayer($waypointLayer);
                $unitWaypointBehavior->onWaypointEvent($self->{WAYPOINT_EVENT});
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            $self->{logUtil}->put($commonStrings->{EXCEPTION}, $self, "set", $e);
            } else { die $jexception; }}
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::game::layer::AdvancedRTSGameLayer ();
use org::allbinary::game::layer::NullPathFindingLayer ();
# lazy: use org::allbinary::game::layer::PathFindingLayerInterface ();
# lazy: use org::allbinary::game::layer::RTSLayer ();
# lazy: use org::allbinary::game::layer::RTSLayerEvent ();
# lazy: use org::allbinary::game::layer::unit::UnitLayer ();
# lazy: use org::allbinary::game::layer::unit::UnitWaypointBehavior ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::game::input::form::PrimaryWaypointHelper ();

1;

