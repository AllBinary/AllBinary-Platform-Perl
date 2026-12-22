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

package org::allbinary::game::combat::canvas::CombatGameCanvas;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::displayable::canvas::AllBinaryGameCanvas';

our $basicLayerProcessor = [(undef) x (0)];


sub new {
    my ($class, $cmdListener, $gameLayerManager, $highScoresFactoryInterface, $gameInitializationInterfaceFactoryInterface, $buffered) = @_;
    my $self = $class->SUPER::new($cmdListener, $gameLayerManager, $highScoresFactoryInterface, $gameInitializationInterfaceFactoryInterface, $buffered);
        # super(...) made $self above
    return $self;
}


sub CombatGameCanvas_init {
    my ($self) = @_;
    return $self->SUPER::CombatGameCanvas_init(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::CombatGameCanvas_init');
        ($java::lang::Object::jloaded{'org::allbinary::game::combat::destroy::event::DestroyEventCircularStaticPool'} // java::lang::Object::jload('org::allbinary::game::combat::destroy::event::DestroyEventCircularStaticPool'))->getInstance()->init($self);
        ($java::lang::Object::jloaded{'org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'} // java::lang::Object::jload('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'))->getInstance()->addNormalPortion(50, "Destroy Events");
}


# throws Exception
sub initApp {
    my ($self, $abeClientInformation) = @_;
    return $self->SUPER::initApp(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::system::security::licensing::AbeClientInformationInterface'))) && __PACKAGE__->can('SUPER::initApp');
        $self->CombatGameCanvas_init();
        $self->SUPER::initApp($abeClientInformation);
}


sub initConfigurablePortion {
    my ($self, $portion) = @_;
    return $self->SUPER::initConfigurablePortion(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::initConfigurablePortion');
        ($java::lang::Object::jloaded{'org::allbinary::game::combat::destroy::DestroyedLayerProcessor'} // java::lang::Object::jload('org::allbinary::game::combat::destroy::DestroyedLayerProcessor'))->init();
        ($java::lang::Object::jloaded{'org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'} // java::lang::Object::jload('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'))->getInstance()->addNormalPortion($portion, "Basic Processors");
        my $features = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::Features'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::Features'))->getInstance();
        my $gameFeatureFactory = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::GameFeatureFactory'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::GameFeatureFactory'))->getInstance();
        if ($features->isFeature($gameFeatureFactory->{DROPPED_ITEMS}) && $features->isFeature($gameFeatureFactory->{DROPPED_ITEMS_FROM_DEATH})) {
            $org::allbinary::game::combat::canvas::CombatGameCanvas::basicLayerProcessor = [(undef) x (2)];
            do { my $ja = $org::allbinary::game::combat::canvas::CombatGameCanvas::basicLayerProcessor; my $ji = 0; $ja->[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::combat::destroy::DestroyedLayerProcessor'} // java::lang::Object::jload('org::allbinary::game::combat::destroy::DestroyedLayerProcessor'))->getInstance() };
            do { my $ja = $org::allbinary::game::combat::canvas::CombatGameCanvas::basicLayerProcessor; my $ji = 1; $ja->[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::layer::drop::DropLayerProcessor'} // java::lang::Object::jload('org::allbinary::game::layer::drop::DropLayerProcessor'))->getInstance() };
        } else {
            $org::allbinary::game::combat::canvas::CombatGameCanvas::basicLayerProcessor = [(undef) x (1)];
            do { my $ja = $org::allbinary::game::combat::canvas::CombatGameCanvas::basicLayerProcessor; my $ji = 0; $ja->[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::combat::destroy::DestroyedLayerProcessor'} // java::lang::Object::jload('org::allbinary::game::combat::destroy::DestroyedLayerProcessor'))->getInstance() };
        }
}


# throws Exception
sub processPlayingGame {
    my ($self) = @_;
    return $self->SUPER::processPlayingGame(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::processPlayingGame');
        $self->SUPER::processPlayingGame();
        for (my $index = scalar(@{$org::allbinary::game::combat::canvas::CombatGameCanvas::basicLayerProcessor}); (--$index < -2147483648 ? ($index = 2147483647) : $index) >= 0; ) {
            $org::allbinary::game::combat::canvas::CombatGameCanvas::basicLayerProcessor->[$index]->process($self->{gameLayerManager});
        }
}


# throws Exception
sub cleanupGame {
    my ($self) = @_;
    return $self->SUPER::cleanupGame(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::cleanupGame');
        $self->SUPER::cleanupGame();
        for (my $index = scalar(@{$org::allbinary::game::combat::canvas::CombatGameCanvas::basicLayerProcessor}); (--$index < -2147483648 ? ($index = 2147483647) : $index) >= 0; ) {
            $org::allbinary::game::combat::canvas::CombatGameCanvas::basicLayerProcessor->[$index]->getList()->clear();
        }
        ($java::lang::Object::jloaded{'org::allbinary::game::layer::identification::GroupLayerManagerListener'} // java::lang::Object::jload('org::allbinary::game::layer::identification::GroupLayerManagerListener'))->getInstance()->clear();
        ($java::lang::Object::jloaded{'org::allbinary::game::layer::identification::GroupLayerManagerListener'} // java::lang::Object::jload('org::allbinary::game::layer::identification::GroupLayerManagerListener'))->getInstance()->log();
        ($java::lang::Object::jloaded{'org::allbinary::game::combat::destroy::event::DestroyedEventHandler'} // java::lang::Object::jload('org::allbinary::game::combat::destroy::event::DestroyedEventHandler'))->getInstance()->removeAllListeners();
        $self->cleanupManager();
}


# throws Exception
sub cleanupManager {
    my ($self) = @_;
    return $self->SUPER::cleanupManager(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::cleanupManager');
        $self->{gameLayerManager}->cleanup();
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::CommandListener ();
# lazy: use org::allbinary::game::combat::destroy::DestroyedLayerProcessor ();
# lazy: use org::allbinary::game::combat::destroy::event::DestroyEventCircularStaticPool ();
# lazy: use org::allbinary::game::combat::destroy::event::DestroyedEventHandler ();
# lazy: use org::allbinary::game::configuration::feature::Features ();
# lazy: use org::allbinary::game::configuration::feature::GameFeatureFactory ();
use org::allbinary::game::displayable::canvas::AllBinaryGameCanvas ();
# lazy: use org::allbinary::game::init::BasicBuildGameInitializerFactory ();
# lazy: use org::allbinary::game::layer::AllBinaryGameLayerManager ();
# lazy: use org::allbinary::game::layer::drop::DropLayerProcessor ();
# lazy: use org::allbinary::game::layer::identification::GroupLayerManagerListener ();
# lazy: use org::allbinary::game::score::HighScoresFactoryInterface ();
# lazy: use org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory ();
# lazy: use org::allbinary::layer::BasicLayerProcessor ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();

1;

