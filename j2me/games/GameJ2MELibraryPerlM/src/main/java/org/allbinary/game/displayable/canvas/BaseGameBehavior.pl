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

package org::allbinary::game::displayable::canvas::BaseGameBehavior;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::displayable::canvas::DemoGameBehavior';

tie our $instanceC, 'java::lang::LazyStatic', sub { 'org::allbinary::game::displayable::canvas::BaseGameBehavior'->new() };

sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::displayable::canvas::BaseGameBehavior::instanceC;
}


# throws Exception
sub init {
    my ($self) = @_;
    return $self->SUPER::init(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::init');
        my $gameAdState = ($java::lang::Object::jloaded{'org::allbinary::business::advertisement::GameAdStateFactory'} // java::lang::Object::jload('org::allbinary::business::advertisement::GameAdStateFactory'))->getInstance()->getCurrentInstance();
        $gameAdState->playingAdState();
}


sub pause {
    my ($self, $allBinaryGameCanvas) = @_;
    return $self->SUPER::pause(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::pause');
        my $features = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::Features'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::Features'))->getInstance();
        if ($features->isDefault(($java::lang::Object::jloaded{'org::allbinary::graphics::opengles::OpenGLFeatureFactory'} // java::lang::Object::jload('org::allbinary::graphics::opengles::OpenGLFeatureFactory'))->getInstance()->{OPENGL_AS_GAME_THREAD})) {
            my $currentDisplayableFactory = ($java::lang::Object::jloaded{'org::allbinary::graphics::opengles::CurrentDisplayableFactory'} // java::lang::Object::jload('org::allbinary::graphics::opengles::CurrentDisplayableFactory'))->getInstance();
            $currentDisplayableFactory->setRunnable($allBinaryGameCanvas->{gamePauseRunnable});
        }
}


sub unPause {
    my ($self, $allBinaryGameCanvas) = @_;
    return $self->SUPER::unPause(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::unPause');
        if (($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::Features'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::Features'))->getInstance()->isDefault(($java::lang::Object::jloaded{'org::allbinary::graphics::opengles::OpenGLFeatureFactory'} // java::lang::Object::jload('org::allbinary::graphics::opengles::OpenGLFeatureFactory'))->getInstance()->{OPENGL_AS_GAME_THREAD})) {
            my $currentDisplayableFactory = ($java::lang::Object::jloaded{'org::allbinary::graphics::opengles::CurrentDisplayableFactory'} // java::lang::Object::jload('org::allbinary::graphics::opengles::CurrentDisplayableFactory'))->getInstance();
            $currentDisplayableFactory->setRunnable($allBinaryGameCanvas->{gameRunnable});
            $currentDisplayableFactory->setDisplayable($allBinaryGameCanvas);
        }
}


# throws Exception
sub updateTouch {
    my ($self, $allBinaryGameCanvas) = @_;
    return $self->SUPER::updateTouch(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::updateTouch');
        $allBinaryGameCanvas->updateTouch2();
}


# throws Exception
sub updateScreenButtonPaintable {
    my ($self, $allBinaryGameCanvas) = @_;
    return $self->SUPER::updateScreenButtonPaintable(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::updateScreenButtonPaintable');
        $allBinaryGameCanvas->updateScreenButtonPaintable2();
}


# throws Exception
sub setGameState {
    my ($self, $allBinaryGameCanvas) = @_;
    return $self->SUPER::setGameState(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setGameState');
        $allBinaryGameCanvas->updateGameState();
}


sub removeAllGameKeyInputListeners {
    my ($self, $allBinaryGameCanvas) = @_;
    return $self->SUPER::removeAllGameKeyInputListeners(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::removeAllGameKeyInputListeners');
        $allBinaryGameCanvas->removeAllGameKeyInputListeners2();
}


# throws Exception
sub updateEndGameProcessor {
    my ($self, $allBinaryGameCanvas) = @_;
    return $self->SUPER::updateEndGameProcessor(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::updateEndGameProcessor');
        $allBinaryGameCanvas->updateEndGameProcessor2();
}


# throws Exception
sub buildGame {
    my ($self, $allBinaryGameCanvas) = @_;
    return $self->SUPER::buildGame(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::buildGame');
        $allBinaryGameCanvas->buildGame2();
}


# throws Exception
sub run {
    my ($self, $allBinaryGameCanvas) = @_;
    return $self->SUPER::run(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::run');
        $allBinaryGameCanvas->run2();
}


# throws Exception
sub setHighScore {
    my ($self, $abeClientInformation, $allBinaryGameCanvas, $name, $score, $autoSubmit, $isLast) = @_;
    return $self->SUPER::setHighScore(@_[1..$#_]) if (@_ != 7 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::system::security::licensing::AbeClientInformationInterface'))) && __PACKAGE__->can('SUPER::setHighScore');
        $allBinaryGameCanvas->setHighScore2($abeClientInformation, $name, $score, $autoSubmit, $isLast);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::business::advertisement::GameAdStateFactory ();
# lazy: use org::allbinary::game::GameAdState ();
# lazy: use org::allbinary::game::configuration::feature::Features ();
# lazy: use org::allbinary::graphics::opengles::CurrentDisplayableFactory ();
# lazy: use org::allbinary::graphics::opengles::OpenGLFeatureFactory ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
use org::allbinary::game::displayable::canvas::DemoGameBehavior ();

1;

