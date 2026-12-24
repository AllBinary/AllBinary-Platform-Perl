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

package org::allbinary::game::midlet::GameMidlet;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use Scalar::Util ();
use parent -norequire,'org::allbinary::midlet::ProgressMidlet','javax::microedition::lcdui::CommandListener';


sub _init_fields {
    my ($self) = @_;
    $self->{enumerationUtil} = ($java::lang::Object::jloaded{'org::allbinary::util::EnumerationUtil'} // java::lang::Object::jload('org::allbinary::util::EnumerationUtil'))->getInstance();
    $self->{basicColorFactory} = ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance();
    $self->{features} = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::Features'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::Features'))->getInstance();
    $self->{midletStrings} = ($java::lang::Object::jloaded{'org::allbinary::midlet::MidletStrings'} // java::lang::Object::jload('org::allbinary::midlet::MidletStrings'))->getInstance();
    $self->{myCommandsFactory} = ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::command::MyCommandsFactory'} // java::lang::Object::jload('org::allbinary::graphics::displayable::command::MyCommandsFactory'))->getInstance();
    $self->{gameStrings} = ($java::lang::Object::jloaded{'org::allbinary::game::GameStrings'} // java::lang::Object::jload('org::allbinary::game::GameStrings'))->getInstance();
    $self->{gameAdStateFactory} = ($java::lang::Object::jloaded{'org::allbinary::business::advertisement::GameAdStateFactory'} // java::lang::Object::jload('org::allbinary::business::advertisement::GameAdStateFactory'))->getInstance();
    $self->{gameStateFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::state::GameStateFactory'} // java::lang::Object::jload('org::allbinary::game::state::GameStateFactory'))->getInstance();
    $self->{tsUtil} = ($java::lang::Object::jloaded{'org::allbinary::TsUtil'} // java::lang::Object::jload('org::allbinary::TsUtil'))->getInstance();
    $self->{DISPLAYABLE} = " Displayable: ";
    $self->{COMMAND_NAME} = "command Name/Label: ";
    $self->{NO_COMMAND} = "No Command";
    $self->{NO_DISPLAYABLE} = "No Displayable";
    $self->{COMMAND_ACTION} = java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append("GameMidlet::")->append($self->{midletStrings}->{COMMAND_ACTION}));
    $self->{PAUSE_APP_BACKGROUND} = "pauseAppBackground";
    $self->{UN_PAUSE_APP_BACKGROUND} = "unPauseAppBackground";
    $self->{aboutCommandProcessor} = ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::screen::AboutCommandProcessor'} // java::lang::Object::jload('org::allbinary::graphics::displayable::screen::AboutCommandProcessor'))->getInstance();
    $self->{webCommandProcessor} = ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::screen::WebCommandProcessor'} // java::lang::Object::jload('org::allbinary::graphics::displayable::screen::WebCommandProcessor'))->getInstance();
    $self->{gameMidletStateFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::midlet::GameMidletStateFactory'} // java::lang::Object::jload('org::allbinary::game::midlet::GameMidletStateFactory'))->getInstance();
    $self->{gameStartTimeHelper} = ($java::lang::Object::jloaded{'org::allbinary::time::TimeDelayHelper'} // java::lang::Object::jload('org::allbinary::time::TimeDelayHelper'))->new(240);
    $self->{fullScreenUtil} = ($java::lang::Object::jloaded{'org::allbinary::canvas::FullScreenUtil'} // java::lang::Object::jload('org::allbinary::canvas::FullScreenUtil'))->getInstance();
    $self->{debugInterface} = undef unless exists $self->{debugInterface};
    $self->{allbinaryGameCanvasRunnableInterface} = ($org::allbinary::game::displayable::canvas::NullGameCanvasRunnable::NULL_GAME_CANVAS_RUNNABLE // java::lang::Object::jstatic('org::allbinary::game::displayable::canvas::NullGameCanvasRunnable', 'NULL_GAME_CANVAS_RUNNABLE'));
    $self->{thread} = ($org::allbinary::thread::NullThread::NULL_THREAD // java::lang::Object::jstatic('org::allbinary::thread::NullThread', 'NULL_THREAD'));
    $self->{loadGameForm} = undef unless exists $self->{loadGameForm};
    $self->{isFullScreen} = 0 unless exists $self->{isFullScreen};
    $self->{resized} = 0 unless exists $self->{resized};
    $self->{startedBefore} = 0;
}


sub new {
    my ($class, $clientInformationFactory) = @_;
    @{$java::lang::Object::jpre{$class}}{'isFullScreen', 'resized', 'startedBefore'} = (0, 0, 0); my $self = $class->SUPER::new($clientInformationFactory);
    _init_fields($self);
        # super(...) made $self above
        ($java::lang::Object::jloaded{'org::allbinary::logic::math::SmallIntegerSingletonFactory'} // java::lang::Object::jload('org::allbinary::logic::math::SmallIntegerSingletonFactory'))->getInstance()->initWithRange(0x291, 6);
        $self->{loadGameForm} = ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::screen::CommandForm'} // java::lang::Object::jload('org::allbinary::graphics::displayable::screen::CommandForm'))->getNullCommandForm();
        my $progressCanvas = ($java::lang::Object::jloaded{'org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'} // java::lang::Object::jload('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'))->getInstance();
        $progressCanvas->init($self);
        ($java::lang::Object::jloaded{'org::allbinary::game::configuration::event::GameFeatureEventHandler'} // java::lang::Object::jload('org::allbinary::game::configuration::event::GameFeatureEventHandler'))->getInstance()->addListenerInterface(($java::lang::Object::jloaded{'org::allbinary::game::configuration::event::ChangedGameFeatureListener'} // java::lang::Object::jload('org::allbinary::game::configuration::event::ChangedGameFeatureListener'))->getInstance());
        ($java::lang::Object::jloaded{'org::allbinary::game::configuration::persistance::GamePersistanceSingleton'} // java::lang::Object::jload('org::allbinary::game::configuration::persistance::GamePersistanceSingleton'))->getInstance()->clear();
        $self->{debugInterface} = ($java::lang::Object::jloaded{'org::allbinary::debug::DebugFactory'} // java::lang::Object::jload('org::allbinary::debug::DebugFactory'))->getInstance();
        $self->init();
    return $self;
}


sub init {
    my ($self) = @_;
    return $self->SUPER::init(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::init');
}


# throws Exception
sub setDemo {
    my ($self) = @_;
    return $self->SUPER::setDemo(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::setDemo');
        die java::lang::Throwable::jnew('java::lang::Exception', $self->{commonStrings}->{NOT_IMPLEMENTED});
}


# throws Exception
sub createGame {
    my ($self) = @_;
    return $self->SUPER::createGame(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::createGame');
        die java::lang::Throwable::jnew('java::lang::Exception', $self->{commonStrings}->{NOT_IMPLEMENTED});
}


# throws Exception
sub mediaShutdown {
    my ($self) = @_;
    return $self->SUPER::mediaShutdown(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::mediaShutdown');
        die java::lang::Throwable::jnew('java::lang::Exception', $self->{commonStrings}->{NOT_IMPLEMENTED});
}


sub stopAll {
    my ($self) = @_;
    return $self->SUPER::stopAll(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::stopAll');
}


sub pauseApp {
    my ($self) = @_;
    return $self->SUPER::pauseApp(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::pauseApp');
        $self->pauseAppBackground(1);
        my $gameAdState = $self->{gameAdStateFactory}->getCurrentInstance();
        $gameAdState->getAdvertisements()->stopAll();
}


sub pauseAppBackground {
    my ($self, $background) = @_;
    return $self->SUPER::pauseAppBackground(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::pauseAppBackground');
        $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, $self->{PAUSE_APP_BACKGROUND});
        if (!java::lang::Object::jsame($self->{allbinaryGameCanvasRunnableInterface}, ($org::allbinary::game::displayable::canvas::NullGameCanvasRunnable::NULL_GAME_CANVAS_RUNNABLE // java::lang::Object::jstatic('org::allbinary::game::displayable::canvas::NullGameCanvasRunnable', 'NULL_GAME_CANVAS_RUNNABLE')))
            ) {
            $self->{allbinaryGameCanvasRunnableInterface}->pause();
        } else {
            $self->{logUtil}->putF("<<<<<< Null", $self, $self->{PAUSE_APP_BACKGROUND});
        }
        ($java::lang::Object::jloaded{'org::allbinary::input::AllBinarySensorManager'} // java::lang::Object::jload('org::allbinary::input::AllBinarySensorManager'))->getInstance()->shutdown();
}


sub unPauseApp {
    my ($self) = @_;
    return $self->SUPER::unPauseApp(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::unPauseApp');
        $self->unPauseAppBackground(1);
        my $gameAdState = $self->{gameAdStateFactory}->getCurrentInstance();
        $gameAdState->getAdvertisements()->startAll();
}


sub unPauseAppBackground {
    my ($self, $background) = @_;
    return $self->SUPER::unPauseAppBackground(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::unPauseAppBackground');
        $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, $self->{UN_PAUSE_APP_BACKGROUND});
        ($java::lang::Object::jloaded{'org::allbinary::input::AllBinarySensorManager'} // java::lang::Object::jload('org::allbinary::input::AllBinarySensorManager'))->getInstance()->init();
        my $gameCanvasRunnableInterface = $self->{allbinaryGameCanvasRunnableInterface};
        if (!java::lang::Object::jsame($gameCanvasRunnableInterface, ($org::allbinary::game::displayable::canvas::NullGameCanvasRunnable::NULL_GAME_CANVAS_RUNNABLE // java::lang::Object::jstatic('org::allbinary::game::displayable::canvas::NullGameCanvasRunnable', 'NULL_GAME_CANVAS_RUNNABLE')))
            ) {
            $gameCanvasRunnableInterface->unPause();
        } else {
            $self->{logUtil}->putF("<<<<<< Null", $self, $self->{UN_PAUSE_APP_BACKGROUND});
        }
}


sub destroyAppInRunnable {
    my ($self, $unconditional, $isProgress) = @_;
    return $self->SUPER::destroyAppInRunnable(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::destroyAppInRunnable');
        my $progressCanvas = ($java::lang::Object::jloaded{'org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'} // java::lang::Object::jload('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'))->getInstance();
        if ($isProgress) {
            $progressCanvas->start();
            $self->commandAction($self->{myCommandsFactory}->{SET_DISPLAYABLE}, $progressCanvas);
        }
        $self->destroyApp($unconditional);
        if ($isProgress) {
            $progressCanvas->end();
        }
}


sub destroyApp {
    my ($self, $unconditional) = @_;
    return $self->SUPER::destroyApp(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::destroyApp');
        my $METHOD_NAME = "GameMidlet::destroyApp";
        try {
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::canvas::GameStatisticsFactory'} // java::lang::Object::jload('org::allbinary::canvas::GameStatisticsFactory'))->getInstance()), $self, $METHOD_NAME);
            my $gameAdState = $self->{gameAdStateFactory}->getCurrentInstance();
            $gameAdState->getAdvertisements()->stopAll();
            if (!($self->isDestroyed())) {
                $self->stopGameCanvasRunnableInterface();
                $self->setGameCanvasRunnableInterface(($org::allbinary::game::displayable::canvas::NullGameCanvasRunnable::NULL_GAME_CANVAS_RUNNABLE // java::lang::Object::jstatic('org::allbinary::game::displayable::canvas::NullGameCanvasRunnable', 'NULL_GAME_CANVAS_RUNNABLE')));
                $self->mediaShutdown();
            } else {
                $self->{logUtil}->putF("Midlet Managment Error: Midlet Should Only Be Destroyed Once", $self, $METHOD_NAME);
            }
            $self->SUPER::destroyApp(1);
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put($self->{commonStrings}->{END}, $self, $METHOD_NAME);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $METHOD_NAME, $e);
            } else { die $jexception; }}
        $self->{logUtil}->putF($self->{commonStrings}->{END}, $self, $METHOD_NAME);
}


# throws MIDletStateChangeException
sub startApp {
    my ($self) = @_;
    return $self->SUPER::startApp(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::startApp');
        try {
            my $gameAdState = $self->{gameAdStateFactory}->getCurrentInstance();
            $gameAdState->getAdvertisements()->startAll();
            my $START_APP = "startApp";
            $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, $START_APP);
            my $gameCanvasRunnableInterface = $self->{allbinaryGameCanvasRunnableInterface};
            if (java::lang::Object::jsame($gameCanvasRunnableInterface, ($org::allbinary::game::displayable::canvas::NullGameCanvasRunnable::NULL_GAME_CANVAS_RUNNABLE // java::lang::Object::jstatic('org::allbinary::game::displayable::canvas::NullGameCanvasRunnable', 'NULL_GAME_CANVAS_RUNNABLE')))
            ) {
                $self->{gameMidletStateFactory}->setCurrentGameState($self->{gameStateFactory}->{NO_GAME_STATE});
                $self->setDemo();
            } else {
                $self->{logUtil}->putF("GameCanvasRunnableInterface is available", $self, $START_APP);
                if (java::lang::Object::jsame($gameCanvasRunnableInterface, $self->getCurrentDisplayable())
            ) {
                    $self->unPauseAppBackground(0);
                } else {
                    $self->{logUtil}->putF("GameCanvasRunnableInterface is not current displayable", $self, $START_APP);
                }
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "startApp", $e);
            $self->destroyApp(0);
            $self->notifyDestroyed();
            } else { die $jexception; }}
}


sub commandAction {
    my ($self, $command, $displayable) = @_;
    return $self->SUPER::commandAction(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::commandAction');
        try {
            my $displayableAsString = $self->{NO_DISPLAYABLE};
            if (defined($displayable)) {
                $displayableAsString = java::lang::Object::jstring($displayable);
            }
            my $label = $self->{NO_COMMAND};
            if (defined($command)) {
                $label = $command->getLabel();
            }
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($self->{COMMAND_NAME})->append($label)->append($self->{DISPLAYABLE})->append($displayableAsString)), $self, $self->{COMMAND_ACTION});
            my $gameCommandsFactory = ($java::lang::Object::jloaded{'org::allbinary::game::commands::GameCommandsFactory'} // java::lang::Object::jload('org::allbinary::game::commands::GameCommandsFactory'))->getInstance();
            my $allbinaryGameCanvasRunnableInterface = $self->{allbinaryGameCanvasRunnableInterface};
            my $gameCanvasRunnableInterface = $allbinaryGameCanvasRunnableInterface;
            if (java::lang::Object::jsame($command, $gameCommandsFactory->{SHOW_GAME_CANVAS})
            ) {
                if (!java::lang::Object::jsame($self->getDisplay()->getCurrent(), $gameCanvasRunnableInterface)
             && $allbinaryGameCanvasRunnableInterface->getType() != ($org::allbinary::game::displayable::canvas::NullGameCanvasRunnable::NULL_GAME_CANVAS_RUNNABLE // java::lang::Object::jstatic('org::allbinary::game::displayable::canvas::NullGameCanvasRunnable', 'NULL_GAME_CANVAS_RUNNABLE'))->getType()) {
                    $self->setDisplay($gameCanvasRunnableInterface);
                }
                $self->unPauseAppBackground(0);
            } elsif (java::lang::Object::jsame($command, $gameCommandsFactory->{CLOSE_AND_SHOW_GAME_CANVAS})
            ) {
                my $menuListener = $displayable;
                $menuListener->close();
                $self->setDisplay($gameCanvasRunnableInterface);
                $self->unPauseAppBackground(0);
            } elsif (java::lang::Object::jsame($command, $gameCommandsFactory->{EXIT_COMMAND})
            ) {
                if (($java::lang::Object::jloaded{'org::allbinary::game::midlet::GameMidletEventHandler'} // java::lang::Object::jload('org::allbinary::game::midlet::GameMidletEventHandler'))->getInstance()->getEventListenerInterfaceListP()->size() == 0) {
                    $self->exitProgress(1);
                }
                ($java::lang::Object::jloaded{'org::allbinary::game::midlet::GameMidletEventHandler'} // java::lang::Object::jload('org::allbinary::game::midlet::GameMidletEventHandler'))->getInstance()->fireEvent(($java::lang::Object::jloaded{'org::allbinary::game::midlet::DemoGameMidletEvent'} // java::lang::Object::jload('org::allbinary::game::midlet::DemoGameMidletEvent'))->new($self, ($java::lang::Object::jloaded{'org::allbinary::game::midlet::DemoGameMidletStateFactory'} // java::lang::Object::jload('org::allbinary::game::midlet::DemoGameMidletStateFactory'))->getInstance()->{NONE}));
            } elsif (java::lang::Object::jsame($command, $gameCommandsFactory->{EXIT_WITHOUT_PROGRESS_COMMAND})
            ) {
                $self->exitProgress(0);
            } elsif (java::lang::Object::jsame($command, $gameCommandsFactory->{START_COMMAND})
             || java::lang::Object::jsame($command, $gameCommandsFactory->{RESTART_COMMAND})
             || java::lang::Object::jsame($command, $gameCommandsFactory->{CONTINUE_COMMAND})
            ) {
                if (!java::lang::Object::jsame($self->{gameMidletStateFactory}->getCurrentGameState(), $self->{gameStateFactory}->{PLAYING_GAME_STATE})
             || java::lang::Object::jsame($command, $gameCommandsFactory->{RESTART_COMMAND})
            ) {
                    if ($self->{gameStartTimeHelper}->isTimeTNT()) {
                        if (java::lang::Object::jsame($command, $gameCommandsFactory->{START_COMMAND})
             && $self->isDemoLoading()) {
                            $self->{logUtil}->putF("Trying to Start Game Before Loading Complete", $self, $self->{midletStrings}->{COMMAND_ACTION});
                        } else {
                            $self->{startedBefore} = 1;
                            $self->createGame();
                            $self->{gameMidletStateFactory}->setCurrentGameState($self->{gameStateFactory}->{PLAYING_GAME_STATE});
                        }
                    } else {
                        $self->{logUtil}->putF("Starting Game Too Often", $self, $self->{midletStrings}->{COMMAND_ACTION});
                    }
                } else {
                    $self->{logUtil}->putF("Already in playing state", $self, $self->{COMMAND_ACTION});
                }
            } elsif (java::lang::Object::jsame($command, $gameCommandsFactory->{BUY_COMMAND})
            ) {
                my $inApplicationPurchaseFactory = ($java::lang::Object::jloaded{'org::allbinary::logic::system::security::licensing::InApplicationPurchaseFactory'} // java::lang::Object::jload('org::allbinary::logic::system::security::licensing::InApplicationPurchaseFactory'))->getInstance();
                my $list = ($java::lang::Object::jloaded{'org::allbinary::logic::system::security::licensing::LockableFeatureFactory'} // java::lang::Object::jload('org::allbinary::logic::system::security::licensing::LockableFeatureFactory'))->getInstance()->getList();
                my $lockableFeature = $list->get(0);
                if ($list->size() > 0 && !($inApplicationPurchaseFactory->isPurchased($lockableFeature))) {
                    $inApplicationPurchaseFactory->purchase($lockableFeature);
                } else {
                    ($java::lang::Object::jloaded{'org::allbinary::game::input::TextNotificationUtil'} // java::lang::Object::jload('org::allbinary::game::input::TextNotificationUtil'))->getInstance()->fireSuccess("Already Purchased");
                }
            } elsif (java::lang::Object::jsame($command, $gameCommandsFactory->{QUIT_COMMAND})
            ) {
                if ($self->{gameStartTimeHelper}->isTimeTNT()) {
                    if ((Scalar::Util::blessed($displayable) && $displayable->isa('org::allbinary::game::score::displayable::HighScoreTextBox'))) {
                        my $menuListener = $displayable;
                        $menuListener->close();
                    }
                    $self->stopGameCanvasRunnableInterface();
                    $self->{gameMidletStateFactory}->setCurrentGameState($self->{gameStateFactory}->{NO_GAME_STATE});
                    $self->setDemo();
                }
            } elsif (java::lang::Object::jsame($command, $self->{myCommandsFactory}->{RESUME_COMMAND})
            ) {
                $self->unPauseAppBackground(0);
            } elsif (java::lang::Object::jsame($command, $self->{myCommandsFactory}->{PAUSE_COMMAND})
            ) {
                $self->pauseAppBackground(0);
            } elsif (java::lang::Object::jsame($command, $self->{myCommandsFactory}->{SET_DISPLAYABLE})
            ) {
                $self->pauseAppBackground(0);
                $self->setDisplay($displayable);
            } elsif (java::lang::Object::jsame($command, $gameCommandsFactory->{SET_MENU_DISPLAYABLE})
            ) {
                $self->pauseAppBackground(0);
                my $menuListener = $displayable;
                $menuListener->open();
                $self->setDisplay($displayable);
            } elsif (java::lang::Object::jsame($command, $gameCommandsFactory->{START_TRACE})
            ) {
                $self->{debugInterface}->start();
                my $gameCanvas = $allbinaryGameCanvasRunnableInterface;
                $gameCanvas->addCommand($gameCommandsFactory->{STOP_TRACE});
                $gameCanvas->removeCommand($gameCommandsFactory->{START_TRACE});
            } elsif (java::lang::Object::jsame($command, $gameCommandsFactory->{STOP_TRACE})
            ) {
                $self->pauseAppBackground(0);
                $self->{debugInterface}->stop();
                $self->unPauseAppBackground(0);
                my $gameCanvas = $allbinaryGameCanvasRunnableInterface;
                $gameCanvas->addCommand($gameCommandsFactory->{START_TRACE});
                $gameCanvas->removeCommand($gameCommandsFactory->{STOP_TRACE});
            } elsif (java::lang::Object::jsame($command, $gameCommandsFactory->{DEFAULT_OPTIONS})
            ) {
                my $tempDisplayable = $displayable;
                if ((Scalar::Util::blessed($tempDisplayable) && $tempDisplayable->isa('org::allbinary::game::configuration::GameOptionsForm'))) {
                    ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::GameFeatureFormUtil'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::GameFeatureFormUtil'))->getInstance()->setDefault($tempDisplayable);
                }
            } elsif (java::lang::Object::jsame($command, ($org::allbinary::game::displayable::canvas::GameInputMappingInstructionsCanvas::DISPLAY // java::lang::Object::jstatic('org::allbinary::game::displayable::canvas::GameInputMappingInstructionsCanvas', 'DISPLAY')))
            ) {
                my $tempDisplayable = $displayable;
                if ((Scalar::Util::blessed($tempDisplayable) && $tempDisplayable->isa('org::allbinary::game::displayable::canvas::GameInputMappingCanvas'))) {
                    my $gameInputMappingCanvas = $tempDisplayable;
                    $gameInputMappingCanvas->update();
                }
                $self->commandAction($gameCommandsFactory->{SET_MENU_DISPLAYABLE}, $self->getInputMappingInstructionsCanvas());
            } elsif (($java::lang::Object::jloaded{'org::allbinary::game::score::HighScoreCommandsFactory'} // java::lang::Object::jload('org::allbinary::game::score::HighScoreCommandsFactory'))->getInstance()->isHighScoreCommand($command)) {
                my $tempDisplayable = $displayable;
                if ((Scalar::Util::blessed($tempDisplayable) && $tempDisplayable->isa('org::allbinary::game::score::displayable::HighScoresCanvas'))) {
                    my $highScoresCanvas = $tempDisplayable;
                    $highScoresCanvas->updateCommand($command);
                }
            } elsif (java::lang::Object::jsame($command, ($java::lang::Object::jloaded{'org::allbinary::game::score::HighScoreCommands'} // java::lang::Object::jload('org::allbinary::game::score::HighScoreCommands'))->getInstance()->{DISPLAY})
            ) {
                $self->commandAction($gameCommandsFactory->{SET_MENU_DISPLAYABLE}, $self->createHighScoresCanvas());
            } elsif (java::lang::Object::jsame($command, ($org::allbinary::game::displayable::canvas::GameInputMappingInstructionsCanvas::CLOSE // java::lang::Object::jstatic('org::allbinary::game::displayable::canvas::GameInputMappingInstructionsCanvas', 'CLOSE')))
            ) {
                my $menuListener = $displayable;
                $menuListener->close();
                $self->commandAction(($org::allbinary::game::displayable::canvas::GameInputMappingCanvas::DISPLAY // java::lang::Object::jstatic('org::allbinary::game::displayable::canvas::GameInputMappingCanvas', 'DISPLAY')), ($javax::microedition::lcdui::NullCanvas::NULL_CANVAS // java::lang::Object::jstatic('javax::microedition::lcdui::NullCanvas', 'NULL_CANVAS')));
            } elsif (java::lang::Object::jsame($command, ($org::allbinary::game::displayable::canvas::GameInputMappingCanvas::DISPLAY // java::lang::Object::jstatic('org::allbinary::game::displayable::canvas::GameInputMappingCanvas', 'DISPLAY')))
            ) {
                if (($java::lang::Object::jloaded{'org::allbinary::J2MEUtil'} // java::lang::Object::jload('org::allbinary::J2MEUtil'))->isHTML()) {
                    $self->pauseAppBackground(0);
                }
                $self->commandAction($gameCommandsFactory->{SET_MENU_DISPLAYABLE}, $self->getInputMappingCanvas());
            } elsif (java::lang::Object::jsame($command, ($org::allbinary::game::displayable::canvas::GameInputMappingCanvas::DEFAULT // java::lang::Object::jstatic('org::allbinary::game::displayable::canvas::GameInputMappingCanvas', 'DEFAULT')))
            ) {
                my $tempDisplayable = $displayable;
                if ((Scalar::Util::blessed($tempDisplayable) && $tempDisplayable->isa('org::allbinary::game::displayable::canvas::GameInputMappingCanvas'))) {
                    my $gameInputMappingCanvas = $tempDisplayable;
                    $gameInputMappingCanvas->setDefault();
                }
            } elsif (java::lang::Object::jsame($command, ($org::allbinary::game::configuration::InGameOptionsForm::DISPLAY // java::lang::Object::jstatic('org::allbinary::game::configuration::InGameOptionsForm', 'DISPLAY')))
            ) {
                $self->pauseAppBackground(0);
                my $progressCanvas = ($java::lang::Object::jloaded{'org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'} // java::lang::Object::jload('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'))->getInstance();
                $progressCanvas->addNormalPortion(50, "In Game Options");
                my $layerManager = $self->createGameLayerManager();
                my $inGameOptionsFormFactory = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::InGameOptionsFormFactory'} // java::lang::Object::jload('org::allbinary::game::configuration::InGameOptionsFormFactory'))->getInstance();
                $inGameOptionsFormFactory->init($self, ($java::lang::Object::jloaded{'org::allbinary::game::configuration::InGameFeatures'} // java::lang::Object::jload('org::allbinary::game::configuration::InGameFeatures'))->new(), "Options In Game", $layerManager->getBackgroundBasicColor(), $layerManager->getForegroundBasicColor());
                my $inGameOptionsForm = $inGameOptionsFormFactory->get();
                $inGameOptionsForm->setItemStateListener($allbinaryGameCanvasRunnableInterface);
                $self->commandAction($gameCommandsFactory->{SET_MENU_DISPLAYABLE}, $inGameOptionsForm);
            } elsif (java::lang::Object::jsame($command, ($org::allbinary::game::configuration::InGameOptionsForm::DEFAULT // java::lang::Object::jstatic('org::allbinary::game::configuration::InGameOptionsForm', 'DEFAULT')))
            ) {
                my $inGameOptionsForm = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::InGameOptionsFormFactory'} // java::lang::Object::jload('org::allbinary::game::configuration::InGameOptionsFormFactory'))->getInstance()->get();
                ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::GameFeatureFormUtil'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::GameFeatureFormUtil'))->getInstance()->setDefault($inGameOptionsForm);
            } elsif (java::lang::Object::jsame($command, $gameCommandsFactory->{DISPLAY_OPTIONS})
            ) {
                ($java::lang::Object::jloaded{'org::allbinary::media::audio::AllBinaryMediaManager'} // java::lang::Object::jload('org::allbinary::media::audio::AllBinaryMediaManager'))->setMuted(1);
                $self->stopAll();
                my $mainFeatureFactory = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::MainFeatureFactory'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::MainFeatureFactory'))->getInstance();
                $self->{isFullScreen} = $self->{features}->isFeature($mainFeatureFactory->{FULL_SCREEN});
                ($java::lang::Object::jloaded{'org::allbinary::graphics::ResizableListenerHandler'} // java::lang::Object::jload('org::allbinary::graphics::ResizableListenerHandler'))->getInstance()->fireEvent(1);
                $self->setResized(0);
                $self->commandAction($gameCommandsFactory->{SET_MENU_DISPLAYABLE}, $self->getGameOptionsForm());
            } elsif (java::lang::Object::jsame($command, $gameCommandsFactory->{CLOSE_OPTIONS})
            ) {
                ($java::lang::Object::jloaded{'org::allbinary::graphics::ResizableListenerHandler'} // java::lang::Object::jload('org::allbinary::graphics::ResizableListenerHandler'))->getInstance()->fireEvent(0);
                $self->commandAction($gameCommandsFactory->{CLOSE_AND_SHOW_GAME_CANVAS}, $displayable);
                my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
                $stringBuffer->append("Close isFullScreen/change: ");
                $stringBuffer->appendboolean($self->{isFullScreen});
                $stringBuffer->appendboolean($self->{fullScreenUtil}->isScreenChange($self->{isFullScreen}));
                $stringBuffer->append(" isResized: ");
                $stringBuffer->appendboolean($self->isResized());
                ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put(java::lang::Object::jstring($stringBuffer), $self, $self->{COMMAND_ACTION});
                if ($self->isResized() || $self->{fullScreenUtil}->isScreenChange($self->{isFullScreen})) {
                    $self->updateFullScreen();
                }
                ($java::lang::Object::jloaded{'org::allbinary::media::audio::AllBinaryMediaManager'} // java::lang::Object::jload('org::allbinary::media::audio::AllBinaryMediaManager'))->setMuted(0);
            } elsif (java::lang::Object::jsame($command, $gameCommandsFactory->{DISPLAY_LOAD_FORM})
            ) {
                $self->pauseAppBackground(0);
                my $keyValuePersistance = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::persistance::GamePersistanceSingleton'} // java::lang::Object::jload('org::allbinary::game::configuration::persistance::GamePersistanceSingleton'))->getInstance();
                $keyValuePersistance->clear();
                $keyValuePersistance->loadAll($self->{abeClientInformation});
                if (java::lang::Object::jsame($self->getLoadGameForm(), ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::screen::CommandForm'} // java::lang::Object::jload('org::allbinary::graphics::displayable::screen::CommandForm'))->getNullCommandForm())
            ) {
                    my $layerManager = $self->createGameLayerManager();
                    $self->setLoadGameForm(($java::lang::Object::jloaded{'org::allbinary::game::configuration::LoadGameForm'} // java::lang::Object::jload('org::allbinary::game::configuration::LoadGameForm'))->new($self, "Load Game", $layerManager->getBackgroundBasicColor(), $layerManager->getForegroundBasicColor()));
                } else {
                    $self->getLoadGameForm()->update();
                }
                $self->commandAction($gameCommandsFactory->{SET_MENU_DISPLAYABLE}, $self->getLoadGameForm());
            } elsif (java::lang::Object::jsame($command, $gameCommandsFactory->{LOAD_FILE})
            ) {
                my $loadGameForm = $self->getLoadGameForm();
                my $index = $loadGameForm->getSelectedId();
                if ($index != -1) {
                    my $keyValuePersistance = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::persistance::GamePersistanceSingleton'} // java::lang::Object::jload('org::allbinary::game::configuration::persistance::GamePersistanceSingleton'))->getInstance();
                    $self->setStartStateHashtable($keyValuePersistance->get($index));
                    my $menuListener = $self->getLoadGameForm();
                    $menuListener->close();
                    ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::observer::BasicMotionGesturesHandler'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::observer::BasicMotionGesturesHandler'))->getInstance()), $self, $self->{COMMAND_ACTION});
                    $self->commandAction($gameCommandsFactory->{START_COMMAND}, ($javax::microedition::lcdui::NullCanvas::NULL_CANVAS // java::lang::Object::jstatic('javax::microedition::lcdui::NullCanvas', 'NULL_CANVAS')));
                    ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::observer::BasicMotionGesturesHandler'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::observer::BasicMotionGesturesHandler'))->getInstance()), $self, $self->{COMMAND_ACTION});
                }
            } elsif (java::lang::Object::jsame($command, $gameCommandsFactory->{DELETE_FILE})
            ) {
                my $loadGameForm = $self->getLoadGameForm();
                my $index = $loadGameForm->getSelectedText();
                if ($index != -1) {
                    my $keyValuePersistance = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::persistance::GamePersistanceSingleton'} // java::lang::Object::jload('org::allbinary::game::configuration::persistance::GamePersistanceSingleton'))->getInstance();
                    $keyValuePersistance->delete($self->{abeClientInformation}, $index);
                    $keyValuePersistance->clear();
                    $keyValuePersistance->loadAllSize($self->{abeClientInformation}, 1);
                    $self->getLoadGameForm()->update();
                }
            } elsif (java::lang::Object::jsame($command, $gameCommandsFactory->{SAVE})
            ) {
                my $keyValuePersistance = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::persistance::GamePersistanceSingleton'} // java::lang::Object::jload('org::allbinary::game::configuration::persistance::GamePersistanceSingleton'))->getInstance();
                $self->pauseAppBackground(0);
                $keyValuePersistance->save($self->{abeClientInformation}, $self->getCurrentStateHashtable());
                $self->unPauseAppBackground(0);
            } elsif (java::lang::Object::jsame($command, ($org::allbinary::game::score::displayable::HighScoreUtil::SUBMIT_TEXTBOX_COMMAND // java::lang::Object::jstatic('org::allbinary::game::score::displayable::HighScoreUtil', 'SUBMIT_TEXTBOX_COMMAND')))
            ) {
                $self->{logUtil}->putF("Submitted Score", $self, $self->{COMMAND_ACTION});
                if ((Scalar::Util::blessed($displayable) && $displayable->isa('org::allbinary::game::score::displayable::HighScoreTextBox'))) {
                    my $highScoreTextBox = $displayable;
                    $highScoreTextBox->{submitted} = 1;
                }
                $allbinaryGameCanvasRunnableInterface->setHighScoreSubmitted(1);
                $self->commandAction($gameCommandsFactory->{CLOSE_AND_SHOW_GAME_CANVAS}, $displayable);
            } elsif (java::lang::Object::jsame($command, $gameCommandsFactory->{DISPLAY_ABOUT})
            ) {
                $self->{aboutCommandProcessor}->process($self, $gameCommandsFactory->{SET_MENU_DISPLAYABLE}, $self->getAboutCanvas());
            } elsif (java::lang::Object::jsame($command, $gameCommandsFactory->{OPEN_WEB_URL})
            ) {
                $self->{webCommandProcessor}->process($self, $gameCommandsFactory->{OPEN_WEB_URL}, ($javax::microedition::lcdui::NullCanvas::NULL_CANVAS // java::lang::Object::jstatic('javax::microedition::lcdui::NullCanvas', 'NULL_CANVAS')));
            } elsif (java::lang::Object::jsame($command, $gameCommandsFactory->{TOGGLE_KEYBOARD})
            ) {
                my $virtualKeyboardEventHandler = ($java::lang::Object::jloaded{'org::allbinary::input::event::VirtualKeyboardEventHandler'} // java::lang::Object::jload('org::allbinary::input::event::VirtualKeyboardEventHandler'))->getInstance();
                $virtualKeyboardEventHandler->fireEvent($virtualKeyboardEventHandler->{SHOW_EVENT});
            } elsif ($self->{tsUtil}->compareTo($command->getLabel(), $gameCommandsFactory->{TOGGLE_FULLSCREEN}->getLabel()) == 0) {
                my $mainFeatureFactory = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::MainFeatureFactory'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::MainFeatureFactory'))->getInstance();
                my $isFullScreen = $self->{features}->isFeature($mainFeatureFactory->{FULL_SCREEN});
                if ($isFullScreen) {
                    $self->{features}->removeDefault($mainFeatureFactory->{FULL_SCREEN});
                } else {
                    $self->{features}->addDefault($mainFeatureFactory->{FULL_SCREEN});
                }
                $self->updateFullScreen();
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($self->{commonStrings}->{EXCEPTION_LABEL})->append($command->getLabel())), $self, $self->{midletStrings}->{COMMAND_ACTION}, $e);
            if (!java::lang::Object::jsame($command, ($java::lang::Object::jloaded{'org::allbinary::game::commands::GameCommandsFactory'} // java::lang::Object::jload('org::allbinary::game::commands::GameCommandsFactory'))->getInstance()->{EXIT_COMMAND})
            ) {
                $self->exitProgress(0);
            }
            } else { die $jexception; }}
}


sub updateFullScreen {
    my ($self) = @_;
    return $self->SUPER::updateFullScreen(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::updateFullScreen');
        my $mainFeatureFactory = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::MainFeatureFactory'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::MainFeatureFactory'))->getInstance();
        my $isFullScreen = $self->{features}->isFeature($mainFeatureFactory->{FULL_SCREEN});
        my $displayable = $self->getDisplay()->getCurrent();
        if ((Scalar::Util::blessed($displayable) && $displayable->isa('javax::microedition::lcdui::Canvas'))) {
            my $canvas = $displayable;
            $canvas->setFullScreenMode($isFullScreen);
        }
}


sub onEvent {
    my ($self, $eventObject) = @_;
    return $self->SUPER::onEvent(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::util::event::AllBinaryEventObject'))) && __PACKAGE__->can('SUPER::onEvent');
        ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::ForcedLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::ForcedLogUtil'))->log(($java::lang::Object::jloaded{'org::allbinary::logic::util::event::EventStrings'} // java::lang::Object::jload('org::allbinary::logic::util::event::EventStrings'))->getInstance()->{PERFORMANCE_MESSAGE}, $self);
}


# throws Exception
sub getInputMappingInstructionsCanvas {
    my ($self) = @_;
    return $self->SUPER::getInputMappingInstructionsCanvas(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getInputMappingInstructionsCanvas');
        return 'org::allbinary::game::displayable::canvas::GameInputMappingInstructionsCanvas'->new($self, $self->createGameLayerManager());
}


# throws Exception
sub getInputMappingCanvas {
    my ($self) = @_;
    return $self->SUPER::getInputMappingCanvas(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getInputMappingCanvas');
        return 'org::allbinary::game::displayable::canvas::GameInputMappingCanvas'->new(do { my $jc = $self->{abeClientInformation}; $jc }, $self, $self->createGameLayerManager(), $self->getHelpPaintable());
}


# throws Exception
sub getAboutCanvas {
    my ($self) = @_;
    return $self->SUPER::getAboutCanvas(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getAboutCanvas');
        return ($java::lang::Object::jloaded{'org::allbinary::game::displayable::canvas::BasicPaintablesCanvas'} // java::lang::Object::jload('org::allbinary::game::displayable::canvas::BasicPaintablesCanvas'))->new($self, ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::CanvasStrings'} // java::lang::Object::jload('org::allbinary::graphics::displayable::CanvasStrings'))->getInstance()->{ABOUT}, $self->createGameLayerManager(), ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::screen::AboutPaintableFactory'} // java::lang::Object::jload('org::allbinary::graphics::displayable::screen::AboutPaintableFactory'))->getInstance()->{paintableArray});
}


# throws Exception
sub getHelpPaintable {
    my ($self) = @_;
    return $self->SUPER::getHelpPaintable(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getHelpPaintable');
        die java::lang::Throwable::jnew('java::lang::Exception', $self->{commonStrings}->{NOT_IMPLEMENTED});
}


# throws Exception
sub createHighScoresCanvas {
    my ($self) = @_;
    return $self->SUPER::createHighScoresCanvas(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::createHighScoresCanvas');
        die java::lang::Throwable::jnew('java::lang::Exception', $self->{commonStrings}->{NOT_IMPLEMENTED});
}


# throws Exception
sub startGameCanvasRunnableInterface {
    my ($self) = @_;
    return $self->SUPER::startGameCanvasRunnableInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::startGameCanvasRunnableInterface');
        my $threadFactoryUtil = ($java::lang::Object::jloaded{'org::allbinary::thread::ThreadFactoryUtil'} // java::lang::Object::jload('org::allbinary::thread::ThreadFactoryUtil'))->getInstance();
        $self->{thread} = $threadFactoryUtil->getInstanceGameCanvasRunnable($self->{allbinaryGameCanvasRunnableInterface});
        $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append("Thread Priority: ")->appendint(int($self->{thread}->getPriority()))), $self, "startGameCanvasRunnableInterface");
        $self->{allbinaryGameCanvasRunnableInterface}->setThread($self->{thread});
        $threadFactoryUtil->start($self->{thread});
}


# throws Exception
sub stopGameCanvasRunnableInterface {
    my ($self) = @_;
    return $self->SUPER::stopGameCanvasRunnableInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::stopGameCanvasRunnableInterface');
        $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, $self->{gameStrings}->{STOP_GAME_CANVAS_RUNNABLE_INTERFACE});
        ($java::lang::Object::jloaded{'org::allbinary::game::layer::hud::event::GameNotificationEventHandler'} // java::lang::Object::jload('org::allbinary::game::layer::hud::event::GameNotificationEventHandler'))->getInstance()->removeAllListeners();
        ($java::lang::Object::jloaded{'org::allbinary::graphics::color::ColorChangeEventHandler'} // java::lang::Object::jload('org::allbinary::graphics::color::ColorChangeEventHandler'))->getInstance()->removeAllListeners();
        ($java::lang::Object::jloaded{'org::allbinary::game::displayable::canvas::GameEventHandlerUtil'} // java::lang::Object::jload('org::allbinary::game::displayable::canvas::GameEventHandlerUtil'))->removeAllListeners();
        my $gameCanvasRunnableInterface = $self->{allbinaryGameCanvasRunnableInterface};
        if (!java::lang::Object::jsame($gameCanvasRunnableInterface, ($org::allbinary::game::displayable::canvas::NullGameCanvasRunnable::NULL_GAME_CANVAS_RUNNABLE // java::lang::Object::jstatic('org::allbinary::game::displayable::canvas::NullGameCanvasRunnable', 'NULL_GAME_CANVAS_RUNNABLE')))
            ) {
            $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append("Set Running False: ")->append(java::lang::Object::jstring($gameCanvasRunnableInterface))), $self, $self->{gameStrings}->{STOP_GAME_CANVAS_RUNNABLE_INTERFACE});
            $gameCanvasRunnableInterface->setRunning(0);
        } else {
            $self->{logUtil}->putF("StopGame - Could Not Stop", $self, $self->{gameStrings}->{STOP_GAME_CANVAS_RUNNABLE_INTERFACE});
        }
        ($java::lang::Object::jloaded{'org::allbinary::thread::ThreadUtil'} // java::lang::Object::jload('org::allbinary::thread::ThreadUtil'))->getInstance()->join($self->{thread});
        my $progressCanvas = ($java::lang::Object::jloaded{'org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'} // java::lang::Object::jload('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'))->getInstance();
        if ($self->{features}->isFeature(($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::MainFeatureFactory'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::MainFeatureFactory'))->getInstance()->{LOAD_ALL})) {
            $progressCanvas->addNormalPortion(50, "Stopped Game Runnable");
        } else {
            $progressCanvas->addNormalPortion(50, "Stopped Main Runnable");
        }
        $self->{logUtil}->putF($self->{commonStrings}->{END}, $self, $self->{gameStrings}->{STOP_GAME_CANVAS_RUNNABLE_INTERFACE});
}


sub getGameCanvasRunnableInterface {
    my ($self) = @_;
    return $self->SUPER::getGameCanvasRunnableInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getGameCanvasRunnableInterface');
        return $self->{allbinaryGameCanvasRunnableInterface};
}


sub setGameCanvasRunnableInterface {
    my ($self, $gameCanvasRunnableInterface) = @_;
    return $self->SUPER::setGameCanvasRunnableInterface(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::displayable::canvas::GameCanvasRunnableInterface'))) && __PACKAGE__->can('SUPER::setGameCanvasRunnableInterface');
        $self->{allbinaryGameCanvasRunnableInterface} = $gameCanvasRunnableInterface;
}


sub createGameLayerManager {
    my ($self) = @_;
    return $self->SUPER::createGameLayerManager(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::createGameLayerManager');
        my $gameInfo = ($java::lang::Object::jloaded{'org::allbinary::game::GameInfo'} // java::lang::Object::jload('org::allbinary::game::GameInfo'))->new(($java::lang::Object::jloaded{'org::allbinary::game::GameTypeFactory'} // java::lang::Object::jload('org::allbinary::game::GameTypeFactory'))->getInstance()->{SINGLE_PLAYER}, ($org::allbinary::game::GameMode::SERVER // java::lang::Object::jstatic('org::allbinary::game::GameMode', 'SERVER')), ($java::lang::Object::jloaded{'org::allbinary::game::PlayerTypesFactory'} // java::lang::Object::jload('org::allbinary::game::PlayerTypesFactory'))->getInstance()->{PLAYER_TYPE_ONE}, 1, 1);
        return ($java::lang::Object::jloaded{'org::allbinary::game::layer::AllBinaryGameLayerManager'} // java::lang::Object::jload('org::allbinary::game::layer::AllBinaryGameLayerManager'))->new($self->{basicColorFactory}->{BLACK}, $self->{basicColorFactory}->{WHITE}, $gameInfo);
}


sub getGameOptionsForm {
    my ($self) = @_;
    return $self->SUPER::getGameOptionsForm(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getGameOptionsForm');
        my $layerManager = $self->createGameLayerManager();
        return ($java::lang::Object::jloaded{'org::allbinary::game::configuration::GameOptionsFormFactory'} // java::lang::Object::jload('org::allbinary::game::configuration::GameOptionsFormFactory'))->getInstance()->init($self, "Game Options", $layerManager->getBackgroundBasicColor(), $layerManager->getForegroundBasicColor());
}


# throws Exception
sub save {
    my ($self) = @_;
    return $self->SUPER::save(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::save');
        $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, $self->{commonStrings}->{SAVE});
        my $hashtable = $self->getCurrentStateHashtable();
        ($java::lang::Object::jloaded{'org::allbinary::game::configuration::persistance::GamePersistanceSingleton'} // java::lang::Object::jload('org::allbinary::game::configuration::persistance::GamePersistanceSingleton'))->getInstance()->save($self->{abeClientInformation}, $hashtable);
}


# throws Exception
sub getCurrentStateHashtable {
    my ($self) = @_;
    return $self->SUPER::getCurrentStateHashtable(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getCurrentStateHashtable');
        $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, "getCurrentStateHashtable");
        my $hashtable = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashtable();
        if (!java::lang::Object::jsame($self->{allbinaryGameCanvasRunnableInterface}, ($org::allbinary::game::displayable::canvas::NullGameCanvasRunnable::NULL_GAME_CANVAS_RUNNABLE // java::lang::Object::jstatic('org::allbinary::game::displayable::canvas::NullGameCanvasRunnable', 'NULL_GAME_CANVAS_RUNNABLE')))
            ) {
            my $currentHashtable = $self->{allbinaryGameCanvasRunnableInterface}->getCurrentStateHashtable();
            my $enumeration = $currentHashtable->keys();
            my $key = undef;
            while ($self->{enumerationUtil}->hasMoreElements($enumeration)) {
                $key = $self->{enumerationUtil}->nextElement($enumeration);
                $hashtable->put($key, $currentHashtable->get($key));
            }
        }
        return $hashtable;
}


sub setLoadGameForm {
    my ($self, $loadGameForm) = @_;
    return $self->SUPER::setLoadGameForm(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::configuration::LoadGameForm'))) && __PACKAGE__->can('SUPER::setLoadGameForm');
        $self->{loadGameForm} = $loadGameForm;
}


sub getLoadGameForm {
    my ($self) = @_;
    return $self->SUPER::getLoadGameForm(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getLoadGameForm');
        return $self->{loadGameForm};
}


sub setResized {
    my ($self, $resized) = @_;
    return $self->SUPER::setResized(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setResized');
        $self->{resized} = $resized;
}


sub isResized {
    my ($self) = @_;
    return $self->SUPER::isResized(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isResized');
        return $self->{resized};
}


sub isDemoLoading {
    my ($self) = @_;
    return $self->SUPER::isDemoLoading(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isDemoLoading');
        if ($self->{startedBefore}) {
            return 0;
        }
        my $displayable = $self->getDisplay()->getCurrent();
        if ((Scalar::Util::blessed($displayable) && $displayable->isa('org::allbinary::game::displayable::canvas::DemoCanvas'))) {
            my $demoCanvas = $displayable;
            if ($demoCanvas->isDemoLoading()) {
                return 1;
            }
        }
        return 0;
}

use java::lang::Object ();
use java::util::Enumeration ();
# lazy: use javax::microedition::lcdui::Canvas ();
# lazy: use javax::microedition::lcdui::Command ();
use javax::microedition::lcdui::CommandListener ();
# lazy: use javax::microedition::lcdui::Displayable ();
use javax::microedition::lcdui::NullCanvas ();
# lazy: use javax::microedition::midlet::MIDletStateChangeException ();
# lazy: use org::allbinary::J2MEUtil ();
# lazy: use org::allbinary::TsUtil ();
# lazy: use org::allbinary::business::advertisement::GameAdStateFactory ();
# lazy: use org::allbinary::canvas::FullScreenUtil ();
# lazy: use org::allbinary::canvas::GameStatisticsFactory ();
# lazy: use org::allbinary::debug::DebugFactory ();
# lazy: use org::allbinary::debug::DebugInterface ();
# lazy: use org::allbinary::game::GameAdState ();
# lazy: use org::allbinary::game::GameInfo ();
use org::allbinary::game::GameMode ();
# lazy: use org::allbinary::game::GameStrings ();
# lazy: use org::allbinary::game::GameTypeFactory ();
# lazy: use org::allbinary::game::PlayerTypesFactory ();
# lazy: use org::allbinary::game::commands::GameCommandsFactory ();
# lazy: use org::allbinary::game::configuration::GameOptionsForm ();
# lazy: use org::allbinary::game::configuration::GameOptionsFormFactory ();
# lazy: use org::allbinary::game::configuration::InGameFeatures ();
use org::allbinary::game::configuration::InGameOptionsForm ();
# lazy: use org::allbinary::game::configuration::InGameOptionsFormFactory ();
# lazy: use org::allbinary::game::configuration::LoadGameForm ();
# lazy: use org::allbinary::game::configuration::event::ChangedGameFeatureListener ();
# lazy: use org::allbinary::game::configuration::event::GameFeatureEventHandler ();
# lazy: use org::allbinary::game::configuration::feature::Features ();
# lazy: use org::allbinary::game::configuration::feature::GameFeatureFormUtil ();
# lazy: use org::allbinary::game::configuration::feature::MainFeatureFactory ();
# lazy: use org::allbinary::game::configuration::persistance::GamePersistanceSingleton ();
# lazy: use org::allbinary::game::configuration::persistance::KeyValuePersistance ();
# lazy: use org::allbinary::game::displayable::canvas::AllBinaryGameCanvas ();
# lazy: use org::allbinary::game::displayable::canvas::BasicPaintablesCanvas ();
# lazy: use org::allbinary::game::displayable::canvas::DemoCanvas ();
# lazy: use org::allbinary::game::displayable::canvas::GameCanvasRunnableInterface ();
# lazy: use org::allbinary::game::displayable::canvas::GameEventHandlerUtil ();
use org::allbinary::game::displayable::canvas::GameInputMappingCanvas ();
use org::allbinary::game::displayable::canvas::GameInputMappingInstructionsCanvas ();
# lazy: use org::allbinary::game::displayable::canvas::MenuListener ();
use org::allbinary::game::displayable::canvas::NullGameCanvasRunnable ();
# lazy: use org::allbinary::game::input::TextNotificationUtil ();
# lazy: use org::allbinary::game::layer::AllBinaryGameLayerManager ();
# lazy: use org::allbinary::game::layer::hud::event::GameNotificationEventHandler ();
# lazy: use org::allbinary::game::paint::help::HelpPaintable ();
# lazy: use org::allbinary::game::score::HighScoreCommands ();
# lazy: use org::allbinary::game::score::HighScoreCommandsFactory ();
# lazy: use org::allbinary::game::score::displayable::HighScoreTextBox ();
use org::allbinary::game::score::displayable::HighScoreUtil ();
# lazy: use org::allbinary::game::score::displayable::HighScoresCanvas ();
# lazy: use org::allbinary::game::state::GameStateFactory ();
# lazy: use org::allbinary::graphics::ResizableListenerHandler ();
# lazy: use org::allbinary::graphics::canvas::transition::progress::ProgressCanvas ();
# lazy: use org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory ();
# lazy: use org::allbinary::graphics::color::BasicColorFactory ();
# lazy: use org::allbinary::graphics::color::ColorChangeEventHandler ();
# lazy: use org::allbinary::graphics::displayable::CanvasStrings ();
# lazy: use org::allbinary::graphics::displayable::MyCanvas ();
# lazy: use org::allbinary::graphics::displayable::command::MyCommandsFactory ();
# lazy: use org::allbinary::graphics::displayable::screen::AboutCommandProcessor ();
# lazy: use org::allbinary::graphics::displayable::screen::AboutPaintableFactory ();
# lazy: use org::allbinary::graphics::displayable::screen::CommandForm ();
# lazy: use org::allbinary::graphics::displayable::screen::WebCommandProcessor ();
# lazy: use org::allbinary::input::AllBinarySensorManager ();
# lazy: use org::allbinary::input::event::VirtualKeyboardEventHandler ();
# lazy: use org::allbinary::input::motion::gesture::observer::BasicMotionGesturesHandler ();
# lazy: use org::allbinary::logic::communication::log::ForcedLogUtil ();
# lazy: use org::allbinary::logic::communication::log::PreLogUtil ();
# lazy: use org::allbinary::logic::math::SmallIntegerSingletonFactory ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::system::security::licensing::ClientInformationFactory ();
# lazy: use org::allbinary::logic::system::security::licensing::InApplicationPurchaseFactory ();
# lazy: use org::allbinary::logic::system::security::licensing::LockableFeature ();
# lazy: use org::allbinary::logic::system::security::licensing::LockableFeatureFactory ();
# lazy: use org::allbinary::logic::util::event::AllBinaryEventObject ();
# lazy: use org::allbinary::logic::util::event::EventStrings ();
# lazy: use org::allbinary::media::audio::AllBinaryMediaManager ();
# lazy: use org::allbinary::midlet::MidletStrings ();
use org::allbinary::midlet::ProgressMidlet ();
use org::allbinary::thread::NullThread ();
# lazy: use org::allbinary::thread::ThreadFactoryUtil ();
# lazy: use org::allbinary::thread::ThreadUtil ();
# lazy: use org::allbinary::time::TimeDelayHelper ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::EnumerationUtil ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::util::ABHashtable ();
# lazy: use org::allbinary::game::midlet::GameMidletStateFactory ();
# lazy: use org::allbinary::game::midlet::GameMidletEventHandler ();
# lazy: use org::allbinary::game::midlet::DemoGameMidletEvent ();
# lazy: use org::allbinary::game::midlet::DemoGameMidletStateFactory ();

1;

