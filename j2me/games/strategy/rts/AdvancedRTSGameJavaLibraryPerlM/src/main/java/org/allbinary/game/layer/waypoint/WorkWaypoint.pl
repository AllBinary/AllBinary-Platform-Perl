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

package org::allbinary::game::layer::waypoint::WorkWaypoint;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::layer::waypoint::Waypoint';

tie our $ID, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::math::SmallIntegerSingletonFactory'} // java::lang::Object::jload('org::allbinary::logic::math::SmallIntegerSingletonFactory'))->getInstance()->getAt(25) };


sub new {
    my ($class, $ownerLayer) = @_;
    my $self = $class->SUPER::new($ownerLayer, ($java::lang::Object::jloaded{'org::allbinary::media::audio::WorkSound'} // java::lang::Object::jload('org::allbinary::media::audio::WorkSound'))->getInstance());
        # super(...) made $self above
    return $self;
}


# throws Exception
sub visit_jsig_UnitLayer {
    my ($self, $unitLayer) = @_;
    return $self->SUPER::visit(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::unit::UnitLayer'))) && __PACKAGE__->can('SUPER::visit');
        if (!java::lang::Object::jsame(do { my $jc = $unitLayer->getGroupInterface()->[0]; $jc }, $self->{ownerLayer}->getGroupInterface()->[0])
            ) {
            return;
        }
        my $size = $self->getConnectedWaypointList()->size();
        if ($size > 0) {
            my $occupyList = $self->{ownerLayer}->getGeographicMapCellPositionArea()->getOccupyingGeographicMapCellPositionList();
            my $outOfResources = 1;
            my $geologicalGeographicMapCellPosition = undef;
            my $geologicalResource = undef;
            for (my $index = $occupyList->size(); (--$index < -2147483648 ? ($index = 2147483647) : $index) >= 0; ) {
                $geologicalGeographicMapCellPosition = $occupyList->get($index);
                $geologicalResource = $geologicalGeographicMapCellPosition->getGeologicalResource();
                if ($geologicalResource->getTotal() >= 1) {
                    $outOfResources = 0;
                    my $maxResourceLoad = $unitLayer->getMaxResourceLoad();
                    $geologicalResource->remove($maxResourceLoad);
                    $unitLayer->setLoad($maxResourceLoad);
                }
            }
            my $waypointInfoHudPaintable = $self->{ownerLayer}->getHudPaintable();
            if (java::lang::Object::jsame(do { my $jc = $self->{ownerLayer}; $jc }, $waypointInfoHudPaintable->getRtsLayer())
            ) {
                $waypointInfoHudPaintable->updateSelectionInfo();
            }
            if (!($outOfResources)) {
                my $unitWaypointBehavior = $unitLayer->getWaypointBehavior();
                my $rtsLayer = undef;
                while ($self->getConnectedWaypointList()->size() > 0) {
                    $rtsLayer = $self->getConnectedWaypointList()->get(0);
                    if ($rtsLayer->isDestroyed()) {
                        $self->getConnectedWaypointList()->remove($rtsLayer);
                    } else {
                        $unitWaypointBehavior->insertWaypoint(0, $rtsLayer);
                        last;
                    }
                }
            }
        }
}

sub visit {
return $_[0]->visit_jsig_UnitLayer(@_[1..$#_]) if @_ == 2 && (!defined($_[1]) || UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::unit::UnitLayer'));
return $_[0]->SUPER::visit(@_[1..$#_]) if @_ == 2 && (!defined($_[1]) || UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::PathFindingLayerInterface'));
    return $_[0]->SUPER::visit(@_[1..$#_]) if @_ != 2 && __PACKAGE__->can('SUPER::visit');
    return $_[0]->visit_jsig_UnitLayer(@_[1..$#_]);
}


sub getType {
    my ($self) = @_;
    return $self->SUPER::getType(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getType');
        return 2;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::game::layer::PathFindingLayerInterface ();
# lazy: use org::allbinary::game::layer::RTSLayer ();
# lazy: use org::allbinary::game::layer::geological::resources::GeologicalGeographicMapCellPosition ();
# lazy: use org::allbinary::game::layer::geological::resources::GeologicalResource ();
# lazy: use org::allbinary::game::layer::unit::UnitLayer ();
# lazy: use org::allbinary::game::layer::unit::UnitWaypointBehavior ();
# lazy: use org::allbinary::media::audio::WorkSound ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::logic::math::SmallIntegerSingletonFactory ();
use org::allbinary::game::layer::waypoint::Waypoint ();

1;

