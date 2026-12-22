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

package org::allbinary::game::layer::unit::CollidableUnitBehavior;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::layer::CollidableRTSBehavior';


sub _init_fields {
    my ($self) = @_;
    $self->{layerPartialCellPositionsUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::geographic::map::LayerPartialCellPositionsUtil'} // java::lang::Object::jload('org::allbinary::game::layer::geographic::map::LayerPartialCellPositionsUtil'))->getInstance();
    $self->{simpleSteeringVisitor} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::layer::unit::SimpleSteeringVisitor'->new() };
}


sub new {
    my ($class, $collidable) = @_;
    my $self = $class->SUPER::new($collidable);
    _init_fields($self);
        # super(...) made $self above
    return $self;
}


# throws Exception
sub collideNone {
    my ($self, $ownerLayer, $collidableInterfaceCompositeInterface) = @_;
    return $self->SUPER::collideNone(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::CollidableCompositeLayer')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::layer::CollidableCompositeLayer'))) && __PACKAGE__->can('SUPER::collideNone');
        $self->chase($ownerLayer, $collidableInterfaceCompositeInterface);
        my $rtsLayer = $collidableInterfaceCompositeInterface;
        if ($rtsLayer->getType() == ($java::lang::Object::jloaded{'org::allbinary::game::layer::unit::UnitLayer'} // java::lang::Object::jload('org::allbinary::game::layer::unit::UnitLayer'))->getStaticType()) {
            $self->collideUnit($ownerLayer, $rtsLayer);
        }
}


# throws Exception
sub steer {
    my ($self, $ownerLayer, $collidableInterfaceCompositeInterface) = @_;
    return $self->SUPER::steer(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::CollidableCompositeLayer')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::layer::CollidableCompositeLayer'))) && __PACKAGE__->can('SUPER::steer');
        my $ownerUnitLayer = $ownerLayer;
        my $unitLayer = $collidableInterfaceCompositeInterface;
        my $angleInfo2 = $unitLayer->getRotationAnimationInterface()->getAngleInfoP();
        my $angleInfo = $ownerUnitLayer->getRotationAnimationInterface()->getAngleInfoP();
        my $angle = (((($angleInfo->getAngle() - $angleInfo2->getAngle()) & 4294967295) ^ 2147483648) - 2147483648);
        if ($angle < 90 || $angle > 270) {
            return 1;
        } elsif ($angle >= 90 || $angle <= 270) {
            $ownerUnitLayer->getGameKeyEventList()->add(($java::lang::Object::jloaded{'org::allbinary::game::input::event::GameKeyEventFactory'} // java::lang::Object::jload('org::allbinary::game::input::event::GameKeyEventFactory'))->getInstance()->getInstanceForKey($ownerUnitLayer, ($javax::microedition::lcdui::Canvas::RIGHT // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'RIGHT'))));
            return 0;
        }
        die java::lang::Throwable::jnew('java::lang::Exception', "Error");
}


# throws Exception
sub chase {
    my ($self, $ownerLayer, $collidableInterfaceCompositeInterface) = @_;
    return $self->SUPER::chase(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::CollidableCompositeLayer')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::layer::CollidableCompositeLayer'))) && __PACKAGE__->can('SUPER::chase');
        my $rtsLayer = $collidableInterfaceCompositeInterface;
        if ($rtsLayer->getType() == ($java::lang::Object::jloaded{'org::allbinary::game::layer::unit::UnitLayer'} // java::lang::Object::jload('org::allbinary::game::layer::unit::UnitLayer'))->getStaticType()) {
            if (!($self->{simpleSteeringVisitor}->getList()->contains($collidableInterfaceCompositeInterface))) {
                $self->{simpleSteeringVisitor}->getList()->add($collidableInterfaceCompositeInterface);
            }
            my $ownerUnitLayer = $ownerLayer;
            my $list = $ownerUnitLayer->getUnitWaypointBehavior()->getSteeringVisitorList();
            if (!($list->contains($self->{simpleSteeringVisitor}))) {
                $list->add($self->{simpleSteeringVisitor});
            }
        }
}


# throws Exception
sub collideUnit {
    my ($self, $ownerLayer, $unitLayer) = @_;
    return $self->SUPER::collideUnit(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::CollidableCompositeLayer'))) && __PACKAGE__->can('SUPER::collideUnit');
        my $ownerUnitLayer = $ownerLayer;
        my $partialPositionList = ($java::lang::Object::jloaded{'org::allbinary::game::layer::unit::UnitLayer'} // java::lang::Object::jload('org::allbinary::game::layer::unit::UnitLayer'))->getPartialpositionlist();
        my $geographicMapCompositeInterface = $ownerUnitLayer->{allBinaryGameLayerManagerP};
        my $geographicMapInterface = $geographicMapCompositeInterface->getGeographicMapInterface()->[0];
        my $basicGeographicMap = $geographicMapInterface;
        my $dropCellPositionHistory = ($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::map::drop::DropCellPositionHistory'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::map::drop::DropCellPositionHistory'))->getInstance();
        my $tiledLayerUtil = ($java::lang::Object::jloaded{'org::allbinary::game::layer::TiledLayerUtil'} // java::lang::Object::jload('org::allbinary::game::layer::TiledLayerUtil'))->getInstance();
        my $tiledLayer = $basicGeographicMap->getAllBinaryTiledLayer();
        if ($ownerLayer->getXP() < $unitLayer->getXP() && $ownerLayer->getX2() > $unitLayer->getXP()) {
            my $diff = (((($ownerLayer->getWidth() + 1) & 4294967295) ^ 2147483648) - 2147483648);
            $self->{layerPartialCellPositionsUtil}->getAllDXY($basicGeographicMap, $ownerLayer, ((((-($diff)) & 4294967295) ^ 2147483648) - 2147483648), 0, $partialPositionList);
            if (!($dropCellPositionHistory->anyCellPositionWithDrop($partialPositionList))) {
                my $x = (((($unitLayer->getXP() - $diff) & 4294967295) ^ 2147483648) - 2147483648);
                my $y = $ownerLayer->getYP();
                $x = $tiledLayerUtil->keepOnMapX($tiledLayer, $x, $ownerLayer->getWidth());
                $y = $tiledLayerUtil->keepOnMapY($tiledLayer, $y, $ownerLayer->getHeight());
                $ownerLayer->setPosition($x, $y, $ownerLayer->getZP());
            }
            $self->{layerPartialCellPositionsUtil}->getAllDXY($basicGeographicMap, $unitLayer, $diff, 0, $partialPositionList);
            if (!($dropCellPositionHistory->anyCellPositionWithDrop($partialPositionList))) {
                my $x = (((($unitLayer->getXP() + $diff) & 4294967295) ^ 2147483648) - 2147483648);
                my $y = $unitLayer->getYP();
                $x = $tiledLayerUtil->keepOnMapX($tiledLayer, $x, $unitLayer->getWidth());
                $y = $tiledLayerUtil->keepOnMapY($tiledLayer, $y, $unitLayer->getHeight());
                $unitLayer->setPosition($x, $y, $unitLayer->getZP());
            }
        }
        if ($ownerLayer->getYP() < $unitLayer->getYP() && $ownerLayer->getY2() > $unitLayer->getYP()) {
            my $diff = (((($ownerLayer->getHeight() + 1) & 4294967295) ^ 2147483648) - 2147483648);
            $self->{layerPartialCellPositionsUtil}->getAllDXY($basicGeographicMap, $ownerLayer, 0, ((((-($diff)) & 4294967295) ^ 2147483648) - 2147483648), $partialPositionList);
            if (!($dropCellPositionHistory->anyCellPositionWithDrop($partialPositionList))) {
                my $x = $ownerLayer->getXP();
                my $y = (((($unitLayer->getYP() - $diff) & 4294967295) ^ 2147483648) - 2147483648);
                $x = $tiledLayerUtil->keepOnMapX($tiledLayer, $x, $ownerLayer->getWidth());
                $y = $tiledLayerUtil->keepOnMapY($tiledLayer, $y, $ownerLayer->getHeight());
                $ownerLayer->setPosition($x, $y, $ownerLayer->getZP());
            }
            $self->{layerPartialCellPositionsUtil}->getAllDXY($basicGeographicMap, $unitLayer, 0, $diff, $partialPositionList);
            if (!($dropCellPositionHistory->anyCellPositionWithDrop($partialPositionList))) {
                my $x = $unitLayer->getXP();
                my $y = (((($unitLayer->getYP() + $diff) & 4294967295) ^ 2147483648) - 2147483648);
                $x = $tiledLayerUtil->keepOnMapX($tiledLayer, $x, $unitLayer->getWidth());
                $y = $tiledLayerUtil->keepOnMapY($tiledLayer, $y, $unitLayer->getHeight());
                $unitLayer->setPosition($x, $y, $unitLayer->getZP());
            }
        }
}
{
    package org::allbinary::game::layer::unit::SimpleSteeringVisitor;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layer::SteeringVisitor';
    

    sub new {
        my ($class) = @_;
        my $self = $class->SUPER::new();
        $self->{jouter} = $java::lang::Object::jouter;
        return $self;
    }
    

    sub visit {
        my ($self, $anyType) = @_;
        return $self->SUPER::visit(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::visit');
            my $logUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
            try {
                my $ownerLayer = $anyType;
                if ($self->getList()->size() > 0) {
                    my $allbinaryLayer = $self->getList()->get(0);
                    my $clear = $self->{jouter}->steer($ownerLayer, $allbinaryLayer);
                    if ($clear) {
                        $self->getList()->clear();
                        return ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT};
                    }
                    return ($java::lang::Object::jloaded{'org::allbinary::logic::java::bool::BooleanFactory'} // java::lang::Object::jload('org::allbinary::logic::java::bool::BooleanFactory'))->getInstance()->{TRUE};
                }
                return ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT};
            } catch ($jexception) {
                $jexception = java::lang::Throwable::jwrap($jexception);
                if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
                my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
                $logUtil->put($commonStrings->{EXCEPTION}, $self, "visit", $e);
                return ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT};
                } else { die $jexception; }}
    }
    }


use java::lang::Object ();
use javax::microedition::lcdui::Canvas ();
use org::allbinary::game::layer::SteeringVisitor ();
# lazy: use org::allbinary::game::layer::AdvancedRTSGameLayer ();
# lazy: use org::allbinary::game::layer::CollidableCompositeLayer ();
use org::allbinary::game::layer::CollidableRTSBehavior ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::game::input::event::GameKeyEventFactory ();
# lazy: use org::allbinary::game::layer::AllBinaryTiledLayer ();
# lazy: use org::allbinary::game::layer::TiledLayerUtil ();
# lazy: use org::allbinary::game::layer::geographic::map::LayerPartialCellPositionsUtil ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::java::bool::BooleanFactory ();
# lazy: use org::allbinary::math::AngleInfo ();
# lazy: use org::allbinary::media::graphics::geography::map::BasicGeographicMap ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCompositeInterface ();
# lazy: use org::allbinary::media::graphics::geography::map::drop::DropCellPositionHistory ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::game::layer::unit::UnitLayer ();

1;

