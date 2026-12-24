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

package org::allbinary::game::layer::waypoint::WaypointInfoHudPaintable;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::layer::SelectionHudPaintable';


sub _init_fields {
    my ($self) = @_;
    $self->{keyvalueDrawString} = undef unless exists $self->{keyvalueDrawString};
    $self->{rtsLayerP} = ($org::allbinary::game::layer::NullPathFindingLayer::NULL_PATH_FINDING_LAYER // java::lang::Object::jstatic('org::allbinary::game::layer::NullPathFindingLayer', 'NULL_PATH_FINDING_LAYER'));
    $self->{textLine2Y} = 0 unless exists $self->{textLine2Y};
}


sub new {
    my ($class) = @_;
    @{$java::lang::Object::jpre{$class}}{'textLine2Y'} = (0); my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{keyvalueDrawString} = ($java::lang::Object::jloaded{'org::allbinary::graphics::draw::KeyValueDrawString'} // java::lang::Object::jload('org::allbinary::graphics::draw::KeyValueDrawString'))->new("Owner: ", $self->{textX});
    return $self;
}


sub updateMeasurement {
    my ($self, $graphics) = @_;
    return $self->SUPER::updateMeasurement(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::updateMeasurement');
        $self->SUPER::updateMeasurement($graphics);
        my $font = $graphics->getFont();
        $self->{textLine2Y} = ((((((0 + $self->{y}) + $font->getHeight()) & 4294967295) ^ 2147483648) - 2147483648));
}


sub updateSelectionInfo {
    my ($self) = @_;
    return $self->SUPER::updateSelectionInfo(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::updateSelectionInfo');
        my $rtsLayer = $self->{rtsLayerP};
        $self->setName($rtsLayer->getName());
        $self->setAnimationInterface($rtsLayer->getVerticleBuildAnimationInterface());
        $self->{keyvalueDrawString}->update($rtsLayer->getParentLayer()->getName());
}


sub setRtsLayer {
    my ($self, $rtsLayer) = @_;
    return $self->SUPER::setRtsLayer(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::RTSLayer'))) && __PACKAGE__->can('SUPER::setRtsLayer');
        $self->{rtsLayerP} = $rtsLayer;
}


sub getRtsLayer {
    my ($self) = @_;
    return $self->SUPER::getRtsLayer(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getRtsLayer');
        return $self->{rtsLayerP};
}


sub paint {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
        $self->SUPER::paint($graphics);
        $self->{keyvalueDrawString}->paint($graphics, $self->{textLine2Y});
        $self->getAnimationInterface()->paintXY($graphics, $self->{imageX}, $self->{y});
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Font ();
# lazy: use javax::microedition::lcdui::Graphics ();
use org::allbinary::game::layer::NullPathFindingLayer ();
# lazy: use org::allbinary::game::layer::PathFindingLayerInterface ();
# lazy: use org::allbinary::game::layer::RTSLayer ();
use org::allbinary::game::layer::SelectionHudPaintable ();
# lazy: use org::allbinary::graphics::draw::KeyValueDrawString ();

1;

