#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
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

package org::allbinary::game::init::BaseGameInitialization;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::game::init::GameInitializationInterface';

tie our $NULL_BASE_GAME_INITIALIZATION, 'java::lang::LazyStatic', sub { 'org::allbinary::game::init::BaseGameInitialization'->new([(undef) x (0)], 0) };

sub _init_fields {
    my ($self) = @_;
    $self->{resourceInitializationArray} = undef unless exists $self->{resourceInitializationArray};
    $self->{portion} = 0 unless exists $self->{portion};
    $self->{initialized} = 0 unless exists $self->{initialized};
    $self->{EARLY_RESOURCES} = 0;
    $self->{GAME_RESOURCES} = 1;
    $self->{EARLY_CHANGABLE_RESOURCES} = 2;
    $self->{GAME_CHANGABLE_RESOURCES} = 3;
    $self->{gameInitialized} = 0 unless exists $self->{gameInitialized};
    $self->{allLoaded} = 0 unless exists $self->{allLoaded};
}


sub new {
    my ($class, $resourceInitializationArray, $portion) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{resourceInitializationArray} = $resourceInitializationArray;
        $self->{portion} = $portion;
    return $self;
}


# throws Exception
sub initKey {
    my ($self, $portion) = @_;
}


# throws Exception
sub initKeyMapping {
    my ($self, $abeClientInformation, $portion) = @_;
        if (($java::lang::Object::jloaded{'org::allbinary::game::configuration::event::ChangedGameFeatureListener'} // java::lang::Object::jload('org::allbinary::game::configuration::event::ChangedGameFeatureListener'))->getInstance()->isChangedFeature(($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::InputFeatureFactory'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::InputFeatureFactory'))->getInstance()->{INPUT_MAPPING})) {
            ($java::lang::Object::jloaded{'org::allbinary::game::input::PlatformInputMappingFactory'} // java::lang::Object::jload('org::allbinary::game::input::PlatformInputMappingFactory'))->getInstance()->getPersistentInputMappingInstance()->init($abeClientInformation);
            ($java::lang::Object::jloaded{'org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'} // java::lang::Object::jload('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'))->getInstance()->addNormalPortion(50, "Game Keys");
            ($java::lang::Object::jloaded{'org::allbinary::game::configuration::event::ChangedGameFeatureListener'} // java::lang::Object::jload('org::allbinary::game::configuration::event::ChangedGameFeatureListener'))->getInstance()->remove(($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::InputFeatureFactory'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::InputFeatureFactory'))->getInstance()->{INPUT_MAPPING});
        }
}


# throws Exception
sub init {
    my ($self, $abeClientInformation, $commandListener, $level) = @_;
        my $resourceLoadingLevelFactory = ($java::lang::Object::jloaded{'org::allbinary::game::resource::ResourceLoadingLevelFactory'} // java::lang::Object::jload('org::allbinary::game::resource::ResourceLoadingLevelFactory'))->getInstance();
        if (!($self->isInitialized()) && ($level == $resourceLoadingLevelFactory->{LOAD_ALL}->getLevel() || $level == $resourceLoadingLevelFactory->{LOAD_EARLY}->getLevel())) {
            my $localPortion = 40;
            if ($level == $resourceLoadingLevelFactory->{LOAD_EARLY}->getLevel()) {
                $localPortion = 8;
            }
            $self->setInitialized(1);
            $self->initKey($self->getPortion());
            $self->initKeyMapping($abeClientInformation, $self->getPortion());
            ($java::lang::Object::jloaded{'org::allbinary::game::input::event::GameKeyEventFactory'} // java::lang::Object::jload('org::allbinary::game::input::event::GameKeyEventFactory'))->getInstance()->init();
            my $progressCanvas = ($java::lang::Object::jloaded{'org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'} // java::lang::Object::jload('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'))->getInstance();
            $progressCanvas->addNormalPortion($localPortion, "Game Key Events");
            ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::BasicTouchInputFactory'} // java::lang::Object::jload('org::allbinary::input::motion::button::BasicTouchInputFactory'))->getInstance()->init(($java::lang::Object::jloaded{'org::allbinary::game::input::PlatformInputMappingFactory'} // java::lang::Object::jload('org::allbinary::game::input::PlatformInputMappingFactory'))->getInstance()->getPersistentInputMappingInstance()->getInputMapping());
            ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::CancelTouchButtonInputFactory'} // java::lang::Object::jload('org::allbinary::input::motion::button::CancelTouchButtonInputFactory'))->getInstance();
            $progressCanvas->addNormalPortion($localPortion, "Touch Input");
            ($java::lang::Object::jloaded{'org::allbinary::input::motion::CompleteMotionGestureInputToGameMotionGestureInput'} // java::lang::Object::jload('org::allbinary::input::motion::CompleteMotionGestureInputToGameMotionGestureInput'))->getInstance()->init();
            $progressCanvas->addNormalPortion($localPortion, "Motion Input");
            ($java::lang::Object::jloaded{'org::allbinary::image::GameFeatureImageCacheFactory'} // java::lang::Object::jload('org::allbinary::image::GameFeatureImageCacheFactory'))->init();
            $progressCanvas->addNormalPortion($localPortion, "Image Cache");
            $self->{resourceInitializationArray}->[$self->{EARLY_RESOURCES}]->init();
        }
}


# throws Exception
sub resourceInitialization {
    my ($self, $level) = @_;
        my $resourceLoadingLevelFactory = ($java::lang::Object::jloaded{'org::allbinary::game::resource::ResourceLoadingLevelFactory'} // java::lang::Object::jload('org::allbinary::game::resource::ResourceLoadingLevelFactory'))->getInstance();
        if ($self->resourceAnimationChange() && $level == $resourceLoadingLevelFactory->{LOAD_EARLY}->getLevel()) {
            $self->clearResources();
            $self->{resourceInitializationArray}->[$self->{EARLY_CHANGABLE_RESOURCES}]->init();
        }
        if ($self->resourceAnimationChange() && $level == $resourceLoadingLevelFactory->{LOAD_ALL}->getLevel()) {
            if ($self->{allLoaded}) {
                $self->clearResources();
            }
            if (($java::lang::Object::jloaded{'org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory'} // java::lang::Object::jload('org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory'))->getInstance()->getList()->size() == 0) {
                $self->{resourceInitializationArray}->[$self->{EARLY_CHANGABLE_RESOURCES}]->init();
            }
            $self->{resourceInitializationArray}->[$self->{GAME_CHANGABLE_RESOURCES}]->init();
            $self->{allLoaded} = 1;
        }
}


sub resourceAnimationChange {
    my ($self) = @_;
        my $changedGameFeatureListener = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::event::ChangedGameFeatureListener'} // java::lang::Object::jload('org::allbinary::game::configuration::event::ChangedGameFeatureListener'))->getInstance();
        my $gameConfigurationCentral = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::GameConfigurationCentral'} // java::lang::Object::jload('org::allbinary::game::configuration::GameConfigurationCentral'))->getInstance();
        if ($changedGameFeatureListener->isChangedGameConfiguration($gameConfigurationCentral->{SCALE})) {
            return 1;
        }
        if (($java::lang::Object::jloaded{'org::allbinary::game::configuration::event::ChangedGameFeatureListener'} // java::lang::Object::jload('org::allbinary::game::configuration::event::ChangedGameFeatureListener'))->getInstance()->isChangedFeature(($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::MainFeatureFactory'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::MainFeatureFactory'))->getInstance()->{STATIC})) {
            return 1;
        }
        return 0;
}


sub clearResources {
    my ($self) = @_;
        $self->{allLoaded} = 0;
        ($java::lang::Object::jloaded{'org::allbinary::image::GameFeatureImageCacheFactory'} // java::lang::Object::jload('org::allbinary::image::GameFeatureImageCacheFactory'))->releaseAll();
        my $featuredAnimationInterfaceFactoryInterfaceFactory = ($java::lang::Object::jloaded{'org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory'} // java::lang::Object::jload('org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory'))->getInstance();
        $featuredAnimationInterfaceFactoryInterfaceFactory->clear();
        ($java::lang::Object::jloaded{'org::allbinary::game::resource::FeaturedResourceRelativeRelationshipFactory'} // java::lang::Object::jload('org::allbinary::game::resource::FeaturedResourceRelativeRelationshipFactory'))->getInstance()->clear();
}


sub setGameInitialized {
    my ($self, $gameInitialized) = @_;
        $self->{gameInitialized} = $gameInitialized;
}


sub isGameInitialized {
    my ($self) = @_;
        return $self->{gameInitialized};
}


sub getPortion {
    my ($self) = @_;
        return $self->{portion};
}


sub setInitialized {
    my ($self, $initialized) = @_;
        $self->{initialized} = $initialized;
}


sub isInitialized {
    my ($self) = @_;
        return $self->{initialized};
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::CommandListener ();
# lazy: use org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory ();
# lazy: use org::allbinary::game::configuration::GameConfigurationCentral ();
# lazy: use org::allbinary::game::configuration::event::ChangedGameFeatureListener ();
# lazy: use org::allbinary::game::configuration::feature::InputFeatureFactory ();
# lazy: use org::allbinary::game::configuration::feature::MainFeatureFactory ();
# lazy: use org::allbinary::game::input::PlatformInputMappingFactory ();
# lazy: use org::allbinary::game::input::event::GameKeyEventFactory ();
# lazy: use org::allbinary::game::resource::FeaturedResourceRelativeRelationshipFactory ();
# lazy: use org::allbinary::game::resource::ResourceInitialization ();
# lazy: use org::allbinary::game::resource::ResourceLoadingLevelFactory ();
# lazy: use org::allbinary::graphics::canvas::transition::progress::ProgressCanvas ();
# lazy: use org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory ();
# lazy: use org::allbinary::image::GameFeatureImageCacheFactory ();
# lazy: use org::allbinary::input::motion::CompleteMotionGestureInputToGameMotionGestureInput ();
# lazy: use org::allbinary::input::motion::button::BasicTouchInputFactory ();
# lazy: use org::allbinary::input::motion::button::CancelTouchButtonInputFactory ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
use org::allbinary::game::init::GameInitializationInterface ();

1;

