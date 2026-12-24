# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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

package org::allbinary::game::behavior::topview::GeographicMapTopViewGameLayerBehavior2;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::behavior::topview::GeographicMapTopViewLayerBehavior';


sub _init_fields {
    my ($self) = @_;
    $self->{gravityUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::physics::acceleration::GravityUtil'} // java::lang::Object::jload('org::allbinary::game::physics::acceleration::GravityUtil'))->getInstance();
    $self->{geographicMapBehavior} = ($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::map::MultiGeographicMapBehavior'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::map::MultiGeographicMapBehavior'))->new();
    $self->{autoStepBlocks} = 0 unless exists $self->{autoStepBlocks};
    $self->{offsetY} = 0 unless exists $self->{offsetY};
    $self->{previousGeographicMapCellPosition} = ($org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'));
}


sub new {
    my ($class, $maxGravityActionIndex, $autoStepBlocks, $offsetY) = @_;
    @{$java::lang::Object::jpre{$class}}{'autoStepBlocks', 'offsetY'} = (0, 0); my $self = $class->SUPER::new($maxGravityActionIndex);
    _init_fields($self);
        # super(...) made $self above
        $self->{autoStepBlocks} = $autoStepBlocks;
        $self->{offsetY} = $offsetY;
    return $self;
}


# throws Exception
sub gravity {
    my ($self, $velocityProperties, $geographicMapInterfaceArray, $geographicMapCellTypeArray, $geographicMapCellPosition) = @_;
    return $self->SUPER::gravity(@_[1..$#_]) if (@_ != 5 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::physics::velocity::VelocityProperties')) || (defined($_[4]) && !UNIVERSAL::isa($_[4], 'org::allbinary::media::graphics::geography::map::GeographicMapCellPosition'))) && __PACKAGE__->can('SUPER::gravity');
        if (!java::lang::Object::jsame($geographicMapCellPosition, ($org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')))
            ) {
            $self->{geographicMapBehavior}->getCellTypeAt($geographicMapInterfaceArray, $geographicMapCellTypeArray, $geographicMapCellPosition);
            my $hasSolidBlock = $self->hasSolidBlock($geographicMapInterfaceArray, $geographicMapCellTypeArray);
            if (!($hasSolidBlock)) {
                $self->{gravityUtil}->process($velocityProperties, $self->{gravityUtil}->{GAME_GRAVITY_VELOCITY});
                $velocityProperties->limitXYToForwardAndReverseMaxVelocity();
                $self->gravity();
            } else {
            }
        }
}


# throws Exception
sub getPositionTopLeft {
    my ($self, $geographicMapInterfaceArray, $layer, $x, $y) = @_;
    return $self->SUPER::getPositionTopLeft(@_[1..$#_]) if (@_ != 5 || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::layer::AllBinaryLayer'))) && __PACKAGE__->can('SUPER::getPositionTopLeft');
        my $xCellPosition = (((($layer->getXP() + ((((-($x)) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648);
        my $yCellPosition = (((($layer->getYP() + ((((-($y)) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648);
        return $geographicMapInterfaceArray->[0]->getCellPositionAtXYNoThrow($xCellPosition, $yCellPosition);
}


# throws Exception
sub getPositionTopRight {
    my ($self, $geographicMapInterfaceArray, $layer, $x, $y) = @_;
    return $self->SUPER::getPositionTopRight(@_[1..$#_]) if (@_ != 5 || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::layer::AllBinaryLayer'))) && __PACKAGE__->can('SUPER::getPositionTopRight');
        my $xCellPosition = (((($layer->getXP() + ((((-($x)) & 4294967295) ^ 2147483648) - 2147483648) + $layer->getWidth()) & 4294967295) ^ 2147483648) - 2147483648);
        my $yCellPosition = (((($layer->getYP() + ((((-($y)) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648);
        return $geographicMapInterfaceArray->[0]->getCellPositionAtXYNoThrow($xCellPosition, $yCellPosition);
}


# throws Exception
sub getPositionBottomLeft {
    my ($self, $geographicMapInterfaceArray, $layer, $x, $y) = @_;
    return $self->SUPER::getPositionBottomLeft(@_[1..$#_]) if (@_ != 5 || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::layer::AllBinaryLayer'))) && __PACKAGE__->can('SUPER::getPositionBottomLeft');
        my $xCellPosition = (((($layer->getXP() + ((((-($x)) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648);
        my $yCellPosition = (((($layer->getYP() + ((((-($y)) & 4294967295) ^ 2147483648) - 2147483648) + $layer->getHeight()) & 4294967295) ^ 2147483648) - 2147483648);
        return $geographicMapInterfaceArray->[0]->getCellPositionAtXYNoThrow($xCellPosition, $yCellPosition);
}


# throws Exception
sub getPositionBottomRight {
    my ($self, $geographicMapInterfaceArray, $layer, $x, $y) = @_;
    return $self->SUPER::getPositionBottomRight(@_[1..$#_]) if (@_ != 5 || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::layer::AllBinaryLayer'))) && __PACKAGE__->can('SUPER::getPositionBottomRight');
        my $xCellPosition = (((($layer->getXP() + ((((-($x)) & 4294967295) ^ 2147483648) - 2147483648) + $layer->getWidth()) & 4294967295) ^ 2147483648) - 2147483648);
        my $yCellPosition = (((($layer->getYP() + ((((-($y)) & 4294967295) ^ 2147483648) - 2147483648) + $layer->getHeight()) & 4294967295) ^ 2147483648) - 2147483648);
        return $geographicMapInterfaceArray->[0]->getCellPositionAtXYNoThrow($xCellPosition, $yCellPosition);
}


# throws Exception
sub getLeftPosition {
    my ($self, $geographicMapInterfaceArray, $layer) = @_;
    return $self->SUPER::getLeftPosition(@_[1..$#_]) if (@_ != 3 || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::layer::AllBinaryLayer'))) && __PACKAGE__->can('SUPER::getLeftPosition');
        my $xCellPosition = $layer->getXP();
        my $yCellPosition = (((($layer->getYP() + $layer->getHeight()) & 4294967295) ^ 2147483648) - 2147483648);
        return $geographicMapInterfaceArray->[0]->getCellPositionAtXYNoThrow($xCellPosition, $yCellPosition);
}


# throws Exception
sub getRightPosition {
    my ($self, $geographicMapInterfaceArray, $layer) = @_;
    return $self->SUPER::getRightPosition(@_[1..$#_]) if (@_ != 3 || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::layer::AllBinaryLayer'))) && __PACKAGE__->can('SUPER::getRightPosition');
        my $xCellPosition = (((($layer->getXP() + $layer->getWidth()) & 4294967295) ^ 2147483648) - 2147483648);
        my $yCellPosition = (((($layer->getYP() + $layer->getHeight()) & 4294967295) ^ 2147483648) - 2147483648);
        return $geographicMapInterfaceArray->[0]->getCellPositionAtXYNoThrow($xCellPosition, $yCellPosition);
}


# throws Exception
sub getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation {
    my ($self, $geographicMapInterfaceArray, $geographicMapCellTypeArray, $velocityProperties, $layer, $x, $y) = @_;
    return $self->SUPER::getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(@_[1..$#_]) if (@_ != 7 || (defined($_[3]) && !UNIVERSAL::isa($_[3], 'org::allbinary::game::physics::velocity::VelocityProperties')) || (defined($_[4]) && !UNIVERSAL::isa($_[4], 'org::allbinary::layer::AllBinaryLayer'))) && __PACKAGE__->can('SUPER::getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation');
        my $geographicMapCellPosition = ($org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'));
        my $topLeftGeographicMapCellPosition = $self->getPositionTopLeft($geographicMapInterfaceArray, $layer, $x, $y);
        $geographicMapCellPosition = $self->getGeographicMapCellPositionIfNotSolidBlockOrOffMap($geographicMapInterfaceArray, $geographicMapCellTypeArray, $topLeftGeographicMapCellPosition, $velocityProperties, $layer);
        if (java::lang::Object::jsame($geographicMapCellPosition, ($org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')))
            ) {
            return ($org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'));
        }
        my $topRightGeographicMapCellPosition = $self->getPositionTopRight($geographicMapInterfaceArray, $layer, $x, $y);
        $geographicMapCellPosition = $self->getGeographicMapCellPositionIfNotSolidBlockOrOffMap($geographicMapInterfaceArray, $geographicMapCellTypeArray, $topRightGeographicMapCellPosition, $velocityProperties, $layer);
        if (java::lang::Object::jsame($geographicMapCellPosition, ($org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')))
            ) {
            return ($org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'));
        }
        my $bottomLeftGeographicMapCellPosition = $self->getPositionBottomLeft($geographicMapInterfaceArray, $layer, $x, $y);
        $geographicMapCellPosition = $self->getGeographicMapCellPositionIfNotSolidBlockOrOffMap($geographicMapInterfaceArray, $geographicMapCellTypeArray, $bottomLeftGeographicMapCellPosition, $velocityProperties, $layer);
        if (java::lang::Object::jsame($geographicMapCellPosition, ($org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')))
            ) {
            return ($org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'));
        }
        my $bottomRightGeographicMapCellPosition = $self->getPositionBottomRight($geographicMapInterfaceArray, $layer, $x, $y);
        $geographicMapCellPosition = $self->getGeographicMapCellPositionIfNotSolidBlockOrOffMap($geographicMapInterfaceArray, $geographicMapCellTypeArray, $bottomRightGeographicMapCellPosition, $velocityProperties, $layer);
        if (java::lang::Object::jsame($geographicMapCellPosition, ($org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')))
            ) {
        } else {
        }
        return $geographicMapCellPosition;
}


# throws Exception
sub getGeographicMapCellPositionIfNotSolidBlockOrOffMap {
    my ($self, $geographicMapInterfaceArray, $geographicMapCellTypeArray, $geographicMapCellPosition, $velocityProperties, $layer) = @_;
    return $self->SUPER::getGeographicMapCellPositionIfNotSolidBlockOrOffMap(@_[1..$#_]) if (@_ != 6 || (defined($_[3]) && !UNIVERSAL::isa($_[3], 'org::allbinary::media::graphics::geography::map::GeographicMapCellPosition')) || (defined($_[4]) && !UNIVERSAL::isa($_[4], 'org::allbinary::game::physics::velocity::VelocityProperties')) || (defined($_[5]) && !UNIVERSAL::isa($_[5], 'org::allbinary::layer::AllBinaryLayer'))) && __PACKAGE__->can('SUPER::getGeographicMapCellPositionIfNotSolidBlockOrOffMap');
        if (!java::lang::Object::jsame($geographicMapCellPosition, ($org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')))
            ) {
            my $possibleStepGeographicMapCellPosition = $geographicMapCellPosition;
            my $tiledLayer = $geographicMapInterfaceArray->[0]->getAllBinaryTiledLayer();
            if ($possibleStepGeographicMapCellPosition->getColumn() > 0 && $possibleStepGeographicMapCellPosition->getRow() > 0 && $possibleStepGeographicMapCellPosition->getColumn() < $tiledLayer->getColumns() && $possibleStepGeographicMapCellPosition->getRow() < $tiledLayer->getRows()) {
                $self->{geographicMapBehavior}->getCellTypeAt($geographicMapInterfaceArray, $geographicMapCellTypeArray, $possibleStepGeographicMapCellPosition);
                my $hasSolidBlock = $self->hasSolidBlock($geographicMapInterfaceArray, $geographicMapCellTypeArray);
                my $hasOffMap = $self->isOffMap($geographicMapInterfaceArray, $geographicMapCellTypeArray);
                if ($hasSolidBlock || $hasOffMap) {
                    $self->{previousGeographicMapCellPosition} = ($org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'));
                    return ($org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'));
                } else {
                    $self->{previousGeographicMapCellPosition} = $possibleStepGeographicMapCellPosition;
                    return $possibleStepGeographicMapCellPosition;
                }
            }
        } else {
        }
        $self->{previousGeographicMapCellPosition} = ($org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'));
        return ($org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'));
}


# throws Exception
sub moveAndLand {
    my ($self, $geographicMapInterfaceArray, $geographicMapCellTypeArray, $geographicMapCellPosition, $velocityProperties, $layer, $x, $y) = @_;
    return $self->SUPER::moveAndLand(@_[1..$#_]) if (@_ != 8 || (defined($_[3]) && !UNIVERSAL::isa($_[3], 'org::allbinary::media::graphics::geography::map::GeographicMapCellPosition')) || (defined($_[4]) && !UNIVERSAL::isa($_[4], 'org::allbinary::game::physics::velocity::VelocityProperties')) || (defined($_[5]) && !UNIVERSAL::isa($_[5], 'org::allbinary::layer::AllBinaryLayer'))) && __PACKAGE__->can('SUPER::moveAndLand');
        if (!java::lang::Object::jsame($geographicMapCellPosition, ($org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')))
            ) {
            my $topViewCharacterInterface = ($layer);
            $topViewCharacterInterface->terrainMove($geographicMapInterfaceArray, $geographicMapCellTypeArray, $x, $y);
        } else {
        }
}


# throws Exception
sub move {
    my ($self, $geographicMapInterfaceArray, $geographicMapCellTypeArray, $velocityProperties, $layer, $x, $y) = @_;
    return $self->SUPER::move(@_[1..$#_]) if (@_ != 7 || (defined($_[3]) && !UNIVERSAL::isa($_[3], 'org::allbinary::game::physics::velocity::VelocityProperties')) || (defined($_[4]) && !UNIVERSAL::isa($_[4], 'org::allbinary::layer::AllBinaryLayer'))) && __PACKAGE__->can('SUPER::move');
        my $geographicMapCellPosition = $self->getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation($geographicMapInterfaceArray, $geographicMapCellTypeArray, $velocityProperties, $layer, $x, $y);
        $self->moveAndLand($geographicMapInterfaceArray, $geographicMapCellTypeArray, $geographicMapCellPosition, $velocityProperties, $layer, $x, $y);
        if (java::lang::Object::jsame($geographicMapCellPosition, ($org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')))
            ) {
            return 0;
        } else {
            return 1;
        }
}


# throws Exception
sub left {
    my ($self, $geographicMapInterfaceArray, $geographicMapCellTypeArray, $velocityProperties, $layer) = @_;
    return $self->SUPER::left(@_[1..$#_]) if (@_ != 5 || (defined($_[3]) && !UNIVERSAL::isa($_[3], 'org::allbinary::game::physics::velocity::VelocityProperties')) || (defined($_[4]) && !UNIVERSAL::isa($_[4], 'org::allbinary::layer::AllBinaryLayer'))) && __PACKAGE__->can('SUPER::left');
        my $geographicMapCellPosition = $self->getLeftPosition($geographicMapInterfaceArray, $layer);
        if (!java::lang::Object::jsame($geographicMapCellPosition, ($org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')))
            ) {
            my $possibleStepGeographicMapCellPosition = $geographicMapInterfaceArray->[0]->getGeographicMapCellPositionFactory()->getAt($geographicMapCellPosition->getColumn(), (((($geographicMapCellPosition->getRow() - 1) & 4294967295) ^ 2147483648) - 2147483648));
            $self->{geographicMapBehavior}->getCellTypeAt($geographicMapInterfaceArray, $geographicMapCellTypeArray, $possibleStepGeographicMapCellPosition);
            my $hasSolidBlock = $self->hasSolidBlock($geographicMapInterfaceArray, $geographicMapCellTypeArray);
            if ($hasSolidBlock) {
                if ($self->{autoStepBlocks}) {
                    my $topViewCharacterInterface = ($layer);
                    $topViewCharacterInterface->leftp();
                } else {
                    $velocityProperties->getVelocityXBasicDecimalP()->setint(0);
                }
            } else {
                my $topViewCharacterInterface = ($layer);
                $topViewCharacterInterface->leftp();
            }
        }
}


# throws Exception
sub right {
    my ($self, $geographicMapInterfaceArray, $geographicMapCellTypeArray, $velocityProperties, $layer) = @_;
    return $self->SUPER::right(@_[1..$#_]) if (@_ != 5 || (defined($_[3]) && !UNIVERSAL::isa($_[3], 'org::allbinary::game::physics::velocity::VelocityProperties')) || (defined($_[4]) && !UNIVERSAL::isa($_[4], 'org::allbinary::layer::AllBinaryLayer'))) && __PACKAGE__->can('SUPER::right');
        my $geographicMapCellPosition = $self->getRightPosition($geographicMapInterfaceArray, $layer);
        if (!java::lang::Object::jsame($geographicMapCellPosition, ($org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')))
            ) {
            my $possibleStepGeographicMapCellPosition = $geographicMapInterfaceArray->[0]->getGeographicMapCellPositionFactory()->getAt($geographicMapCellPosition->getColumn(), (((($geographicMapCellPosition->getRow() - 1) & 4294967295) ^ 2147483648) - 2147483648));
            $self->{geographicMapBehavior}->getCellTypeAt($geographicMapInterfaceArray, $geographicMapCellTypeArray, $possibleStepGeographicMapCellPosition);
            my $hasSolidBlock = $self->hasSolidBlock($geographicMapInterfaceArray, $geographicMapCellTypeArray);
            if ($hasSolidBlock) {
                if ($self->{autoStepBlocks}) {
                    my $topViewCharacterInterface = ($layer);
                    $topViewCharacterInterface->rightp();
                } else {
                    $velocityProperties->getVelocityXBasicDecimalP()->setint(0);
                }
            } else {
                my $topViewCharacterInterface = ($layer);
                $topViewCharacterInterface->rightp();
            }
        }
}

use java::lang::Object ();
# lazy: use org::allbinary::media::graphics::geography::map::MultiGeographicMapBehavior ();
# lazy: use org::allbinary::game::layer::AllBinaryTiledLayer ();
# lazy: use org::allbinary::game::physics::acceleration::GravityUtil ();
# lazy: use org::allbinary::game::physics::velocity::VelocityProperties ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();
# lazy: use org::allbinary::media::graphics::geography::map::BasicGeographicMap ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellPosition ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellType ();
use org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory ();
use org::allbinary::game::behavior::topview::GeographicMapTopViewLayerBehavior ();

1;

