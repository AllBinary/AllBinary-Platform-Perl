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

package org::allbinary::game::score::displayable::HighScoresCanvas;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::displayable::canvas::GameCommandCanvas','org::allbinary::game::score::HighScoresResultsListener';

our $NAME = "HighScoresCanvas";

sub _init_fields {
    my ($self) = @_;
    $self->{paintable} = ($java::lang::Object::jloaded{'org::allbinary::graphics::paint::NullPaintable'} // java::lang::Object::jload('org::allbinary::graphics::paint::NullPaintable'))->getInstance();
    $self->{highScoreCommandsFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::score::HighScoreCommandsFactory'} // java::lang::Object::jload('org::allbinary::game::score::HighScoreCommandsFactory'))->getInstance();
    $self->{waitPaintable} = ($java::lang::Object::jloaded{'org::allbinary::graphics::paint::SimpleTextPaintable'} // java::lang::Object::jload('org::allbinary::graphics::paint::SimpleTextPaintable'))->new($self->{commonStrings}->{PLEASE_WAIT_FOR_SERVER}, ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{WHITE});
    $self->{highScoresPaintable} = undef unless exists $self->{highScoresPaintable};
    $self->{highScoresFactoryInterface} = undef unless exists $self->{highScoresFactoryInterface};
    $self->{colorFillPaintable} = undef unless exists $self->{colorFillPaintable};
    $self->{highScoresHelper} = ($java::lang::Object::jloaded{'org::allbinary::game::score::HighScoresHelperBase'} // java::lang::Object::jload('org::allbinary::game::score::HighScoresHelperBase'))->new();
    $self->{gameInfo} = undef unless exists $self->{gameInfo};
    $self->{highScoresCanvasInputProcessor} = undef unless exists $self->{highScoresCanvasInputProcessor};
    $self->{currentCommand} = $self->{highScoreCommandsFactory}->{HIGH_SCORE_COMMANDS}->[0];
    $self->{hasPainted} = 0;
}


sub new {
    my ($class, $commandListener, $allBinaryGameLayerManager, $gameInfo, $paintable, $highScoresFactoryInterface, $highScoresCanvasInputProcessorFactoryInterface) = @_;
    @{$java::lang::Object::jpre{$class}}{'hasPainted'} = (0); my $self = $class->SUPER::new($commandListener, $org::allbinary::game::score::displayable::HighScoresCanvas::NAME, $allBinaryGameLayerManager->getBackgroundBasicColor(), $allBinaryGameLayerManager->getForegroundBasicColor());
    _init_fields($self);
        # super(...) made $self above
        $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, $self->{commonStrings}->{CONSTRUCTOR});
        $self->{highScoresPaintable} = $paintable;
        $self->{highScoresFactoryInterface} = $highScoresFactoryInterface;
        $self->{highScoresCanvasInputProcessor} = $highScoresCanvasInputProcessorFactoryInterface->getInstance($self);
        $self->{gameInfo} = $gameInfo;
        $self->{waitPaintable}->setBasicColorP($allBinaryGameLayerManager->getForegroundBasicColor());
        $self->getHighScoresPaintable()->setBasicColorP($allBinaryGameLayerManager->getForegroundBasicColor());
        $self->{colorFillPaintable} = ($java::lang::Object::jloaded{'org::allbinary::game::paint::ColorFillPaintableFactory'} // java::lang::Object::jload('org::allbinary::game::paint::ColorFillPaintableFactory'))->getInstance()->getInstance($allBinaryGameLayerManager->getBackgroundBasicColor(), 0);
        if (scalar(@{$self->{highScoresHelper}->getHighScoresArray()}) == scalar(@{($java::lang::Object::jloaded{'org::allbinary::game::score::NoHighScoresFactory'} // java::lang::Object::jload('org::allbinary::game::score::NoHighScoresFactory'))->getInstance()->{NO_HIGH_SCORES}})) {
            $self->setPaintable($self->{waitPaintable});
        } else {
            $self->{logUtil}->putF("Show HighScores that are already loaded", $self, $self->{commonStrings}->{CONSTRUCTOR});
            $self->updateCommand($self->{currentCommand});
            $self->setPaintable($self->getHighScoresPaintable());
        }
        ($java::lang::Object::jloaded{'org::allbinary::thread::SecondaryThreadPool'} // java::lang::Object::jload('org::allbinary::thread::SecondaryThreadPool'))->getInstance()->runTask(($java::lang::Object::jloaded{'org::allbinary::game::score::displayable::HighScoreRunnable'} // java::lang::Object::jload('org::allbinary::game::score::displayable::HighScoreRunnable'))->new($self));
    return $self;
}


sub initCommands {
    my ($self, $cmdListener) = @_;
    return $self->SUPER::initCommands(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::initCommands');
        $self->removeAllCommands();
        $self->addCommand(($java::lang::Object::jloaded{'org::allbinary::game::commands::GameCommandsFactory'} // java::lang::Object::jload('org::allbinary::game::commands::GameCommandsFactory'))->getInstance()->{CLOSE_AND_SHOW_GAME_CANVAS});
        $self->setCommandListener($cmdListener);
}


sub open {
    my ($self) = @_;
    return $self->SUPER::open(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::open');
        $self->SUPER::open();
        $self->{highScoresCanvasInputProcessor}->open();
}


# throws Exception
sub close {
    my ($self) = @_;
    return $self->SUPER::close(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::close');
        $self->SUPER::close();
        $self->{highScoresCanvasInputProcessor}->close();
}


sub paint {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
        $self->{colorFillPaintable}->paint($graphics);
        $self->{paintable}->paint($graphics);
        if (!java::lang::Object::jsame($self->{waitPaintable}, $self->{paintable})
            ) {
            $self->{highScoresCanvasInputProcessor}->paint($graphics);
        }
        $self->SUPER::paint($graphics);
        $self->{hasPainted} = 1;
}


sub executeUpdate {
    my ($self) = @_;
    return $self->SUPER::executeUpdate(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::executeUpdate');
        try {
            $self->{highScoresFactoryInterface}->fetchHighScores($self->getGameInfo(), $self);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{UPDATE}, $e);
            } else { die $jexception; }}
}


sub getHighScoresPaintable {
    my ($self) = @_;
    return $self->SUPER::getHighScoresPaintable(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getHighScoresPaintable');
        return $self->{highScoresPaintable};
}


sub setHighScoresArray {
    my ($self, $highScoresArray) = @_;
    return $self->SUPER::setHighScoresArray(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setHighScoresArray');
        try {
            if (defined($highScoresArray)) {
                $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($self->{commonStrings}->{START})->appendint(scalar(@{$highScoresArray}))), $self, "setHighScoresArray");
            } else {
                $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, "setHighScoresArray");
            }
            $self->{highScoresHelper}->setHighScoresArray($highScoresArray);
            $self->updateCommand($self->{currentCommand});
            $self->setPaintable($self->getHighScoresPaintable());
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{UPDATE}, $e);
            } else { die $jexception; }}
}


# throws Exception
sub updateCommand {
    my ($self, $command) = @_;
    return $self->SUPER::updateCommand(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::updateCommand');
        $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($self->{commonStrings}->{START})->append($self->{stringUtil}->toString($command))), $self, $self->{commonStrings}->{UPDATE});
        my $gameCommandsFactory = ($java::lang::Object::jloaded{'org::allbinary::game::commands::GameCommandsFactory'} // java::lang::Object::jload('org::allbinary::game::commands::GameCommandsFactory'))->getInstance();
        if ($self->{highScoreCommandsFactory}->isHighScoreCommand($command)) {
            my $index = $self->{highScoreCommandsFactory}->getIndex($command);
            my $nextIndex = (((($index + 1) & 4294967295) ^ 2147483648) - 2147483648);
            my $highScoresArray = $self->{highScoresHelper}->getHighScoresArray();
            if ($nextIndex >= scalar(@{$highScoresArray})) {
                $nextIndex = 0;
            }
            if (scalar(@{$highScoresArray}) > 0) {
                $self->getHighScoresPaintable()->setHighScores($highScoresArray->[$index]);
            } else {
                $self->getHighScoresPaintable()->setHighScores(($java::lang::Object::jloaded{'org::allbinary::game::score::NullHighScoresSingletonFactory'} // java::lang::Object::jload('org::allbinary::game::score::NullHighScoresSingletonFactory'))->getInstance());
            }
            if ($index != $nextIndex) {
                $self->removeAllCommands();
                $self->addCommand($gameCommandsFactory->{CLOSE_AND_SHOW_GAME_CANVAS});
                $self->addCommand($self->{highScoreCommandsFactory}->{HIGH_SCORE_COMMANDS}->[$nextIndex]);
            }
        }
        $self->{currentCommand} = $command;
        $self->close();
        $self->SUPER::initMenu();
        $self->open();
        $self->{repaintBehavior}->onChangeRepaint($self);
}


sub getGameInfo {
    my ($self) = @_;
    return $self->SUPER::getGameInfo(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getGameInfo');
        return $self->{gameInfo};
}


sub setPaintable {
    my ($self, $paintable) = @_;
    return $self->SUPER::setPaintable(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::graphics::paint::Paintable'))) && __PACKAGE__->can('SUPER::setPaintable');
        $self->{paintable} = $paintable;
        $self->{repaintBehavior}->onChangeRepaint($self);
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Command ();
# lazy: use javax::microedition::lcdui::CommandListener ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::game::GameInfo ();
# lazy: use org::allbinary::game::commands::GameCommandsFactory ();
use org::allbinary::game::displayable::canvas::GameCommandCanvas ();
# lazy: use org::allbinary::game::layer::AllBinaryGameLayerManager ();
# lazy: use org::allbinary::game::paint::ColorFillBasePaintable ();
# lazy: use org::allbinary::game::paint::ColorFillPaintableFactory ();
# lazy: use org::allbinary::game::score::HighScoreCommandsFactory ();
# lazy: use org::allbinary::game::score::HighScores ();
# lazy: use org::allbinary::game::score::HighScoresCanvasInputProcessor ();
# lazy: use org::allbinary::game::score::HighScoresCanvasInputProcessorFactoryInterface ();
# lazy: use org::allbinary::game::score::HighScoresFactoryInterface ();
# lazy: use org::allbinary::game::score::HighScoresHelperBase ();
# lazy: use org::allbinary::game::score::HighScoresPaintable ();
use org::allbinary::game::score::HighScoresResultsListener ();
# lazy: use org::allbinary::game::score::NoHighScoresFactory ();
# lazy: use org::allbinary::game::score::NullHighScoresSingletonFactory ();
# lazy: use org::allbinary::graphics::color::BasicColorFactory ();
# lazy: use org::allbinary::graphics::paint::NullPaintable ();
# lazy: use org::allbinary::graphics::paint::Paintable ();
# lazy: use org::allbinary::graphics::paint::SimpleTextPaintable ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::thread::SecondaryThreadPool ();
# lazy: use org::allbinary::game::score::displayable::HighScoreRunnable ();

1;

