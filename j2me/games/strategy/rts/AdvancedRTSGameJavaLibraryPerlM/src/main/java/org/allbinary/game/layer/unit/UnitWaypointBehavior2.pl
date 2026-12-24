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

package org::allbinary::game::layer::unit::UnitWaypointBehavior2;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::layer::unit::UnitWaypointBehavior';

tie our $runningWaypointPathList, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new() };
our $TARGET_DISTANCE = "Target Distance";
our $TARGET_LAYER = "Target Layer";

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{unitWaypointStrings} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::unit::UnitWaypointStrings'} // java::lang::Object::jload('org::allbinary::game::layer::unit::UnitWaypointStrings'))->getInstance();
    $self->{basicColorFactory} = ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance();
    $self->{layerDistanceUtil} = ($java::lang::Object::jloaded{'org::allbinary::math::LayerDistanceUtil'} // java::lang::Object::jload('org::allbinary::math::LayerDistanceUtil'))->getInstance();
    $self->{pathFindingThreadPool} = ($java::lang::Object::jloaded{'org::allbinary::thread::PathFindingThreadPool'} // java::lang::Object::jload('org::allbinary::thread::PathFindingThreadPool'))->getInstance();
    $self->{progressTimeDelayHelper} = undef unless exists $self->{progressTimeDelayHelper};
    $self->{wanderPathsList} = undef unless exists $self->{wanderPathsList};
    $self->{waypointPathRunnable} = undef unless exists $self->{waypointPathRunnable};
    $self->{sensorRange} = 0;
    $self->{closeRange} = 0;
    $self->{nextUnvisitedPathGeographicMapCellPosition} = ($org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'));
    $self->{afterNextUnvisitedPathGeographicMapCellPosition} = ($org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'));
    $self->{waitingOnTargetPath} = 0 unless exists $self->{waitingOnTargetPath};
    $self->{waitingOnWaypointPath} = 0 unless exists $self->{waitingOnWaypointPath};
    $self->{targetWithoutCachedPathLayerInterface} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'} // java::lang::Object::jload('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'))->getNullInstance();
    $self->{buildingSteeringVisitor} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::layer::unit::BuildingSteeringVisitor'->new() };
}


sub new {
    my ($class, $ownerAdvancedRTSGameLayer, $fakeWaypoint) = @_;
    @{$java::lang::Object::jpre{$class}}{'sensorRange', 'closeRange', 'waitingOnTargetPath', 'waitingOnWaypointPath'} = (0, 0, 0, 0); my $self = $class->SUPER::new($ownerAdvancedRTSGameLayer, $fakeWaypoint);
    _init_fields($self);
        # super(...) made $self above
        $self->{progressTimeDelayHelper} = ($java::lang::Object::jloaded{'org::allbinary::time::TimeDelayHelper'} // java::lang::Object::jload('org::allbinary::time::TimeDelayHelper'))->new(5000);
        $self->{wanderPathsList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        my $features = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::Features'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::Features'))->getInstance();
        $self->{waypointPathRunnable} = (($java::lang::Object::jloaded{'org::allbinary::J2MEUtil'} // java::lang::Object::jload('org::allbinary::J2MEUtil'))->isHTML() ? ($java::lang::Object::jloaded{'org::allbinary::game::layer::MultipassWaypointPathRunnable'} // java::lang::Object::jload('org::allbinary::game::layer::MultipassWaypointPathRunnable'))->new() : ($java::lang::Object::jloaded{'org::allbinary::game::layer::WaypointPathRunnable'} // java::lang::Object::jload('org::allbinary::game::layer::WaypointPathRunnable'))->new());
    return $self;
}


sub initRange {
    my ($self, $weaponRange) = @_;
    return $self->SUPER::initRange(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::initRange');
        $self->SUPER::initRange($weaponRange);
        $self->{closeRange} = $weaponRange;
        $self->{sensorRange} = (((($weaponRange * 4) & 4294967295) ^ 2147483648) - 2147483648);
        $self->{associatedAdvancedRTSGameLayer}->{waypoint2LogHelperP}->initRange($self->{associatedAdvancedRTSGameLayer}, $self->{closeRange}, $self->{sensorRange});
}


sub getNextUnvisitedPathGeographicMapCellPosition {
    my ($self) = @_;
    return $self->SUPER::getNextUnvisitedPathGeographicMapCellPosition(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getNextUnvisitedPathGeographicMapCellPosition');
        return $self->{nextUnvisitedPathGeographicMapCellPosition};
}


sub isRunning {
    my ($self) = @_;
    return $self->SUPER::isRunning(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isRunning');
        if ($self->{waypointPathRunnable}->isRunning()) {
            return 1;
        } else {
            return 0;
        }
}


# throws Exception
sub processTick {
    my ($self, $allBinaryLayerManager) = @_;
    return $self->SUPER::processTick(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayerManager'))) && __PACKAGE__->can('SUPER::processTick');
        if ($self->{waypointPathRunnable}->isRunning()) {
            if (!java::lang::Object::jsame($self->{waypointPathsListP}, $org::allbinary::game::layer::unit::UnitWaypointBehavior2::runningWaypointPathList)
            ) {
                $self->{waypointPathRunnable}->setRunning(0);
                if ($self->{waitingOnTargetPath}) {
                    $self->setTargetPath();
                } elsif ($self->{waitingOnWaypointPath}) {
                    $self->setWaypointPath($self->{waypointPathRunnable}->getTargetLayer());
                } else {
                    die java::lang::Throwable::jnew('java::lang::Exception', "Should not happen");
                }
            } else {
                return;
            }
        }
        $self->processTargetList();
        if (!($self->{waypointPathRunnable}->isRunning())) {
            $self->processWaypoint();
        } else {
            return;
        }
        if (!($self->{waypointPathRunnable}->isRunning())) {
            $self->processTargeting();
        } else {
            return;
        }
        if (!($self->{waypointPathRunnable}->isRunning())) {
            $self->teleportIfNoProgress();
        } else {
            return;
        }
}


# throws Exception
sub onEnemyMovement {
    my ($self, $layerInterface) = @_;
    return $self->SUPER::onEnemyMovement(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::AdvancedRTSGameLayer'))) && __PACKAGE__->can('SUPER::onEnemyMovement');
        my $anotherTargetDistance = $self->{layerDistanceUtil}->getDistance($self->{associatedAdvancedRTSGameLayer}, $layerInterface);
        if (java::lang::Object::jsame($layerInterface, $self->{currentTargetLayerInterfaceP})
            ) {
            $self->setCurrentTargetDistance($anotherTargetDistance);
        } else {
            $self->processPossibleTarget($layerInterface, $anotherTargetDistance);
        }
}


# throws Exception
sub processPossibleTarget {
    my ($self, $layerInterface, $anotherTargetDistance) = @_;
    return $self->SUPER::processPossibleTarget(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::AdvancedRTSGameLayer'))) && __PACKAGE__->can('SUPER::processPossibleTarget');
        my $isShorterThanCurrentTargetDistance = $self->getCurrentTargetDistance() > $anotherTargetDistance;
        my $isCurrentTargetDestroyed = !java::lang::Object::jsame(do { my $jc = $self->{currentTargetLayerInterfaceP}; $jc }, ($java::lang::Object::jloaded{'org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'} // java::lang::Object::jload('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'))->getNullInstance())
             && $self->{currentTargetLayerInterfaceP}->isDestroyed();
        $self->{associatedAdvancedRTSGameLayer}->{waypoint2LogHelperP}->processPossibleTarget($self->{associatedAdvancedRTSGameLayer}, $self, $layerInterface, $anotherTargetDistance, $isShorterThanCurrentTargetDistance, $isCurrentTargetDestroyed);
        if ($self->isWaypointListEmptyOrOnlyTargets() && $self->isInSensorRange($layerInterface, $anotherTargetDistance) && ($isShorterThanCurrentTargetDistance || $isCurrentTargetDestroyed)) {
            $self->{associatedAdvancedRTSGameLayer}->{waypoint2LogHelperP}->processSetTarget($self->{associatedAdvancedRTSGameLayer}, $self, $layerInterface, $anotherTargetDistance);
            $self->setTarget($layerInterface, $anotherTargetDistance);
        } elsif ($self->isCloseRange($layerInterface, $anotherTargetDistance) && ($isShorterThanCurrentTargetDistance || $isCurrentTargetDestroyed)) {
            $self->{associatedAdvancedRTSGameLayer}->{waypoint2LogHelperP}->processPossibleTargetCloser($self->{associatedAdvancedRTSGameLayer}, $self, $layerInterface, $anotherTargetDistance);
            $self->setTarget($layerInterface, $anotherTargetDistance);
        }
}


# throws Exception
sub teleportIfNoProgress {
    my ($self) = @_;
    return $self->SUPER::teleportIfNoProgress(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::teleportIfNoProgress');
        if ($self->isTrackingWaypoint() || $self->{associatedAdvancedRTSGameLayer}->getParentLayer()->isDestroyed()) {
            if ($self->{progressTimeDelayHelper}->isTimeTNT() && !java::lang::Object::jsame($self->{nextUnvisitedPathGeographicMapCellPosition}, ($org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')))
            ) {
                $self->{associatedAdvancedRTSGameLayer}->teleportTo($self->{nextUnvisitedPathGeographicMapCellPosition});
            }
            if ($self->getCompleteTimeDelayHelper()->isTimeTNT()) {
                my $geographicMapCellPosition = $self->{currentGeographicMapCellHistoryP}->getTracked()->get((((($self->{currentGeographicMapCellHistoryP}->getSize() - 1) & 4294967295) ^ 2147483648) - 2147483648));
                $self->{associatedAdvancedRTSGameLayer}->teleportTo($geographicMapCellPosition);
            }
        }
}


# throws Exception
sub setTarget {
    my ($self, $layerInterface, $anotherTargetDistance) = @_;
    return $self->SUPER::setTarget(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::AdvancedRTSGameLayer'))) && __PACKAGE__->can('SUPER::setTarget');
        $self->{associatedAdvancedRTSGameLayer}->{waypoint2LogHelperP}->setTarget($self->{associatedAdvancedRTSGameLayer}, $self, $layerInterface, $anotherTargetDistance);
        $self->{associatedAdvancedRTSGameLayer}->getCaptionAnimationHelper()->update($self->{unitWaypointStrings}->{TARGET}, ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{GREEN});
        $self->{associatedAdvancedRTSGameLayer}->setLoad(0);
        $self->setCurrentTargetDistance($anotherTargetDistance);
        $self->setCurrentTargetLayerInterface($layerInterface);
        $self->setTrackingWaypoint(0);
        $self->{targetList}->clear();
        if (!($self->isCloseRange($layerInterface, $anotherTargetDistance)) && $self->canInsertWaypoint(0, $self->{currentTargetLayerInterfaceP})) {
            my $geographicMapCellPosition = $self->{associatedAdvancedRTSGameLayer}->getCurrentGeographicMapCellPosition();
            my $pathFindingLayerInterface = ($self->{currentTargetLayerInterfaceP});
            my $waypoint = $pathFindingLayerInterface->getWaypointBehavior()->getWaypoint();
            my $list = $waypoint->getPathsListFromCacheOnly($geographicMapCellPosition);
            $self->setWaypointPathsList($list);
            if (!defined($self->{waypointPathsListP})) {
                $self->{targetWithoutCachedPathLayerInterface} = $self->{currentTargetLayerInterfaceP};
            } elsif ($self->{waypointPathsListP}->size() != 0) {
                $self->setTargetPath();
            }
        }
}


# throws Exception
sub setTargetPath {
    my ($self) = @_;
    return $self->SUPER::setTargetPath(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::setTargetPath');
        if (!java::lang::Object::jsame(do { my $jc = $self->{currentTargetLayerInterfaceP}; $jc }, ($java::lang::Object::jloaded{'org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'} // java::lang::Object::jload('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'))->getNullInstance())
            ) {
            if ($self->{currentTargetLayerInterfaceP}->isDestroyed()) {
                $self->{associatedAdvancedRTSGameLayer}->{waypoint2LogHelperP}->setTargetPath($self->{associatedAdvancedRTSGameLayer});
                $self->{associatedAdvancedRTSGameLayer}->getCaptionAnimationHelper()->update($self->{unitWaypointStrings}->{KILL}, $self->{basicColorFactory}->{ORANGE});
                $self->clearTarget();
                return;
            }
            if (java::lang::Object::jsame(do { my $jc = $self->{currentTargetLayerInterfaceP}; $jc }, $self->{waypointPathRunnable}->getTargetLayer())
            ) {
                $self->{associatedAdvancedRTSGameLayer}->{waypoint2LogHelperP}->setTargetPathIgnoreNewPath($self->{associatedAdvancedRTSGameLayer}, $self);
                $self->insertWaypoint(0, $self->{currentTargetLayerInterfaceP});
                $self->setRandomGeographicMapCellHistory($self->{waypointPathsListP});
            }
        }
}


# throws Exception
sub setGeographicMapCellHistoryPath {
    my ($self, $geographicMapCellPositionBasicArrayList) = @_;
    return $self->SUPER::setGeographicMapCellHistoryPath(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::util::BasicArrayList'))) && __PACKAGE__->can('SUPER::setGeographicMapCellHistoryPath');
        $self->setCurrentPathGeographicMapCellPosition(($org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')));
        $self->{nextUnvisitedPathGeographicMapCellPosition} = ($org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'));
        $self->SUPER::setGeographicMapCellHistoryPath($geographicMapCellPositionBasicArrayList);
}


# throws Exception
sub processWaypoint {
    my ($self) = @_;
    return $self->SUPER::processWaypoint(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::processWaypoint');
        my $size = $self->{targetList}->size();
        if ($size > 0) {
            my $targetLayer = $self->{targetList}->get(0);
            $self->{associatedAdvancedRTSGameLayer}->{waypoint2LogHelperP}->processWaypoint($self->{associatedAdvancedRTSGameLayer}, $self, $targetLayer, $size);
            if ($targetLayer->isDestroyed()) {
                $self->{associatedAdvancedRTSGameLayer}->getCaptionAnimationHelper()->update($self->{unitWaypointStrings}->{WAYPOINT_DESTROYED_SHORT}, $self->{basicColorFactory}->{YELLOW});
                $self->removeWaypoint($targetLayer, $self->{unitWaypointStrings}->{WAYPOINT_DESTROYED});
            } else {
                my $geographicMapCellPosition = $self->{associatedAdvancedRTSGameLayer}->getCurrentGeographicMapCellPosition();
                if ($self->isTrackingWaypoint()) {
                    $self->{associatedAdvancedRTSGameLayer}->{waypoint2LogHelperP}->processWaypointTracked($self->{associatedAdvancedRTSGameLayer}, $self);
                    if ($self->visitIfAtMidPoint($geographicMapCellPosition)) {
                        $self->{associatedAdvancedRTSGameLayer}->{waypoint2LogHelperP}->processWaypointTrackedVisit($self->{associatedAdvancedRTSGameLayer}, $geographicMapCellPosition);
                    }
                    if ($self->{currentGeographicMapCellHistoryP}->isAllVisited2() && !java::lang::Object::jsame(do { my $jc = $self->{currentTargetLayerInterfaceP}; $jc }, ($java::lang::Object::jloaded{'org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'} // java::lang::Object::jload('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'))->getNullInstance())
            ) {
                        my $oldWaypointLayer = $self->{currentTargetLayerInterfaceP};
                        $oldWaypointLayer->getWaypointBehavior()->getWaypoint()->visit($self->{associatedAdvancedRTSGameLayer});
                        $self->{associatedAdvancedRTSGameLayer}->getCaptionAnimationHelper()->update($self->{unitWaypointStrings}->{ALL_VISITED_SHORT}, $self->{basicColorFactory}->{GREEN});
                        $self->removeWaypoint($self->{currentTargetLayerInterfaceP}, $self->{unitWaypointStrings}->{ALL_VISITED});
                    }
                } elsif (!defined($self->{currentTargetLayerInterfaceP}) || $self->{waypointOverridesAttacking}) {
                    my $list = $targetLayer->getWaypointBehavior()->getWaypoint()->getPathsListFromCacheOnly($geographicMapCellPosition);
                    $self->setWaypointPathsList($list);
                    if (!defined($self->{waypointPathsListP})) {
                        $self->{waitingOnWaypointPath} = 1;
                        $self->{associatedAdvancedRTSGameLayer}->getCaptionAnimationHelper()->update($self->{unitWaypointStrings}->{THINKING}, $self->{basicColorFactory}->{GREEN});
                        $self->runWaypointPathTask($targetLayer);
                        return;
                    }
                    $self->setWaypointPath($targetLayer);
                }
            }
        }
}


# throws Exception
sub wander {
    my ($self) = @_;
    return $self->SUPER::wander(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::wander');
        if ($self->{currentGeographicMapCellHistoryP}->isAllVisited2()) {
            $self->{associatedAdvancedRTSGameLayer}->{waypoint2LogHelperP}->wander($self->{associatedAdvancedRTSGameLayer});
            $self->{associatedAdvancedRTSGameLayer}->getCaptionAnimationHelper()->update($self->{unitWaypointStrings}->{WANDERING}, $self->{basicColorFactory}->{RED});
            $self->{wanderPathsList}->clear();
            $self->{wanderPathsList}->add($self->{associatedAdvancedRTSGameLayer}->getSurroundingGeographicMapCellPositionList());
            $self->setRandomGeographicMapCellHistory($self->{wanderPathsList});
        }
        $self->visitIfAtMidPoint($self->getCurrentPathGeographicMapCellPosition());
        $self->updateCurrentPathGeographicMapCellPosition();
        $self->{associatedAdvancedRTSGameLayer}->trackTo($self->{unitWaypointStrings}->{NEXT_PATH_NODE});
}


sub visitIfAtMidPoint {
    my ($self, $geographicMapCellPosition) = @_;
    return $self->SUPER::visitIfAtMidPoint(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::media::graphics::geography::map::GeographicMapCellPosition'))) && __PACKAGE__->can('SUPER::visitIfAtMidPoint');
        my $unitLayer = $self->{associatedAdvancedRTSGameLayer};
        if (!java::lang::Object::jsame($geographicMapCellPosition, ($org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')))
             && java::lang::Object::jsame($self->{nextUnvisitedPathGeographicMapCellPosition}, $geographicMapCellPosition)
            ) {
            my $point = $geographicMapCellPosition->getMidPoint();
            my $afterNextPoint = $self->{afterNextUnvisitedPathGeographicMapCellPosition}->getMidPoint();
            my $beyondMidPoint = 1;
            if ($geographicMapCellPosition->getColumn() == $self->{afterNextUnvisitedPathGeographicMapCellPosition}->getColumn()) {
            } elsif ($point->getX() < $afterNextPoint->getX()) {
                if ((((($unitLayer->getXP() + $unitLayer->getHalfWidth()) & 4294967295) ^ 2147483648) - 2147483648) < $point->getX()) {
                    $beyondMidPoint = 0;
                }
            } else {
                if ((((($unitLayer->getXP() + $unitLayer->getHalfWidth()) & 4294967295) ^ 2147483648) - 2147483648) > $point->getX()) {
                    $beyondMidPoint = 0;
                }
            }
            if ($geographicMapCellPosition->getRow() == $self->{afterNextUnvisitedPathGeographicMapCellPosition}->getRow()) {
            } elsif ($point->getY() < $afterNextPoint->getY()) {
                if ((((($unitLayer->getYP() + $unitLayer->getHalfHeight()) & 4294967295) ^ 2147483648) - 2147483648) < $point->getY()) {
                    $beyondMidPoint = 0;
                }
            } else {
                if ((((($unitLayer->getYP() + $unitLayer->getHalfHeight()) & 4294967295) ^ 2147483648) - 2147483648) > $point->getY()) {
                    $beyondMidPoint = 0;
                }
            }
            if ($beyondMidPoint) {
                return $self->{currentGeographicMapCellHistoryP}->visit($geographicMapCellPosition);
            }
        }
        return 0;
}


# throws Exception
sub processTargetList {
    my ($self) = @_;
    return $self->SUPER::processTargetList(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::processTargetList');
        $self->{targetWithoutCachedPathLayerInterface} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'} // java::lang::Object::jload('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'))->getNullInstance();
        for (my $index = (((($self->getPossibleTargetList()->size() - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
            my $layerInterface = $self->getPossibleTargetList()->get($index);
            if ($layerInterface->isDestroyed()) {
                $self->getPossibleTargetList()->remove($layerInterface);
            } else {
                $self->onEnemyMovement($layerInterface);
            }
        }
        if (!java::lang::Object::jsame(do { my $jc = $self->{targetWithoutCachedPathLayerInterface}; $jc }, ($java::lang::Object::jloaded{'org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'} // java::lang::Object::jload('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'))->getNullInstance())
            ) {
            $self->{waitingOnTargetPath} = 1;
            $self->{associatedAdvancedRTSGameLayer}->getCaptionAnimationHelper()->update($self->{unitWaypointStrings}->{THINKING_ABOUT_TARGET}, $self->{basicColorFactory}->{GREEN});
            $self->runWaypointPathTask($self->{currentTargetLayerInterfaceP});
        }
        $self->getPossibleTargetList()->clear();
}


# throws Exception
sub processTargeting {
    my ($self) = @_;
    return $self->SUPER::processTargeting(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::processTargeting');
        if (!java::lang::Object::jsame(do { my $jc = $self->{currentTargetLayerInterfaceP}; $jc }, ($java::lang::Object::jloaded{'org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'} // java::lang::Object::jload('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'))->getNullInstance())
             && ($self->isInSensorRange($self->{currentTargetLayerInterfaceP}, $self->getCurrentTargetDistance()) || $self->isTrackingWaypoint())) {
            if ($self->{currentTargetLayerInterfaceP}->isDestroyed()) {
                $self->{associatedAdvancedRTSGameLayer}->{waypoint2LogHelperP}->targetDestroyed($self->{associatedAdvancedRTSGameLayer});
                $self->{associatedAdvancedRTSGameLayer}->getCaptionAnimationHelper()->update($self->{unitWaypointStrings}->{KILL}, $self->{basicColorFactory}->{ORANGE});
                $self->clearTarget();
                return;
            }
            my $dx = 0;
            my $dy = 0;
            if ($self->isTrackingWaypoint()) {
                $self->updateCurrentPathGeographicMapCellPosition();
                my $point = $self->{nextUnvisitedPathGeographicMapCellPosition}->getMidPoint();
                $dx = (((($self->{associatedAdvancedRTSGameLayer}->getXP() + $self->{associatedAdvancedRTSGameLayer}->getHalfWidth() - $point->getX()) & 4294967295) ^ 2147483648) - 2147483648);
                $dy = (((($self->{associatedAdvancedRTSGameLayer}->getYP() + $self->{associatedAdvancedRTSGameLayer}->getHalfHeight() - $point->getY()) & 4294967295) ^ 2147483648) - 2147483648);
                $self->{associatedAdvancedRTSGameLayer}->{waypoint2LogHelperP}->processTargeting($self->{associatedAdvancedRTSGameLayer}, $dx, $dy);
            } else {
                $self->{associatedAdvancedRTSGameLayer}->{waypoint2LogHelperP}->processTargetingNonWayPoint($self->{associatedAdvancedRTSGameLayer}, $dx, $dy);
                $dx = ((((($self->{associatedAdvancedRTSGameLayer}->getXP() + $self->{associatedAdvancedRTSGameLayer}->getHalfWidth()) - ($self->{currentTargetLayerInterfaceP}->getXP() + $self->{currentTargetLayerInterfaceP}->getHalfWidth())) & 4294967295) ^ 2147483648) - 2147483648);
                $dy = ((((($self->{associatedAdvancedRTSGameLayer}->getYP() + $self->{associatedAdvancedRTSGameLayer}->getHalfHeight()) - ($self->{currentTargetLayerInterfaceP}->getYP() + $self->{currentTargetLayerInterfaceP}->getHalfHeight())) & 4294967295) ^ 2147483648) - 2147483648);
            }
            $self->{associatedAdvancedRTSGameLayer}->trackToDXY($dx, $dy);
        } else {
            if ($self->{associatedAdvancedRTSGameLayer}->getParentLayer()->isDestroyed()) {
                $self->wander();
            } else {
                if ($self->{associatedAdvancedRTSGameLayer}->{showMoreCaptionStates}) {
                    $self->{associatedAdvancedRTSGameLayer}->getCaptionAnimationHelper()->update($self->{unitWaypointStrings}->{STOP}, $self->{basicColorFactory}->{YELLOW});
                }
                $self->{associatedAdvancedRTSGameLayer}->allStop();
            }
        }
}


sub updateCurrentPathGeographicMapCellPosition {
    my ($self) = @_;
    return $self->SUPER::updateCurrentPathGeographicMapCellPosition(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::updateCurrentPathGeographicMapCellPosition');
        $self->setLastPathGeographicMapCellPosition($self->getCurrentPathGeographicMapCellPosition());
        $self->setCurrentPathGeographicMapCellPosition($self->{nextUnvisitedPathGeographicMapCellPosition});
        $self->{nextUnvisitedPathGeographicMapCellPosition} = $self->{currentGeographicMapCellHistoryP}->getFirstUnvisited();
        $self->{afterNextUnvisitedPathGeographicMapCellPosition} = $self->{currentGeographicMapCellHistoryP}->getAfterIfNotLast($self->{nextUnvisitedPathGeographicMapCellPosition});
        if (!java::lang::Object::jsame($self->getCurrentPathGeographicMapCellPosition(), $self->{nextUnvisitedPathGeographicMapCellPosition})
            ) {
            $self->{progressTimeDelayHelper}->setStartTimeTNT();
        }
}


# throws Exception
sub setWaypointPath {
    my ($self, $waypointLayer) = @_;
    return $self->SUPER::setWaypointPath(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::AdvancedRTSGameLayer'))) && __PACKAGE__->can('SUPER::setWaypointPath');
        if ($self->{waypointPathsListP}->size() != 0) {
            $self->setCurrentTargetLayerInterface($waypointLayer);
            my $MAX = 2147483647;
            $self->setCurrentTargetDistance($MAX);
            $self->setRandomGeographicMapCellHistory($self->{waypointPathsListP});
        } else {
            $waypointLayer->getWaypointBehavior()->getWaypoint()->visit($self->{associatedAdvancedRTSGameLayer});
            $self->{associatedAdvancedRTSGameLayer}->getCaptionAnimationHelper()->update($self->{unitWaypointStrings}->{ALREADY_THERE_SHORT}, $self->{basicColorFactory}->{YELLOW});
            $self->removeWaypoint($waypointLayer, $self->{unitWaypointStrings}->{ALREADY_THERE});
        }
}


# throws Exception
sub runWaypointPathTask {
    my ($self, $waypointLayer) = @_;
    return $self->SUPER::runWaypointPathTask(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::AdvancedRTSGameLayer'))) && __PACKAGE__->can('SUPER::runWaypointPathTask');
        $self->setWaypointPathsList($org::allbinary::game::layer::unit::UnitWaypointBehavior2::runningWaypointPathList);
        if ($self->{waypointPathRunnable}->isRunning()) {
            die java::lang::Throwable::jnew('java::lang::Exception', "Should never be running here");
        }
        $self->{waypointPathRunnable}->setRunning(1);
        $self->{waypointPathRunnable}->setUnitLayer($self->{associatedAdvancedRTSGameLayer});
        $self->{waypointPathRunnable}->setTargetLayer($waypointLayer);
        $self->{pathFindingThreadPool}->runTask($self->{waypointPathRunnable});
}


# throws Exception
sub removeWaypoint {
    my ($self, $waypointLayer, $reason) = @_;
    return $self->SUPER::removeWaypoint(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::RTSLayer'))) && __PACKAGE__->can('SUPER::removeWaypoint');
        $self->{associatedAdvancedRTSGameLayer}->{waypoint2LogHelperP}->removeWaypoint($self->{associatedAdvancedRTSGameLayer}, $self, $waypointLayer, $reason);
        $self->{targetList}->remove($waypointLayer);
        $self->{associatedAdvancedRTSGameLayer}->{waypoint2LogHelperP}->removeWaypointList($self->{associatedAdvancedRTSGameLayer}, $self, $self->{targetList});
        if (java::lang::Object::jsame($self->{currentTargetLayerInterfaceP}, $waypointLayer)
            ) {
            $self->{associatedAdvancedRTSGameLayer}->{waypoint2LogHelperP}->removeWaypointClear($self->{associatedAdvancedRTSGameLayer});
            $self->clearTarget();
        }
}


# throws Exception
sub clearTarget {
    my ($self) = @_;
    return $self->SUPER::clearTarget(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::clearTarget');
        $self->{associatedAdvancedRTSGameLayer}->{waypoint2LogHelperP}->clearTarget($self->{associatedAdvancedRTSGameLayer});
        $self->setCurrentTargetLayerInterface(($java::lang::Object::jloaded{'org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'} // java::lang::Object::jload('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'))->getNullInstance());
        $self->setTrackingWaypoint(0);
        my $MAX = 2147483647;
        $self->setCurrentTargetDistance($MAX);
        ($java::lang::Object::jloaded{'org::allbinary::game::tracking::TrackingEventHandler'} // java::lang::Object::jload('org::allbinary::game::tracking::TrackingEventHandler'))->getInstance()->fireEvent($self->{associatedAdvancedRTSGameLayer}->getTrackingEvent());
}


sub isWaypointListEmptyOrOnlyTargets {
    my ($self) = @_;
    return $self->SUPER::isWaypointListEmptyOrOnlyTargets(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isWaypointListEmptyOrOnlyTargets');
        my $list = $self->{targetList};
        if ($list->size() == 0) {
            return 1;
        }
        for (my $index = (((($list->size() - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
            my $layerInterface = $list->get($index);
            if ($layerInterface->isWaypointListEmptyOrOnlyTargets()) {
                return 0;
            }
        }
        return 1;
}


sub isCloseRange {
    my ($self, $layerInterface, $targetDistance) = @_;
    return $self->SUPER::isCloseRange(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::AdvancedRTSGameLayer'))) && __PACKAGE__->can('SUPER::isCloseRange');
        return $targetDistance < (((((0 + $self->{closeRange}) + $layerInterface->getHalfHeight()) & 4294967295) ^ 2147483648) - 2147483648);
}


sub isInSensorRange {
    my ($self, $layerInterface, $targetDistance) = @_;
    return $self->SUPER::isInSensorRange(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'))) && __PACKAGE__->can('SUPER::isInSensorRange');
        return $targetDistance < (((((0 + $self->{sensorRange}) + $layerInterface->getHalfHeight()) & 4294967295) ^ 2147483648) - 2147483648);
}


sub getCurrentTargetingStateString {
    my ($self) = @_;
    return $self->SUPER::getCurrentTargetingStateString(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getCurrentTargetingStateString');
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        if (!java::lang::Object::jsame(do { my $jc = $self->{currentTargetLayerInterfaceP}; $jc }, ($java::lang::Object::jloaded{'org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'} // java::lang::Object::jload('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'))->getNullInstance())
            ) {
            $stringBuffer->append($org::allbinary::game::layer::unit::UnitWaypointBehavior2::TARGET_LAYER);
            $stringBuffer->append($self->{commonSeps}->{SPACE});
            $stringBuffer->append($self->{currentTargetLayerInterfaceP}->getName());
            $stringBuffer->append(" with ");
            $stringBuffer->append($org::allbinary::game::layer::unit::UnitWaypointBehavior2::TARGET_DISTANCE);
            $stringBuffer->append($self->{commonSeps}->{SPACE});
            $stringBuffer->appendint($self->getCurrentTargetDistance());
        }
        return java::lang::Object::jstring($stringBuffer);
}


# throws Exception
sub addWaypointFromUser {
    my ($self, $advancedRTSGameLayer) = @_;
    return $self->SUPER::addWaypointFromUser(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::AdvancedRTSGameLayer'))) && __PACKAGE__->can('SUPER::addWaypointFromUser');
        if ($advancedRTSGameLayer->isDestroyed()) {
            die java::lang::Throwable::jnew('java::lang::Exception', "Trying to add a dead: " . ($advancedRTSGameLayer // 'null'));
        }
        $self->{associatedAdvancedRTSGameLayer}->{waypoint2LogHelperP}->addWaypointFromUser($self->{associatedAdvancedRTSGameLayer}, $advancedRTSGameLayer);
        $self->{targetList}->clear();
        $self->{targetList}->add($advancedRTSGameLayer);
        $self->clearTarget();
}


# throws Exception
sub addBuildingChase {
    my ($self, $allbinaryLayer, $cellPosition) = @_;
    return $self->SUPER::addBuildingChase(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayer')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::media::graphics::geography::map::GeographicMapCellPosition'))) && __PACKAGE__->can('SUPER::addBuildingChase');
        if (!($self->{buildingSteeringVisitor}->getList()->contains($allbinaryLayer))) {
            $self->{buildingSteeringVisitor}->getList()->add($allbinaryLayer);
            $self->{buildingSteeringVisitor}->getPositionList()->add($cellPosition);
        }
        if (!($self->getSteeringVisitorList()->contains($self->{buildingSteeringVisitor}))) {
            $self->getSteeringVisitorList()->add($self->{buildingSteeringVisitor});
        }
}


# throws Exception
sub buildingChase {
    my ($self, $allbinaryLayer, $cellPosition) = @_;
    return $self->SUPER::buildingChase(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayer')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::media::graphics::geography::map::GeographicMapCellPosition'))) && __PACKAGE__->can('SUPER::buildingChase');
        return $self->{associatedAdvancedRTSGameLayer}->buildingChase($allbinaryLayer, $cellPosition);
}
{
    package org::allbinary::game::layer::unit::BuildingSteeringVisitor;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::layer::SteeringVisitor';
    

    sub _init_fields {
        my ($self) = @_;
        $self->{positionList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    }

    sub new {
        my ($class) = @_;
        my $self = $class->SUPER::new();
        $self->{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
        return $self;
    }
    

    sub visit {
        my ($self, $anyType) = @_;
        return $self->SUPER::visit(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::visit');
            my $logUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
            try {
                if ($self->getList()->size() > 0) {
                    my $allbinaryLayer = $self->getList()->get(0);
                    my $cellPosition = $self->getPositionList()->get(0);
                    my $clear = $self->{jouter}->buildingChase($allbinaryLayer, $cellPosition);
                    if ($clear) {
                        $self->getList()->clear();
                        $self->{positionList}->clear();
                        return ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT};
                    }
                    return ($java::lang::Object::jloaded{'org::allbinary::logic::java::bool::BooleanFactory'} // java::lang::Object::jload('org::allbinary::logic::java::bool::BooleanFactory'))->getInstance()->{FALSE};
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
    

    sub getPositionList {
        my ($self) = @_;
        return $self->SUPER::getPositionList(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getPositionList');
            return $self->{positionList};
    }
    }


use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::J2MEUtil ();
# lazy: use org::allbinary::game::configuration::feature::Features ();
use org::allbinary::game::layer::SteeringVisitor ();
# lazy: use org::allbinary::game::layer::AdvancedRTSGameLayer ();
# lazy: use org::allbinary::game::layer::MultipassWaypointPathRunnable ();
# lazy: use org::allbinary::game::layer::RTSLayer ();
# lazy: use org::allbinary::game::layer::WaypointPathRunnable ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::game::layer::PathFindingLayerInterface ();
# lazy: use org::allbinary::game::layer::WaypointPathRunnableBase ();
# lazy: use org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer ();
# lazy: use org::allbinary::game::layer::waypoint::WaypointBase ();
# lazy: use org::allbinary::game::tracking::TrackingEventHandler ();
# lazy: use org::allbinary::graphics::GPoint ();
# lazy: use org::allbinary::graphics::color::BasicColorFactory ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();
# lazy: use org::allbinary::layer::AllBinaryLayerManager ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::logic::java::bool::BooleanFactory ();
# lazy: use org::allbinary::math::LayerDistanceUtil ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellPosition ();
use org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory ();
# lazy: use org::allbinary::thread::PathFindingThreadPool ();
# lazy: use org::allbinary::thread::ThreadPool ();
# lazy: use org::allbinary::time::TimeDelayHelper ();
use org::allbinary::game::layer::unit::UnitWaypointBehavior ();
# lazy: use org::allbinary::game::layer::unit::UnitWaypointStrings ();

1;

