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

package org::allbinary::game::input::HumanRTSPlayerGameInput;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::input::RTSPlayerGameInput','org::allbinary::input::motion::gesture::observer::BaseMotionGestureEventListener';


sub _init_fields {
    my ($self) = @_;
    $self->{isDragging} = 0;
    $self->{gameStateFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::state::GameStateFactory'} // java::lang::Object::jload('org::allbinary::game::state::GameStateFactory'))->getInstance();
    $self->{rectangleCollisionUtil} = ($java::lang::Object::jloaded{'org::allbinary::math::RectangleCollisionUtil'} // java::lang::Object::jload('org::allbinary::math::RectangleCollisionUtil'))->getInstance();
    $self->{touchMotionGestureFactory} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::TouchMotionGestureFactory'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::TouchMotionGestureFactory'))->getInstance();
    $self->{PRESSED} = $self->{touchMotionGestureFactory}->{PRESSED};
    $self->{RELEASED} = $self->{touchMotionGestureFactory}->{RELEASED};
    $self->{touchButtonsBuilderFactory} = undef unless exists $self->{touchButtonsBuilderFactory};
    $self->{notYoursGameNotificationEvent} = undef unless exists $self->{notYoursGameNotificationEvent};
    $self->{selectedRtsLayer} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'} // java::lang::Object::jload('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'))->getNullInstance();
    $self->{startPoint} = ($java::lang::Object::jloaded{'org::allbinary::graphics::PointFactory'} // java::lang::Object::jload('org::allbinary::graphics::PointFactory'))->getInstance()->{ZERO_ZERO};
    $self->{endPoint} = ($java::lang::Object::jloaded{'org::allbinary::graphics::PointFactory'} // java::lang::Object::jload('org::allbinary::graphics::PointFactory'))->getInstance()->{ZERO_ZERO};
    $self->{POSSIBLE} = "Possible: ";
    $self->{AT} = "At: ";
    $self->{METHOD} = "makeSelection";
    $self->{ADDING} = "Adding: ";
    $self->{SPACE} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{SPACE};
    $self->{multiSelectPaintable} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::MultiSelectPaintable'} // java::lang::Object::jload('org::allbinary::game::layer::MultiSelectPaintable'))->new();
}


sub new {
    my ($class, $gameCanvas, $inputList, $playerInputId, $towerInfoPaintable, $rtsPlayerLayerInterface, $layerPositionFinderInterface, $selectRTSLayerVisitorFactoryInterface, $touchButtonsBuilderFactory) = @_;
    @{$java::lang::Object::jpre{$class}}{'isDragging'} = (0); my $self = $class->SUPER::new($gameCanvas, $inputList, $playerInputId, $towerInfoPaintable, $rtsPlayerLayerInterface, $layerPositionFinderInterface, $selectRTSLayerVisitorFactoryInterface);
    _init_fields($self);
        # super(...) made $self above
        $self->{touchButtonsBuilderFactory} = $touchButtonsBuilderFactory;
        my $basicColorFactory = ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance();
        $self->{notYoursGameNotificationEvent} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::hud::event::GameNotificationEvent'} // java::lang::Object::jload('org::allbinary::game::layer::hud::event::GameNotificationEvent'))->new($self, ($java::lang::Object::jloaded{'org::allbinary::game::layer::RTSGameStrings'} // java::lang::Object::jload('org::allbinary::game::layer::RTSGameStrings'))->getInstance()->{NOT_YOURS}, ($java::lang::Object::jloaded{'org::allbinary::logic::math::SmallIntegerSingletonFactory'} // java::lang::Object::jload('org::allbinary::logic::math::SmallIntegerSingletonFactory'))->getInstance()->getAt(2), $basicColorFactory->{PINK}, ($java::lang::Object::jloaded{'org::allbinary::logic::java::bool::BooleanFactory'} // java::lang::Object::jload('org::allbinary::logic::java::bool::BooleanFactory'))->getInstance()->{FALSE});
        ($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::observer::BasicMotionGesturesHandler'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::observer::BasicMotionGesturesHandler'))->getInstance()->addListenerInterface($self);
    return $self;
}


# throws Exception
sub setAllBinaryGameLayerManager {
    my ($self, $allBinaryGameLayerManager) = @_;
    return $self->SUPER::setAllBinaryGameLayerManager(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::AllBinaryGameLayerManager'))) && __PACKAGE__->can('SUPER::setAllBinaryGameLayerManager');
        my $geographicMapCompositeInterface = $allBinaryGameLayerManager;
        my $geographicMapInterface = $geographicMapCompositeInterface->getGeographicMapInterface()->[0];
        $self->{notYoursGameNotificationEvent}->setBasicColorP($geographicMapInterface->getForegroundBasicColor());
}


# throws Exception
sub processDraggingMotionInput {
    my ($self, $layerManager) = @_;
    return $self->SUPER::processDraggingMotionInput(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayerManager'))) && __PACKAGE__->can('SUPER::processDraggingMotionInput');
        my $motionGestureEvent = $self->getMotionGestureInputList()->get((((($self->getMotionGestureInputList()->size() - 1) & 4294967295) ^ 2147483648) - 2147483648));
        my $motionGestureInput = $motionGestureEvent->getMotionGesture();
        my $rtsFormInput = $self->getSelectedRtsFormInput();
        if (java::lang::Object::jsame($motionGestureInput, $self->{PRESSED})
            ) {
            my $point = $motionGestureEvent->getCurrentPoint();
            if ($self->getRtsPlayerLayerInterface()->getCurrentScrollSelectionForm()->isInForm($point)) {
                $self->{isDragging} = $rtsFormInput->processSticky($self->getSelectedRtsLayer(), $self->getRtsPlayerLayerInterface(), $layerManager, $point);
            }
        } elsif (java::lang::Object::jsame($motionGestureInput, $self->{RELEASED})
            ) {
            my $point = $motionGestureEvent->getCurrentPoint();
            if ($self->getRtsPlayerLayerInterface()->getCurrentScrollSelectionForm()->isInForm($point)) {
                $rtsFormInput->processAtPoint($self->getSelectedRtsLayer(), $self->getRtsPlayerLayerInterface(), $layerManager, $point);
            } elsif ($rtsFormInput->isStickyItemSelected()) {
                my $previousRtsFormInput = $rtsFormInput;
                $self->select($motionGestureEvent);
                $self->getSelectedBuildingPlayerGameInput()->selectAllPreselected();
                $previousRtsFormInput->processAtPoint($self->getSelectedRtsLayer(), $self->getRtsPlayerLayerInterface(), $layerManager, $point);
                $self->getSelectedBuildingPlayerGameInput()->deselectAllPreselected();
            } else {
                $self->select($motionGestureEvent);
            }
            $rtsFormInput->setStickyItemSelected(0);
            $rtsFormInput->setSelectedStickyItem(($java::lang::Object::jloaded{'org::allbinary::graphics::form::item::ABCustomItem'} // java::lang::Object::jload('org::allbinary::graphics::form::item::ABCustomItem'))->getNullInstance());
            $rtsFormInput->setSelectedStickyItemIndex(-1);
            return 1;
        }
        return 0;
}


sub makeSelection {
    my ($self) = @_;
    return $self->SUPER::makeSelection(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::makeSelection');
        my $rtsLayerList = $self->getRtsPlayerLayerInterface()->getPlayerOwnedRTSLayers()->{rtsLayerList};
        my $rectX1 = $self->{startPoint}->getX();
        my $rectY1 = $self->{startPoint}->getY();
        my $rectX2 = $self->{endPoint}->getX();
        my $rectY2 = $self->{endPoint}->getY();
        if ($rectX1 > $rectX2) {
            $rectX2 = $rectX1;
            $rectX1 = $self->{endPoint}->getX();
        }
        if ($rectY1 > $rectY2) {
            $rectY2 = $rectY1;
            $rectY1 = $self->{endPoint}->getY();
        }
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append($self->{AT});
        $stringBuffer->appendint($rectX1);
        $stringBuffer->append($self->{SPACE});
        $stringBuffer->appendint($rectY1);
        $stringBuffer->append($self->{SPACE});
        $stringBuffer->appendint($rectX2);
        $stringBuffer->append($self->{SPACE});
        $stringBuffer->appendint($rectY2);
        $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, $self->{METHOD});
        my $rtsLayer = undef;
        for (my $index = (((($rtsLayerList->size() - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
            $rtsLayer = $rtsLayerList->get($index);
            $stringBuffer->delete(0, java::lang::Object::jstring_call($stringBuffer, 'length'));
            my $viewPosition = $rtsLayer->getViewPosition();
            $stringBuffer->append($self->{POSSIBLE});
            $stringBuffer->append($rtsLayer->getName());
            $stringBuffer->append($self->{SPACE});
            $stringBuffer->append($self->{AT});
            $stringBuffer->appendint(((((($viewPosition->getX() + $rtsLayer->getHalfWidth()) & 4294967295) ^ 2147483648) - 2147483648)));
            $stringBuffer->append($self->{SPACE});
            $stringBuffer->appendint(((((($viewPosition->getY() + $rtsLayer->getHalfHeight()) & 4294967295) ^ 2147483648) - 2147483648)));
            $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, $self->{METHOD});
            if ($self->{rectangleCollisionUtil}->isInside($rectX1, $rectY1, $rectX2, $rectY2, (((($viewPosition->getX() + $rtsLayer->getHalfWidth()) & 4294967295) ^ 2147483648) - 2147483648), (((($viewPosition->getY() + $rtsLayer->getHalfHeight()) & 4294967295) ^ 2147483648) - 2147483648))) {
                $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($self->{ADDING})->append($rtsLayer->getName())), $self, $self->{METHOD});
                $rtsLayer->select();
                $self->getSelectedBuildingPlayerGameInput()->addSelectedRTSLayer($rtsLayer);
            }
        }
        my $gameLayer = $self->getSelectedBuildingPlayerGameInput()->getLastSelectedRtsLayer();
        if (!java::lang::Object::jsame($gameLayer, ($java::lang::Object::jloaded{'org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'} // java::lang::Object::jload('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'))->getNullInstance())
            ) {
            my $lastRTSLayer = $gameLayer;
            if (!java::lang::Object::jsame($lastRTSLayer->getScrollSelectionForm(), ($java::lang::Object::jloaded{'org::allbinary::graphics::form::ScrollSelectionForm'} // java::lang::Object::jload('org::allbinary::graphics::form::ScrollSelectionForm'))->getNullScrollSelectionForm())
            ) {
                $self->updateForm($lastRTSLayer->getScrollSelectionForm(), $lastRTSLayer->getRTSFormInput());
                $self->setSelectedRtsLayer($lastRTSLayer);
            }
        }
        $self->updatePaintable();
}


# throws Exception
sub processSelectionBoxMotionInput {
    my ($self, $layerManager) = @_;
    return $self->SUPER::processSelectionBoxMotionInput(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayerManager'))) && __PACKAGE__->can('SUPER::processSelectionBoxMotionInput');
        for (my $index = (((($self->getMotionGestureInputList()->size() - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
            my $motionGestureEvent = $self->getMotionGestureInputList()->get($index);
            my $motionGestureInput = $motionGestureEvent->getMotionGesture();
            my $point = $motionGestureEvent->getCurrentPoint();
            if (java::lang::Object::jsame($motionGestureInput, $self->{touchMotionGestureFactory}->{PRESSED})
            ) {
                $self->{startPoint} = $point;
                $self->{endPoint} = $point;
            } elsif (java::lang::Object::jsame($motionGestureInput, $self->{touchMotionGestureFactory}->{RELEASED})
            ) {
                $self->{endPoint} = $point;
                $self->makeSelection();
                $self->{startPoint} = ($java::lang::Object::jloaded{'org::allbinary::graphics::PointFactory'} // java::lang::Object::jload('org::allbinary::graphics::PointFactory'))->getInstance()->{ZERO_ZERO};
                $self->{endPoint} = ($java::lang::Object::jloaded{'org::allbinary::graphics::PointFactory'} // java::lang::Object::jload('org::allbinary::graphics::PointFactory'))->getInstance()->{ZERO_ZERO};
            } else {
                $self->{endPoint} = $point;
            }
        }
}


# throws Exception
sub processMotionInput {
    my ($self, $layerManager) = @_;
    return $self->SUPER::processMotionInput(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayerManager'))) && __PACKAGE__->can('SUPER::processMotionInput');
        if ($self->getMotionGestureInputList()->size() > 0) {
            my $endDrag = $self->processDraggingMotionInput($layerManager);
            if (!($self->{isDragging})) {
                $self->processSelectionBoxMotionInput($layerManager);
            }
            if ($endDrag) {
                $self->{isDragging} = 0;
            }
        }
        $self->getMotionGestureInputList()->clear();
}


sub setSelectedRtsFormInput {
    my ($self, $selectedRtsFormInput) = @_;
    return $self->SUPER::setSelectedRtsFormInput(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::input::form::RTSFormInput'))) && __PACKAGE__->can('SUPER::setSelectedRtsFormInput');
        my $logUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
        $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonLabels'} // java::lang::Object::jload('org::allbinary::string::CommonLabels'))->getInstance()->{START})->append(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->toString($selectedRtsFormInput))), $self, "setSelectedRtsFormInput");
        $self->SUPER::setSelectedRtsFormInput($selectedRtsFormInput);
        $self->setSelectedRtsLayer(($java::lang::Object::jloaded{'org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'} // java::lang::Object::jload('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'))->getNullInstance());
}


sub updateFormForLayer {
    my ($self, $rtsLayer) = @_;
    return $self->SUPER::updateFormForLayer(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::RTSLayer'))) && __PACKAGE__->can('SUPER::updateFormForLayer');
        my $scrollSelectionForm = $rtsLayer->getScrollSelectionForm();
        if (!java::lang::Object::jsame($scrollSelectionForm, ($java::lang::Object::jloaded{'org::allbinary::graphics::form::ScrollSelectionForm'} // java::lang::Object::jload('org::allbinary::graphics::form::ScrollSelectionForm'))->getNullScrollSelectionForm())
             && java::lang::Object::jsame(do { my $jc = $self->getRtsPlayerLayerInterface()->getGroupInterface()->[0]; $jc }, $rtsLayer->getGroupInterface()->[0])
            ) {
            $self->updateForm($scrollSelectionForm, $rtsLayer->getRTSFormInput());
            $self->getSelectedBuildingPlayerGameInput()->setSelectedRTSLayer(($java::lang::Object::jloaded{'org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'} // java::lang::Object::jload('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'))->getNullInstance());
            $self->setSelectedRtsLayer($rtsLayer);
        } else {
            $self->getRtsPlayerLayerInterface()->setCurrentScrollSelectionForm($self->getRtsPlayerLayerInterface()->getBuildingScrollSelectionForm());
            $self->setSelectedRtsFormInput($self->getRtsPlayerLayerInterface()->getRTSFormInput());
            $self->getSelectedBuildingPlayerGameInput()->setSelectedRTSLayer(($java::lang::Object::jloaded{'org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'} // java::lang::Object::jload('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'))->getNullInstance());
        }
}


sub updateForm {
    my ($self, $scrollSelectionForm, $rtfFormInput) = @_;
    return $self->SUPER::updateForm(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::graphics::form::ScrollSelectionForm')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::input::form::RTSFormInput'))) && __PACKAGE__->can('SUPER::updateForm');
        $self->getRtsPlayerLayerInterface()->setCurrentScrollSelectionForm($scrollSelectionForm);
        $self->setSelectedRtsFormInput($rtfFormInput);
}


# throws Exception
sub setSelectedRTSLayer {
    my ($self, $rtSLayer, $geographicMapCellPosition) = @_;
    return $self->SUPER::setSelectedRTSLayer(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::media::graphics::geography::map::GeographicMapCellPosition'))) && __PACKAGE__->can('SUPER::setSelectedRTSLayer');
        if (!java::lang::Object::jsame($rtSLayer, ($java::lang::Object::jloaded{'org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'} // java::lang::Object::jload('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'))->getNullInstance())
             && !java::lang::Object::jsame(do { my $jc = $self->getRtsPlayerLayerInterface()->getGroupInterface()->[0]; $jc }, $rtSLayer->getGroupInterface()->[0])
            ) {
            $self->getRtsPlayerLayerInterface()->add(($java::lang::Object::jloaded{'org::allbinary::media::audio::ErrorSound'} // java::lang::Object::jload('org::allbinary::media::audio::ErrorSound'))->getInstance());
            ($java::lang::Object::jloaded{'org::allbinary::game::layer::hud::event::GameNotificationEventHandler'} // java::lang::Object::jload('org::allbinary::game::layer::hud::event::GameNotificationEventHandler'))->getInstance()->fireEvent($self->{notYoursGameNotificationEvent});
            return;
        }
        my $gameCanvas = $self->getGameCanvas();
        if (!java::lang::Object::jsame($rtSLayer, ($java::lang::Object::jloaded{'org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'} // java::lang::Object::jload('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'))->getNullInstance())
            ) {
            $self->getRtsPlayerLayerInterface()->add(($java::lang::Object::jloaded{'org::allbinary::media::audio::SelectBuildingSound'} // java::lang::Object::jload('org::allbinary::media::audio::SelectBuildingSound'))->getInstance());
            my $rtsLayer = $rtSLayer;
            $rtsLayer->select();
            $self->updateFormForLayer($rtsLayer);
            if (java::lang::Object::jsame($gameCanvas->getGameState(), $self->{gameStateFactory}->{PLAYING_GAME_STATE})
            ) {
                if ($rtsLayer->isSelfUpgradeable()) {
                    $gameCanvas->updateCurrentTouchInputFactory(($java::lang::Object::jloaded{'org::allbinary::input::motion::button::RTSTouchButtonsBuilder'} // java::lang::Object::jload('org::allbinary::input::motion::button::RTSTouchButtonsBuilder'))->new());
                } else {
                    $gameCanvas->updateCurrentTouchInputFactory(($java::lang::Object::jloaded{'org::allbinary::input::motion::button::NoBuildingSelectedTouchButtonsBuilder'} // java::lang::Object::jload('org::allbinary::input::motion::button::NoBuildingSelectedTouchButtonsBuilder'))->new());
                }
            } else {
                my $endLevelTouchButtonsBuilder = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::EndLevelTouchButtonsBuilder'} // java::lang::Object::jload('org::allbinary::input::motion::button::EndLevelTouchButtonsBuilder'))->new();
                if (defined($self->{touchButtonsBuilderFactory})) {
                    $endLevelTouchButtonsBuilder->add($self->{touchButtonsBuilderFactory}->getInstance());
                }
                $gameCanvas->updateCurrentTouchInputFactory($endLevelTouchButtonsBuilder);
            }
        } else {
            $self->{logUtil}->putF("Set Player Default Form", $self, "setSelectedRTSLayer");
            $self->getRtsPlayerLayerInterface()->setCurrentScrollSelectionForm($self->getRtsPlayerLayerInterface()->getBuildingScrollSelectionForm());
            $self->setSelectedRtsFormInput($self->getRtsPlayerLayerInterface()->getRTSFormInput());
            $self->getSelectedBuildingPlayerGameInput()->setSelectedRTSLayer(($java::lang::Object::jloaded{'org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'} // java::lang::Object::jload('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'))->getNullInstance());
            if (java::lang::Object::jsame($gameCanvas->getGameState(), $self->{gameStateFactory}->{PLAYING_GAME_STATE})
            ) {
                $gameCanvas->updateCurrentTouchInputFactory(($java::lang::Object::jloaded{'org::allbinary::input::motion::button::NoBuildingSelectedTouchButtonsBuilder'} // java::lang::Object::jload('org::allbinary::input::motion::button::NoBuildingSelectedTouchButtonsBuilder'))->new());
            } else {
                my $endLevelNoBuildingSelectedTouchButtonsBuilder = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::EndLevelNoBuildingSelectedTouchButtonsBuilder'} // java::lang::Object::jload('org::allbinary::input::motion::button::EndLevelNoBuildingSelectedTouchButtonsBuilder'))->new();
                if (defined($self->{touchButtonsBuilderFactory})) {
                    $endLevelNoBuildingSelectedTouchButtonsBuilder->add($self->{touchButtonsBuilderFactory}->getInstance());
                }
                $gameCanvas->updateCurrentTouchInputFactory($endLevelNoBuildingSelectedTouchButtonsBuilder);
            }
        }
        $self->getSelectedRtsFormInput()->setSelectedGeographicCellPosition($geographicMapCellPosition);
        $self->getSelectedBuildingPlayerGameInput()->setSelectedRTSLayer($rtSLayer);
        $self->updatePaintable();
}


sub updatePaintable {
    my ($self) = @_;
    return $self->SUPER::updatePaintable(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::updatePaintable');
        my $list = $self->getSelectedBuildingPlayerGameInput()->getSelectedBasicArrayList();
        if ($list->size() > 1) {
            my $geographicMapCompositeInterface = $self->getGameCanvas();
            my $geographicMapInterface = $geographicMapCompositeInterface->getGeographicMapInterface()->[0];
            $self->{multiSelectPaintable}->setBasicColorP($geographicMapInterface->getForegroundBasicColor());
            $self->{multiSelectPaintable}->update($list);
            $self->getRTSLayerInfoPaintable()->updateRTSLayerInfoSelection($self->{multiSelectPaintable});
        } elsif ($list->size() == 1) {
            my $rtsLayer = $list->get(0);
            $self->getRTSLayerInfoPaintable()->updateRTSLayerInfoSelection($rtsLayer->createHudPaintable());
        } else {
            $self->getRTSLayerInfoPaintable()->updateRTSLayerInfoInit(($java::lang::Object::jloaded{'org::allbinary::graphics::paint::NullInitUpdatePaintable'} // java::lang::Object::jload('org::allbinary::graphics::paint::NullInitUpdatePaintable'))->getInstance());
        }
}


sub paint {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
        $self->SUPER::paint($graphics);
        if (!java::lang::Object::jsame(do { my $jc = $self->{startPoint}; $jc }, ($java::lang::Object::jloaded{'org::allbinary::graphics::PointFactory'} // java::lang::Object::jload('org::allbinary::graphics::PointFactory'))->getInstance()->{ZERO_ZERO})
             && !java::lang::Object::jsame(do { my $jc = $self->{endPoint}; $jc }, ($java::lang::Object::jloaded{'org::allbinary::graphics::PointFactory'} // java::lang::Object::jload('org::allbinary::graphics::PointFactory'))->getInstance()->{ZERO_ZERO})
            ) {
            $graphics->setColor(int(($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{RED} // java::lang::Object::jnpe()));
            my $rectX1 = $self->{startPoint}->getX();
            my $rectY1 = $self->{startPoint}->getY();
            my $rectX2 = $self->{endPoint}->getX();
            my $rectY2 = $self->{endPoint}->getY();
            if ($rectX1 > $rectX2) {
                $rectX2 = $rectX1;
                $rectX1 = $self->{endPoint}->getX();
            }
            if ($rectY1 > $rectY2) {
                $rectY2 = $rectY1;
                $rectY1 = $self->{endPoint}->getY();
            }
            $graphics->drawRect($rectX1, $rectY1, (((($rectX2 - $rectX1) & 4294967295) ^ 2147483648) - 2147483648), (((($rectY2 - $rectY1) & 4294967295) ^ 2147483648) - 2147483648));
        }
}


sub onMotionGestureEvent {
    my ($self, $motionGestureEvent) = @_;
    return $self->SUPER::onMotionGestureEvent(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent'))) && __PACKAGE__->can('SUPER::onMotionGestureEvent');
        $self->getMotionGestureInputList()->add($motionGestureEvent);
}


sub onScrolledMotionGestureEvent {
    my ($self, $motionGestureEvent) = @_;
    return $self->SUPER::onScrolledMotionGestureEvent(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent'))) && __PACKAGE__->can('SUPER::onScrolledMotionGestureEvent');
}


sub getSelectedRtsLayer {
    my ($self) = @_;
    return $self->SUPER::getSelectedRtsLayer(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getSelectedRtsLayer');
        return $self->{selectedRtsLayer};
}


sub setSelectedRtsLayer {
    my ($self, $selectedRtsLayer) = @_;
    return $self->SUPER::setSelectedRtsLayer(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'))) && __PACKAGE__->can('SUPER::setSelectedRtsLayer');
        $self->{selectedRtsLayer} = $selectedRtsLayer;
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::game::input::form::RTSFormInput ();
# lazy: use org::allbinary::game::layer::MultiSelectPaintable ();
# lazy: use org::allbinary::game::layer::RTSGameStrings ();
# lazy: use org::allbinary::game::layer::RTSLayer ();
# lazy: use org::allbinary::game::layer::RTSLayerInfoPaintable ();
# lazy: use org::allbinary::game::layer::RTSPlayerLayerInterface ();
# lazy: use org::allbinary::game::state::GameStateFactory ();
# lazy: use org::allbinary::input::motion::button::EndLevelNoBuildingSelectedTouchButtonsBuilder ();
# lazy: use org::allbinary::input::motion::button::EndLevelTouchButtonsBuilder ();
# lazy: use org::allbinary::input::motion::button::NoBuildingSelectedTouchButtonsBuilder ();
# lazy: use org::allbinary::input::motion::button::RTSTouchButtonsBuilder ();
# lazy: use org::allbinary::media::audio::SelectBuildingSound ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::java::bool::BooleanFactory ();
# lazy: use org::allbinary::game::displayable::canvas::AllBinaryGameCanvas ();
# lazy: use org::allbinary::game::layer::AllBinaryGameLayerManager ();
# lazy: use org::allbinary::game::layer::hud::event::GameNotificationEvent ();
# lazy: use org::allbinary::game::layer::hud::event::GameNotificationEventHandler ();
# lazy: use org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer ();
# lazy: use org::allbinary::graphics::GPoint ();
# lazy: use org::allbinary::graphics::PointFactory ();
# lazy: use org::allbinary::graphics::color::BasicColorFactory ();
# lazy: use org::allbinary::graphics::form::ScrollSelectionForm ();
# lazy: use org::allbinary::graphics::form::item::ABCustomItem ();
# lazy: use org::allbinary::graphics::paint::NullInitUpdatePaintable ();
# lazy: use org::allbinary::input::motion::button::TouchButtonsBuilderFactory ();
# lazy: use org::allbinary::input::motion::gesture::MotionGestureInput ();
# lazy: use org::allbinary::input::motion::gesture::TouchMotionGestureFactory ();
use org::allbinary::input::motion::gesture::observer::BaseMotionGestureEventListener ();
# lazy: use org::allbinary::input::motion::gesture::observer::BasicMotionGesturesHandler ();
# lazy: use org::allbinary::input::motion::gesture::observer::MotionGestureEvent ();
# lazy: use org::allbinary::layer::AllBinaryLayerManager ();
# lazy: use org::allbinary::logic::math::SmallIntegerSingletonFactory ();
# lazy: use org::allbinary::string::CommonLabels ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::math::RectangleCollisionUtil ();
# lazy: use org::allbinary::media::audio::ErrorSound ();
# lazy: use org::allbinary::media::graphics::geography::map::BasicGeographicMap ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellPosition ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCompositeInterface ();
# lazy: use org::allbinary::view::ViewPositionBase ();
use org::allbinary::game::input::RTSPlayerGameInput ();

1;

