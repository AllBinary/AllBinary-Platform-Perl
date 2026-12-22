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

package org::allbinary::game::layer::PathAnimation;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::animation::Animation';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{linePathAnimation} = undef unless exists $self->{linePathAnimation};
    $self->{pathFindingLayer} = undef unless exists $self->{pathFindingLayer};
    $self->{allBinaryGameLayerManagerP} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::AllBinaryGameLayerManager'} // java::lang::Object::jload('org::allbinary::game::layer::AllBinaryGameLayerManager'))->getNullInstance();
    $self->{startColor} = ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{RED};
    $self->{middleColor} = ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{BLUE};
    $self->{endColor} = ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{GREEN};
}


sub new {
    my ($class, $pathFindingLayer, $linePathAnimation) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{pathFindingLayer} = $pathFindingLayer;
        $self->{linePathAnimation} = $linePathAnimation;
    return $self;
}


# throws Exception
sub setAllBinaryGameLayerManager {
    my ($self, $allBinaryGameLayerManager) = @_;
    return $self->SUPER::setAllBinaryGameLayerManager(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setAllBinaryGameLayerManager');
        $self->{allBinaryGameLayerManagerP} = $allBinaryGameLayerManager;
}


# throws Exception
sub nextFrame {
    my ($self) = @_;
    return $self->SUPER::nextFrame(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::nextFrame');
}


sub paintXY {
    my ($self, $graphics, $x, $y) = @_;
    return $self->SUPER::paintXY(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::paintXY');
        try {
            my $waypointBehaviorBase = $self->{pathFindingLayer}->getWaypointBehavior();
            if (defined($waypointBehaviorBase)) {
                my $geographicMapCellHistory = $waypointBehaviorBase->getCurrentGeographicMapCellHistory();
                my $list = $geographicMapCellHistory->getTracked();
                my $size = $list->size();
                if ($size > 0) {
                    my $geographicMapCompositeInterface = $self->{allBinaryGameLayerManagerP};
                    my $geographicMapInterface = $geographicMapCompositeInterface->getGeographicMapInterface()->[0];
                    my $tiledLayer = $geographicMapInterface->getAllBinaryTiledLayer();
                    my $geographicMapCellPosition = ($org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'));
                    my $nextPoint = undef;
                    my $point = undef;
                    my $start = (((($size - 2) & 4294967295) ^ 2147483648) - 2147483648);
                    for (my $index = 0; $index < (((($size - 1) & 4294967295) ^ 2147483648) - 2147483648); $index++) {
                        if ($index == $start) {
                            $self->setBasicColorP($self->{startColor});
                            $self->{basicSetColorUtil}->setBasicColorP3($graphics, $self->getBasicColorP(), $self->getColor());
                        } elsif ($geographicMapCellHistory->isVisited($geographicMapCellPosition)) {
                            $self->setBasicColorP($self->{endColor});
                            $self->{basicSetColorUtil}->setBasicColorP3($graphics, $self->getBasicColorP(), $self->getColor());
                        } else {
                            $self->setBasicColorP($self->{middleColor});
                            $self->{basicSetColorUtil}->setBasicColorP3($graphics, $self->getBasicColorP(), $self->getColor());
                        }
                        $geographicMapCellPosition = $list->get($index);
                        $point = $geographicMapCellPosition->getMidPoint();
                        $geographicMapCellPosition = $list->get((((($index + 1) & 4294967295) ^ 2147483648) - 2147483648));
                        $nextPoint = $geographicMapCellPosition->getMidPoint();
                        $self->{linePathAnimation}->paint($graphics, $point, $nextPoint, $tiledLayer);
                    }
                }
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->putF("Cleared Target", $self, ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::CanvasStrings'} // java::lang::Object::jload('org::allbinary::graphics::displayable::CanvasStrings'))->getInstance()->{PAINT});
            } else { die $jexception; }}
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Graphics ();
use org::allbinary::animation::Animation ();
# lazy: use org::allbinary::graphics::GPoint ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::graphics::color::BasicColorFactory ();
# lazy: use org::allbinary::graphics::displayable::CanvasStrings ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::media::graphics::geography::map::BasicGeographicMap ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellHistory ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellPosition ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCompositeInterface ();
use org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::game::layer::AllBinaryGameLayerManager ();

1;

