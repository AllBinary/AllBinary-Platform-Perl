# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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

package org::allbinary::game::layer::NullRTSLayer;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::layer::NullPathFindingLayer','org::allbinary::game::layer::RTSPlayerLayerInterface';

tie our $NULL_RTS_LAYER, 'java::lang::LazyStatic', sub { 'org::allbinary::game::layer::NullRTSLayer'->new() };

sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    return $self;
}


sub getName {
    my ($self) = @_;
    return $self->SUPER::getName(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getName');
        die ("RuntimeException");
}


# throws Exception
sub processInput {
    my ($self, $layerManager) = @_;
    return $self->SUPER::processInput(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayerManager'))) && __PACKAGE__->can('SUPER::processInput');
        die ("RuntimeException");
}


sub initInputProcessors {
    my ($self) = @_;
    return $self->SUPER::initInputProcessors(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::initInputProcessors');
        die ("RuntimeException");
}


sub getGameNotificationHud {
    my ($self) = @_;
    return $self->SUPER::getGameNotificationHud(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getGameNotificationHud');
        die ("RuntimeException");
}


sub getCurrentScrollSelectionForm {
    my ($self) = @_;
    return $self->SUPER::getCurrentScrollSelectionForm(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getCurrentScrollSelectionForm');
        die ("RuntimeException");
}


sub setCurrentScrollSelectionForm {
    my ($self, $currentScrollSelectionForm) = @_;
    return $self->SUPER::setCurrentScrollSelectionForm(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::graphics::form::ScrollSelectionForm'))) && __PACKAGE__->can('SUPER::setCurrentScrollSelectionForm');
        die ("RuntimeException");
}


sub getBuildingScrollSelectionForm {
    my ($self) = @_;
    return $self->SUPER::getBuildingScrollSelectionForm(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getBuildingScrollSelectionForm');
        die ("RuntimeException");
}


sub getPlayerGameInput {
    my ($self) = @_;
    return $self->SUPER::getPlayerGameInput(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getPlayerGameInput');
        die ("RuntimeException");
}


sub onEvent {
    my ($self, $eventObject) = @_;
    return $self->SUPER::onEvent(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::util::event::AllBinaryEventObject'))) && __PACKAGE__->can('SUPER::onEvent');
        die ("RuntimeException");
}


# throws Exception
sub onDestroyed {
    my ($self, $destroyedEvent) = @_;
    return $self->SUPER::onDestroyed(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::combat::destroy::event::DestroyedEvent'))) && __PACKAGE__->can('SUPER::onDestroyed');
        die ("RuntimeException");
}


# throws Exception
sub processTick {
    my ($self, $allBinaryLayerManager) = @_;
    return $self->SUPER::processTick(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayerManager'))) && __PACKAGE__->can('SUPER::processTick');
        die ("RuntimeException");
}


sub getCapital {
    my ($self) = @_;
    return $self->SUPER::getCapital(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getCapital');
        die ("RuntimeException");
}


sub getRTSFormInput {
    my ($self) = @_;
    return $self->SUPER::getRTSFormInput(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getRTSFormInput');
        return 'org::allbinary::game::input::form::NullRTSFormInputFactory'->getInstance();
}


sub add {
    my ($self, $sound) = @_;
    return $self->SUPER::add(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::media::audio::Sound'))) && __PACKAGE__->can('SUPER::add');
        die ("RuntimeException");
}


sub getPlayerOwnedRTSLayers {
    my ($self) = @_;
    return $self->SUPER::getPlayerOwnedRTSLayers(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getPlayerOwnedRTSLayers');
        die ("RuntimeException");
}


sub implmentsArtificialIntelligenceCompositeInterface {
    my ($self) = @_;
    return $self->SUPER::implmentsArtificialIntelligenceCompositeInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::implmentsArtificialIntelligenceCompositeInterface');
        die ("RuntimeException");
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use org::allbinary::game::ag::layer::hud::basic::notification::GameNotificationHud ();
use org::allbinary::game::combat::destroy::event::DestroyedEvent ();
use org::allbinary::game::input::PlayerGameInput ();
use org::allbinary::game::input::form::NullRTSFormInputFactory ();
use org::allbinary::game::input::form::RTSFormInput ();
use org::allbinary::game::layer::capital::Capital ();
use org::allbinary::graphics::form::ScrollSelectionForm ();
use org::allbinary::layer::AllBinaryLayerManager ();
use org::allbinary::logic::util::event::AllBinaryEventObject ();
use org::allbinary::media::audio::Sound ();
use org::allbinary::game::layer::NullPathFindingLayer ();
use org::allbinary::game::layer::RTSPlayerLayerInterface ();

1;

