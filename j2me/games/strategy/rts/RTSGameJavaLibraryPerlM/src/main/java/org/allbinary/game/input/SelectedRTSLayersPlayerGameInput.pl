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

package org::allbinary::game::input::SelectedRTSLayersPlayerGameInput;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::input::PlayerGameInput';


sub _init_fields {
    my ($self) = @_;
    $self->{inputProcessorArray} = [(undef) x (($java::lang::Object::jloaded{'org::allbinary::game::input::InputFactory'} // java::lang::Object::jload('org::allbinary::game::input::InputFactory'))->getInstance()->{MAX})];
    $self->{list} = undef unless exists $self->{list};
    $self->{isSingleKeyProcessing} = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::Features'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::Features'))->getInstance()->isFeature(($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::InputFeatureFactory'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::InputFeatureFactory'))->getInstance()->{SINGLE_KEY_REPEAT_PRESS}) || ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::Features'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::Features'))->getInstance()->isFeature(($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::InputFeatureFactory'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::InputFeatureFactory'))->getInstance()->{SINGLE_KEY_PRESS});
    $self->{selectedRTSLayersList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    $self->{preSelectedRTSLayersList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    $self->{paintSelectedRTSLayersList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListUtil'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListUtil'))->getInstance()->getImmutableInstance();
    $self->{rtsPlayerLayerInterface} = undef unless exists $self->{rtsPlayerLayerInterface};
    $self->{selectRTSLayerVisitorInterface} = undef unless exists $self->{selectRTSLayerVisitorInterface};
    $self->{upgradeGameNotificationEvent} = undef unless exists $self->{upgradeGameNotificationEvent};
    $self->{noMoneyGameNotificationEvent} = undef unless exists $self->{noMoneyGameNotificationEvent};
    $self->{downgradeGameNotificationEvent} = undef unless exists $self->{downgradeGameNotificationEvent};
}


sub new {
    my ($class, $towerInfoPaintable, $rtsPlayerLayerInterface, $list, $playerInputId, $selectRTSLayerVisitorFactoryInterface) = @_;
    @{$java::lang::Object::jpre{$class}}{'isSingleKeyProcessing'} = (0); my $self = $class->SUPER::new($list, ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new(), $playerInputId);
    _init_fields($self);
        # super(...) made $self above
        $self->initInputProcessors();
        $self->{rtsPlayerLayerInterface} = $rtsPlayerLayerInterface;
        $self->{list} = $list;
        $self->{selectRTSLayerVisitorInterface} = $selectRTSLayerVisitorFactoryInterface->create($self);
        my $smallIntegerSingletonFactory = ($java::lang::Object::jloaded{'org::allbinary::logic::math::SmallIntegerSingletonFactory'} // java::lang::Object::jload('org::allbinary::logic::math::SmallIntegerSingletonFactory'))->getInstance();
        my $basicColorFactory = ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance();
        $self->{upgradeGameNotificationEvent} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::hud::event::GameNotificationEvent'} // java::lang::Object::jload('org::allbinary::game::layer::hud::event::GameNotificationEvent'))->new($self, ($java::lang::Object::jloaded{'org::allbinary::game::layer::RTSGameStrings'} // java::lang::Object::jload('org::allbinary::game::layer::RTSGameStrings'))->getInstance()->{UPGRADE}, $smallIntegerSingletonFactory->getAt(2), $basicColorFactory->{PINK}, ($java::lang::Object::jloaded{'org::allbinary::logic::java::bool::BooleanFactory'} // java::lang::Object::jload('org::allbinary::logic::java::bool::BooleanFactory'))->getInstance()->{FALSE});
        $self->{noMoneyGameNotificationEvent} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::hud::event::GameNotificationEvent'} // java::lang::Object::jload('org::allbinary::game::layer::hud::event::GameNotificationEvent'))->new($self, ($java::lang::Object::jloaded{'org::allbinary::game::layer::RTSGameStrings'} // java::lang::Object::jload('org::allbinary::game::layer::RTSGameStrings'))->getInstance()->{NO_MONEY}, $smallIntegerSingletonFactory->getAt(2), $basicColorFactory->{PINK}, ($java::lang::Object::jloaded{'org::allbinary::logic::java::bool::BooleanFactory'} // java::lang::Object::jload('org::allbinary::logic::java::bool::BooleanFactory'))->getInstance()->{FALSE});
        $self->{downgradeGameNotificationEvent} = ($java::lang::Object::jloaded{'org::allbinary::game::layer::hud::event::GameNotificationEvent'} // java::lang::Object::jload('org::allbinary::game::layer::hud::event::GameNotificationEvent'))->new($self, ($java::lang::Object::jloaded{'org::allbinary::game::layer::RTSGameStrings'} // java::lang::Object::jload('org::allbinary::game::layer::RTSGameStrings'))->getInstance()->{DOWNGRADE}, $smallIntegerSingletonFactory->getAt(2), $basicColorFactory->{PINK}, ($java::lang::Object::jloaded{'org::allbinary::logic::java::bool::BooleanFactory'} // java::lang::Object::jload('org::allbinary::logic::java::bool::BooleanFactory'))->getInstance()->{FALSE});
    return $self;
}


# throws Exception
sub setAllBinaryGameLayerManager {
    my ($self, $allBinaryGameLayerManager) = @_;
    return $self->SUPER::setAllBinaryGameLayerManager(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::AllBinaryGameLayerManager'))) && __PACKAGE__->can('SUPER::setAllBinaryGameLayerManager');
        my $geographicMapCompositeInterface = $allBinaryGameLayerManager;
        my $geographicMapInterface = $geographicMapCompositeInterface->getGeographicMapInterface()->[0];
        $self->{upgradeGameNotificationEvent}->setBasicColorP($geographicMapInterface->getForegroundBasicColor());
        $self->{noMoneyGameNotificationEvent}->setBasicColorP($geographicMapInterface->getForegroundBasicColor());
        $self->{downgradeGameNotificationEvent}->setBasicColorP($geographicMapInterface->getForegroundBasicColor());
}


sub isSelected {
    my ($self, $rtsLayer) = @_;
    return $self->SUPER::isSelected(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::RTSLayer'))) && __PACKAGE__->can('SUPER::isSelected');
        if ($self->{selectedRTSLayersList}->contains($rtsLayer)) {
            return 1;
        } else {
            return 0;
        }
}


# throws Exception
sub upgrade {
    my ($self) = @_;
    return $self->SUPER::upgrade(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::upgrade');
        my $anyChanged = 0;
        for (my $index = (((($self->{selectedRTSLayersList}->size() - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
            my $rtsLayer = $self->{selectedRTSLayersList}->get($index);
            if ($rtsLayer->isUpgradeable()) {
                my $capital = $self->{rtsPlayerLayerInterface}->getCapital();
                my $upgradeCost = $rtsLayer->getUpgradeCost();
                if ($upgradeCost <= $capital->getTotalMoney()) {
                    $anyChanged = 1;
                    $self->{rtsPlayerLayerInterface}->add(($java::lang::Object::jloaded{'org::allbinary::media::audio::UpgradeSound'} // java::lang::Object::jload('org::allbinary::media::audio::UpgradeSound'))->getInstance());
                    $rtsLayer->upgrade();
                    $capital->removeMoney($upgradeCost);
                    if (!($self->{rtsPlayerLayerInterface}->implmentsArtificialIntelligenceCompositeInterface())) {
                        ($java::lang::Object::jloaded{'org::allbinary::game::layer::hud::event::GameNotificationEventHandler'} // java::lang::Object::jload('org::allbinary::game::layer::hud::event::GameNotificationEventHandler'))->getInstance()->fireEvent($self->{upgradeGameNotificationEvent});
                    }
                } else {
                    $self->{rtsPlayerLayerInterface}->add(($java::lang::Object::jloaded{'org::allbinary::media::audio::ErrorSound'} // java::lang::Object::jload('org::allbinary::media::audio::ErrorSound'))->getInstance());
                    if (!($self->{rtsPlayerLayerInterface}->implmentsArtificialIntelligenceCompositeInterface())) {
                        ($java::lang::Object::jloaded{'org::allbinary::game::layer::hud::event::GameNotificationEventHandler'} // java::lang::Object::jload('org::allbinary::game::layer::hud::event::GameNotificationEventHandler'))->getInstance()->fireEvent($self->{noMoneyGameNotificationEvent});
                    }
                }
            }
        }
        if ($anyChanged) {
            my $rtsPlayerGameInput = ($self->{rtsPlayerLayerInterface}->getPlayerGameInput());
            $rtsPlayerGameInput->updatePaintable();
        }
}


# throws Exception
sub downgrade {
    my ($self) = @_;
    return $self->SUPER::downgrade(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::downgrade');
        my $anyChanged = 0;
        for (my $index = $self->{selectedRTSLayersList}->size(); (--$index < -2147483648 ? ($index = 2147483647) : $index) >= 0; ) {
            my $rtsLayer = $self->{selectedRTSLayersList}->get($index);
            if ($rtsLayer->isDowngradeable()) {
                $anyChanged = 1;
                $self->{rtsPlayerLayerInterface}->add(($java::lang::Object::jloaded{'org::allbinary::media::audio::DowngradeSound'} // java::lang::Object::jload('org::allbinary::media::audio::DowngradeSound'))->getInstance());
                my $downgradeCost = $rtsLayer->getDowngradeCost();
                $rtsLayer->downgrade();
                my $capital = $self->{rtsPlayerLayerInterface}->getCapital();
                $capital->addMoney($downgradeCost);
                if (!($self->{rtsPlayerLayerInterface}->implmentsArtificialIntelligenceCompositeInterface())) {
                    ($java::lang::Object::jloaded{'org::allbinary::game::layer::hud::event::GameNotificationEventHandler'} // java::lang::Object::jload('org::allbinary::game::layer::hud::event::GameNotificationEventHandler'))->getInstance()->fireEvent($self->{downgradeGameNotificationEvent});
                }
            }
        }
        if ($anyChanged) {
            my $rtsPlayerGameInput = ($self->{rtsPlayerLayerInterface}->getPlayerGameInput());
            $rtsPlayerGameInput->updatePaintable();
        }
}


sub initInputProcessors {
    my ($self) = @_;
    return $self->SUPER::initInputProcessors(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::initInputProcessors');
        do { my $ja = $self->{inputProcessorArray}; my $ji = ($javax::microedition::lcdui::Canvas::KEY_NUM1 // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'KEY_NUM1')); $ja->[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::input::SelectedRTSLayersPlayerUpgradeGameInputProcessor'} // java::lang::Object::jload('org::allbinary::game::input::SelectedRTSLayersPlayerUpgradeGameInputProcessor'))->new($self) };
        do { my $ja = $self->{inputProcessorArray}; my $ji = ($javax::microedition::lcdui::Canvas::KEY_NUM3 // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'KEY_NUM3')); $ja->[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::input::SelectedRTSLayersPlayerDowngradeGameInputProcessor'} // java::lang::Object::jload('org::allbinary::game::input::SelectedRTSLayersPlayerDowngradeGameInputProcessor'))->new($self) };
        ($java::lang::Object::jloaded{'org::allbinary::game::input::GameInputProcessorUtil'} // java::lang::Object::jload('org::allbinary::game::input::GameInputProcessorUtil'))->init($self->{inputProcessorArray});
}


# throws Exception
sub processInputKey {
    my ($self, $key) = @_;
    return $self->SUPER::processInputKey(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::processInputKey');
        if (defined($self->{selectedRTSLayersList})) {
            $self->{inputProcessorArray}->[$key]->processEvent(($java::lang::Object::jloaded{'org::allbinary::game::layer::AllBinaryGameLayerManager'} // java::lang::Object::jload('org::allbinary::game::layer::AllBinaryGameLayerManager'))->getNullInstance(), ($org::allbinary::game::input::event::GameKeyEvent::NONE // java::lang::Object::jstatic('org::allbinary::game::input::event::GameKeyEvent', 'NONE')));
        }
}


# throws Exception
sub processInput {
    my ($self, $layerManager) = @_;
    return $self->SUPER::processInput(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayerManager'))) && __PACKAGE__->can('SUPER::processInput');
        try {
            my $size = $self->{list}->size();
            my $key = 0;
            for (my $index = 0; $index < $size; $index++) {
                my $gameKeyEvent = $self->{list}->get($index);
                $key = $gameKeyEvent->getKey();
                $self->processInputKey($key);
            }
            if ($self->{isSingleKeyProcessing}) {
                $self->clear();
            } else {
                $self->update();
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{gameInputStrings}->{PROCESS_INPUT}, $e);
            } else { die $jexception; }}
}


sub getSelectedBasicArrayList {
    my ($self) = @_;
    return $self->SUPER::getSelectedBasicArrayList(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getSelectedBasicArrayList');
        return $self->{selectedRTSLayersList};
}


sub addSelectedRTSLayer {
    my ($self, $selectedLayer) = @_;
    return $self->SUPER::addSelectedRTSLayer(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::RTSLayer'))) && __PACKAGE__->can('SUPER::addSelectedRTSLayer');
        $self->{paintSelectedRTSLayersList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListUtil'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListUtil'))->getInstance()->getImmutableInstance();
        if (java::lang::Object::jsame($selectedLayer, ($java::lang::Object::jloaded{'org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'} // java::lang::Object::jload('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'))->getNullInstance())
            ) {
            $self->deselectAll();
            $self->{selectedRTSLayersList}->clear();
        } else {
            if (!($self->{selectedRTSLayersList}->contains($selectedLayer))) {
                $self->{selectedRTSLayersList}->add($selectedLayer);
            }
        }
        $self->{paintSelectedRTSLayersList} = $self->{selectedRTSLayersList};
}


sub setSelectedRTSLayer {
    my ($self, $selectedLayer) = @_;
    return $self->SUPER::setSelectedRTSLayer(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'))) && __PACKAGE__->can('SUPER::setSelectedRTSLayer');
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append("Selected Layer: ");
        if (defined($selectedLayer)) {
            $stringBuffer->append($selectedLayer->getName());
        }
        $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "setSelectedRTSLayer");
        $self->{paintSelectedRTSLayersList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListUtil'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListUtil'))->getInstance()->getImmutableInstance();
        $self->{selectRTSLayerVisitorInterface}->visit($selectedLayer);
        $self->deselectAll();
        if ($self->{selectedRTSLayersList}->size() > 0) {
            $self->getPreSelectedRTSLayersList()->clear();
            my $tempList = $self->getPreSelectedRTSLayersList();
            $self->{preSelectedRTSLayersList} = $self->{selectedRTSLayersList};
            $self->{selectedRTSLayersList} = $tempList;
            $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append("Preselected: ")->append(java::lang::Object::jstring($self->{preSelectedRTSLayersList}))), $self, "setSelectedRTSLayer");
        }
        if (!java::lang::Object::jsame($selectedLayer, ($java::lang::Object::jloaded{'org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'} // java::lang::Object::jload('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'))->getNullInstance())
            ) {
            $self->{selectedRTSLayersList}->add($selectedLayer);
        }
        $self->{paintSelectedRTSLayersList} = $self->{selectedRTSLayersList};
}


sub getLastSelectedRtsLayer {
    my ($self) = @_;
    return $self->SUPER::getLastSelectedRtsLayer(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getLastSelectedRtsLayer');
        if ($self->isAnyRTSLayerSelected()) {
            return $self->{selectedRTSLayersList}->get((((($self->{selectedRTSLayersList}->size() - 1) & 4294967295) ^ 2147483648) - 2147483648));
        } else {
            return ($java::lang::Object::jloaded{'org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'} // java::lang::Object::jload('org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer'))->getNullInstance();
        }
}


sub selectAllPreselected {
    my ($self) = @_;
    return $self->SUPER::selectAllPreselected(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::selectAllPreselected');
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append("Select all Preselected: ");
        $stringBuffer->append(java::lang::Object::jstring($self->{preSelectedRTSLayersList}));
        $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "selectAllPreselected");
        for (my $index = (((($self->{preSelectedRTSLayersList}->size() - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
            my $rtsLayer = $self->{preSelectedRTSLayersList}->get($index);
            $rtsLayer->select();
        }
}


sub deselectAllPreselected {
    my ($self) = @_;
    return $self->SUPER::deselectAllPreselected(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::deselectAllPreselected');
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append("Deselect all Preselected: ");
        $stringBuffer->append(java::lang::Object::jstring($self->{preSelectedRTSLayersList}));
        $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "deselectAllPreselected");
        for (my $index = (((($self->{preSelectedRTSLayersList}->size() - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
            my $rtsLayer = $self->{preSelectedRTSLayersList}->get($index);
            $rtsLayer->deselect();
        }
        $self->{preSelectedRTSLayersList}->clear();
}


sub deselectAll {
    my ($self) = @_;
    return $self->SUPER::deselectAll(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::deselectAll');
        for (my $index = (((($self->{selectedRTSLayersList}->size() - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
            my $rtsLayer = $self->{selectedRTSLayersList}->get($index);
            $rtsLayer->deselect();
        }
}


sub isAnyRTSLayerSelected {
    my ($self) = @_;
    return $self->SUPER::isAnyRTSLayerSelected(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isAnyRTSLayerSelected');
        if ($self->{selectedRTSLayersList}->size() == 0) {
            return 0;
        }
        return 1;
}


sub getPaintSelectedRTSLayersList {
    my ($self) = @_;
    return $self->SUPER::getPaintSelectedRTSLayersList(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getPaintSelectedRTSLayersList');
        return $self->{paintSelectedRTSLayersList};
}


sub getPreSelectedRTSLayersList {
    my ($self) = @_;
    return $self->SUPER::getPreSelectedRTSLayersList(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getPreSelectedRTSLayersList');
        return $self->{preSelectedRTSLayersList};
}

use java::lang::Object ();
use javax::microedition::lcdui::Canvas ();
# lazy: use org::allbinary::game::layer::RTSGameStrings ();
# lazy: use org::allbinary::game::layer::RTSLayer ();
# lazy: use org::allbinary::game::layer::RTSLayerInfoPaintable ();
# lazy: use org::allbinary::game::layer::RTSPlayerLayerInterface ();
# lazy: use org::allbinary::game::layer::capital::Capital ();
# lazy: use org::allbinary::media::audio::DowngradeSound ();
# lazy: use org::allbinary::media::audio::UpgradeSound ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::util::BasicArrayListUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::java::bool::BooleanFactory ();
# lazy: use org::allbinary::game::configuration::feature::Features ();
# lazy: use org::allbinary::game::configuration::feature::InputFeatureFactory ();
use org::allbinary::game::input::event::GameKeyEvent ();
# lazy: use org::allbinary::game::layer::AllBinaryGameLayerManager ();
# lazy: use org::allbinary::game::layer::hud::event::GameNotificationEvent ();
# lazy: use org::allbinary::game::layer::hud::event::GameNotificationEventHandler ();
# lazy: use org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer ();
# lazy: use org::allbinary::graphics::color::BasicColorFactory ();
# lazy: use org::allbinary::layer::AllBinaryLayerManager ();
# lazy: use org::allbinary::logic::util::visitor::Visitor ();
# lazy: use org::allbinary::logic::math::SmallIntegerSingletonFactory ();
# lazy: use org::allbinary::media::audio::ErrorSound ();
# lazy: use org::allbinary::media::graphics::geography::map::BasicGeographicMap ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCompositeInterface ();
use org::allbinary::game::input::PlayerGameInput ();
# lazy: use org::allbinary::game::input::InputFactory ();
# lazy: use org::allbinary::game::input::SelectedRTSLayersPlayerUpgradeGameInputProcessor ();
# lazy: use org::allbinary::game::input::SelectedRTSLayersPlayerDowngradeGameInputProcessor ();
# lazy: use org::allbinary::game::input::GameInputProcessorUtil ();

1;

