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

package org::allbinary::game::displayable::canvas::DemoCanvas;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::canvas::RunnableCanvas','org::allbinary::game::displayable::canvas::GameCanvasRunnableInterface','org::allbinary::game::displayable::canvas::MenuListener','org::allbinary::graphics::displayable::event::DisplayChangeEventListener','org::allbinary::game::displayable::canvas::DemoPaintableInterface';

our $id = 0;
our $BOT_GAME_STATS = "Bot Game Statistics: ";
our $TYPE = 3;

sub _init_fields {
    my ($self) = @_;
    $self->{basicColorFactory} = 'org::allbinary::graphics::color::BasicColorFactory'->getInstance();
    $self->{myCommandsFactory} = 'org::allbinary::graphics::displayable::command::MyCommandsFactory'->getInstance();
    $self->{gameAdStateFactory} = 'org::allbinary::business::advertisement::GameAdStateFactory'->getInstance();
    $self->{gameInputStrings} = 'org::allbinary::game::input::GameInputStrings'->getInstance();
    $self->{gameStateFactory} = 'org::allbinary::game::state::GameStateFactory'->getInstance();
    $self->{threadFactoryUtil} = 'org::allbinary::thread::ThreadFactoryUtil'->getInstance();
    $self->{formUtil} = 'org::allbinary::game::displayable::canvas::FormUtil'->getInstance();
    $self->{fullscreenPaintable} = 'org::allbinary::graphics::displayable::screen::FullScreenPaintableFactory'->getInstance()->{paintable};
    $self->{basicGameDemoPaintable} = 'org::allbinary::graphics::paint::StatePaintableFactory'->getInstance();
    $self->{specialAnimationInterface} = 'org::allbinary::animation::special::SpecialAnimation'->getInstance();
    $self->{paintedSpecialAnimationInterface} = 'org::allbinary::animation::special::SpecialAnimation'->getInstance();
    $self->{fullScreenUtil} = 'org::allbinary::canvas::FullScreenUtil'->getInstance();
    $self->{gameCanvas} = 'org::allbinary::game::displayable::canvas::NullGameCanvas'->getInstance();
    $self->{highScoresHelper} = 'org::allbinary::game::score::HighScoresHelper'->new();
    $self->{realHighScoresPaintable} = 'org::allbinary::game::score::HighScoresPaintable'->new();
    $self->{highScoresPaintable} = 'org::allbinary::graphics::paint::NullPaintable'->getInstance();
    $self->{state} = 0;
    $self->{canvasThread} = ($org::allbinary::thread::NullThread::NULL_THREAD // java::lang::Object::jstatic('org::allbinary::thread::NullThread', 'NULL_THREAD'));
    $self->{timeDelayHelper} = 'org::allbinary::time::TimeDelayHelper'->new(6000);
    $self->{basicColor} = $self->{basicColorFactory}->{RED};
    $self->{abeClientInformation} = undef unless exists $self->{abeClientInformation};
    $self->{highScoresFactoryInterface} = undef unless exists $self->{highScoresFactoryInterface};
    $self->{menuInputProcessor} = 'org::allbinary::game::displayable::canvas::NoMenuInputProcessor'->getInstance();
    $self->{menuForm} = 'org::allbinary::graphics::form::ScrollSelectionForm'->getNullScrollSelectionForm();
    $self->{gameInitializationInterfaceFactoryInterface} = undef unless exists $self->{gameInitializationInterfaceFactoryInterface};
    $self->{initialized} = 0 unless exists $self->{initialized};
    $self->{demoGameRunnable} = undef unless exists $self->{demoGameRunnable};
    $self->{defaultPaintableInterface} = 'org::allbinary::graphics::paint::NullPaintable'->getInstance();
    $self->{paintableInterface} = 'org::allbinary::graphics::paint::NullPaintable'->getInstance();
    $self->{overlayPaintable} = undef unless exists $self->{overlayPaintable};
    $self->{progressPaintable} = 'org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'->getLazyInstance();
    $self->{tempWait} = 'org::allbinary::game::displayable::canvas::NullWaitGameRunnable'->getInstance()->{WAIT};
    $self->{inputToGameKeyMapping} = 'org::allbinary::game::input::PlatformInputMappingFactory'->getInstance()->getPersistentInputMappingInstance()->getInputMapping();
    $self->{gameRunnable} = 'org::allbinary::game::displayable::canvas::NullWaitGameRunnable'->getInstance();
    $self->{isSingleKeyRepeatableProcessing} = 'org::allbinary::game::configuration::feature::Features'->getInstance()->isFeature('org::allbinary::game::configuration::feature::InputFeatureFactory'->getInstance()->{SINGLE_KEY_REPEAT_PRESS});
    $self->{NONE} = 'org::allbinary::game::input::GameKeyFactory'->getInstance()->{NONE};
    $self->{gameKeyEventFactory} = 'org::allbinary::game::input::event::GameKeyEventFactory'->getInstance();
    $self->{lastKeyNotMapped} = -1;
    $self->{SET_STATE} = "setState";
    $self->{baseGameStatistics} = 'org::allbinary::canvas::GameStatisticsFactory'->getInstance();
}


sub new {
    my ($class, $abeClientInformation, $commandListener, $highScoresFactoryInterface, $paintable, $overlayPaintable, $gameInitializationInterfaceFactoryInterface, $isContinue) = @_;
    my $self = $class->SUPER::new($commandListener, 'org::allbinary::graphics::opengles::CurrentDisplayableFactory'->getInstance()->{DEFAULT_CHILD_NAME_LIST}, 1);
    _init_fields($self);
        # super(...) made $self above
        $self->{abeClientInformation} = $abeClientInformation;
        $self->setWait('org::allbinary::game::displayable::canvas::NullWaitGameRunnable'->getInstance()->{WAIT});
        $self->{gameInitializationInterfaceFactoryInterface} = $gameInitializationInterfaceFactoryInterface;
        'org::allbinary::game::init::GameInitializationUtil'->getInstance()->initDemo($abeClientInformation, $self, $gameInitializationInterfaceFactoryInterface);
        'org::allbinary::graphics::ResizableListenerHandler'->getInstance()->fireEvent(0);
        $self->{overlayPaintable} = $overlayPaintable;
        $self->{highScoresFactoryInterface} = $highScoresFactoryInterface;
        $self->setDefaultPaintableInterface($paintable);
        $self->setPaintableInterface($self->getDefaultPaintableInterface());
        if ($isContinue) {
            $self->addCommand('org::allbinary::game::commands::GameCommandsFactory'->getInstance()->{CONTINUE_COMMAND});
        }
        if ('org::allbinary::game::configuration::event::ChangedGameFeatureListener'->getInstance()->isChangedFeature('org::allbinary::game::configuration::feature::GameFeatureFactory'->getInstance()->{SOUND})) {
            $self->mediaInit();
        }
        $self->{demoGameRunnable} = 'org::allbinary::game::displayable::canvas::DemoGameStartupRunnable'->new($self);
        'org::allbinary::graphics::displayable::event::DisplayChangeEventHandler'->getInstance()->addListenerInterface($self);
    return $self;
}


sub onEvent {
    my ($self, $eventObject) = @_;
    return $self->SUPER::onEvent(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::util::event::AllBinaryEventObject'))) && __PACKAGE__->can('SUPER::onEvent');
        'org::allbinary::logic::communication::log::ForcedLogUtil'->log('org::allbinary::logic::util::event::EventStrings'->getInstance()->{PERFORMANCE_MESSAGE}, $self);
}


sub onDisplayChangeEvent {
    my ($self, $displayChangeEvent) = @_;
    return $self->SUPER::onDisplayChangeEvent(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::graphics::displayable::event::DisplayChangeEvent'))) && __PACKAGE__->can('SUPER::onDisplayChangeEvent');
        try {
            $self->{logUtil}->putF(java::lang::Object::jstring('org::allbinary::logic::string::StringMaker'->new()->append($self->{commonLabels}->{START_LABEL})->append(java::lang::Object::jstring($self->{displayInfo}))), $self, $self->{canvasStrings}->{ON_DISPLAY_CHANGE_EVENT});
            my $scrollSelectionForm = $self->getMenuForm();
            if (defined($scrollSelectionForm)) {
                my $formType = 'org::allbinary::graphics::form::FormTypeFactory'->getInstance()->getFormType();
                my $rectangle = $self->{formUtil}->createFormRectangle();
                $scrollSelectionForm->init($rectangle, $formType);
            }
            $self->{overlayPaintable}->init();
        } catch ($e) {
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{canvasStrings}->{ON_DISPLAY_CHANGE_EVENT}, $e);
        }
}


sub getCustomCommands {
    my ($self) = @_;
    return $self->SUPER::getCustomCommands(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getCustomCommands');
        my $gameCommandsFactory = 'org::allbinary::game::commands::GameCommandsFactory'->getInstance();
        if ('org::allbinary::J2MEUtil'->isHTML()) {
            my $commandArray = [$gameCommandsFactory->{START_COMMAND}, 'org::allbinary::game::score::HighScoreCommands'->getInstance()->{DISPLAY}, ($org::allbinary::game::displayable::canvas::GameInputMappingCanvas::DISPLAY // java::lang::Object::jstatic('org::allbinary::game::displayable::canvas::GameInputMappingCanvas', 'DISPLAY')), $gameCommandsFactory->{DISPLAY_ABOUT}];
            return $commandArray;
        } else {
            my $commandList = 'org::allbinary::util::BasicArrayListD'->new();
            $commandList->add($gameCommandsFactory->{START_COMMAND});
            my $inApplicationPurchaseFactory = 'org::allbinary::logic::system::security::licensing::InApplicationPurchaseFactory'->getInstance();
            if ($inApplicationPurchaseFactory->isEnabled()) {
                my $list = 'org::allbinary::logic::system::security::licensing::LockableFeatureFactory'->getInstance()->getList();
                if ($list->size() > 0 && !($inApplicationPurchaseFactory->isPurchased($list->get(0)))) {
                    $commandList->add($gameCommandsFactory->{BUY_COMMAND});
                }
            }
            $commandList->add('org::allbinary::game::score::HighScoreCommands'->getInstance()->{DISPLAY});
            try {
                my $isOverScan = 'org::allbinary::logic::system::os::OperatingSystemFactory'->getInstance()->getOperatingSystemInstance()->isOverScan();
                if (($org::allbinary::game::layer::SWTUtil::isSWT // java::lang::Object::jstatic('org::allbinary::game::layer::SWTUtil', 'isSWT'))) {
                    $commandList->add(($org::allbinary::game::displayable::canvas::GameInputMappingCanvas::DISPLAY // java::lang::Object::jstatic('org::allbinary::game::displayable::canvas::GameInputMappingCanvas', 'DISPLAY')));
                } elsif (!($isOverScan)) {
                    $commandList->add($gameCommandsFactory->{DISPLAY_OPTIONS});
                    $commandList->add($gameCommandsFactory->{DISPLAY_LOAD_FORM});
                    $commandList->add(($org::allbinary::game::displayable::canvas::GameInputMappingCanvas::DISPLAY // java::lang::Object::jstatic('org::allbinary::game::displayable::canvas::GameInputMappingCanvas', 'DISPLAY')));
                }
            } catch ($e) {
            }
            $commandList->add($gameCommandsFactory->{DISPLAY_ABOUT});
            my $commandArray = $commandList->toArray();
            return $commandArray;
        }
}


sub initCommands {
    my ($self, $cmdListener) = @_;
    return $self->SUPER::initCommands(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::initCommands');
        $self->removeAllCommands();
        my $commandArray = $self->getCustomCommands();
        my $size = scalar(@{$commandArray});
        for (my $index = 0; $index < $size; $index++) {
            $self->addCommand($commandArray->[$index]);
        }
        'org::allbinary::canvas::CustomGameMenuUtil'->add($self);
        $self->setCommandListener($cmdListener);
}


# throws Exception
sub initPostPaint {
    my ($self) = @_;
    return $self->SUPER::initPostPaint(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::initPostPaint');
}


# throws Exception
sub mediaInit {
    my ($self) = @_;
    return $self->SUPER::mediaInit(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::mediaInit');
        'org::allbinary::media::audio::AllBinaryMediaManager'->init('org::allbinary::media::audio::EarlySoundsFactory'->getInstance());
}


sub itemStateChanged {
    my ($self, $item) = @_;
    return $self->SUPER::itemStateChanged(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::itemStateChanged');
        'org::allbinary::logic::communication::log::ForcedLogUtil'->log($self->{commonStrings}->{NOT_IMPLEMENTED}, $self);
}


# throws Exception
sub initMenu {
    my ($self) = @_;
    return $self->SUPER::initMenu(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::initMenu');
        $self->close();
        my $commandTextItemArrayFactory = 'org::allbinary::game::displayable::canvas::DemoLimitedCommandTextItemArrayFactory'->getInstance()->getCommandTextItemArrayFactory();
        my $items = $commandTextItemArrayFactory->getInstance($self->getCommandStack(), $self->{basicColorFactory}->{BLACK}, $self->{basicColorFactory}->{WHITE});
        my $formType = 'org::allbinary::graphics::form::FormTypeFactory'->getInstance()->getFormType();
        my $rectangle = $self->{formUtil}->createFormRectangle();
        'org::allbinary::logic::communication::log::PreLogUtil'->put(java::lang::Object::jstring('org::allbinary::logic::string::StringMaker'->new()->append($self->{commonLabels}->{START_LABEL})->append(java::lang::Object::jstring($self->{displayInfo}))), $self, "initMenu");
        my $scrollSelectionForm = 'org::allbinary::graphics::form::CommandCurrentSelectionFormFactory'->getInstance('org::allbinary::logic::string::StringUtil'->getInstance()->{EMPTY_STRING}, $items, $rectangle, $formType, 15, 1, $self->{basicColorFactory}->{BLACK}, $self->{basicColorFactory}->{WHITE});
        $self->setMenuForm($scrollSelectionForm);
        my $formType2 = 'org::allbinary::graphics::form::FormTypeFactory'->getInstance()->getFormType();
        my $rectangle2 = $self->{formUtil}->createFormRectangle();
        $scrollSelectionForm->init($rectangle2, $formType2);
        if (!java::lang::Object::jsame($self->getMenuForm(), 'org::allbinary::graphics::form::ScrollSelectionFormNoneFactory'->getInstance())
            ) {
            $self->setMenuInputProcessor('org::allbinary::game::displayable::canvas::CommandFormInputProcessor'->new('org::allbinary::util::BasicArrayListD'->new(), -1, $self, $self->getMenuForm()));
        }
        $self->open();
}


sub open {
    my ($self) = @_;
    return $self->SUPER::open(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::open');
        'org::allbinary::input::motion::gesture::observer::BasicMotionGesturesHandler'->getInstance()->addListenerInterface($self->getMenuInputProcessor());
        'org::allbinary::game::input::event::GameKeyEventHandler'->getInstance()->addListener($self->getMenuInputProcessor());
}


sub close {
    my ($self) = @_;
    return $self->SUPER::close(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::close');
        'org::allbinary::input::motion::gesture::observer::BasicMotionGesturesHandler'->getInstance()->removeListener($self->getMenuInputProcessor());
        'org::allbinary::game::input::event::GameKeyEventHandler'->getInstance()->removeListener($self->getMenuInputProcessor());
}


sub getSourceId {
    my ($self) = @_;
    return $self->SUPER::getSourceId(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getSourceId');
        return unpack('l', pack('L', ($org::allbinary::game::displayable::canvas::DemoCanvas::id) & 0xffffffff));
}


sub keyPressed {
    my ($self, $keyCode) = @_;
    return $self->SUPER::keyPressed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::keyPressed');
        $self->keyPressedByDevice($keyCode, 0);
}


sub keyReleased {
    my ($self, $keyCode) = @_;
    return $self->SUPER::keyReleased(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::keyReleased');
        $self->keyReleasedByDevice($keyCode, 0);
}


sub keyRepeated {
    my ($self, $keyCode) = @_;
    return $self->SUPER::keyRepeated(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::keyRepeated');
        $self->keyRepeatedByDevice($keyCode, 0);
}


sub keyPressedByDevice {
    my ($self, $keyCode, $deviceId) = @_;
    return $self->SUPER::keyPressedByDevice(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::keyPressedByDevice');
        $self->addGameKeyEvent($keyCode, 0);
}


sub keyReleasedByDevice {
    my ($self, $keyCode, $deviceId) = @_;
    return $self->SUPER::keyReleasedByDevice(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::keyReleasedByDevice');
        $self->removeGameKeyEvent($keyCode, 0);
}


sub keyRepeatedByDevice {
    my ($self, $keyCode, $deviceId) = @_;
    return $self->SUPER::keyRepeatedByDevice(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::keyRepeatedByDevice');
        if ($self->{isSingleKeyRepeatableProcessing}) {
            $self->addGameKeyEvent($keyCode, 1);
        }
}


sub addGameKeyEvent {
    my ($self, $keyCode, $repeated) = @_;
    return $self->SUPER::addGameKeyEvent(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::addGameKeyEvent');
        try {
            my $gameKey = $self->{inputToGameKeyMapping}->getInstanceForCanvas($self, $keyCode);
            if (!java::lang::Object::jsame($gameKey, $self->{NONE})
            ) {
                my $gameKeyEvent = $self->{gameKeyEventFactory}->getInstanceForInput($self, $gameKey);
                'org::allbinary::game::input::event::DownGameKeyEventHandler'->getInstance()->fireEvent($gameKeyEvent);
            } else {
                if ($self->{lastKeyNotMapped} != $keyCode) {
                    $self->{lastKeyNotMapped} = $keyCode;
                    $self->{logUtil}->putF(java::lang::Object::jstring('org::allbinary::logic::string::StringMaker'->new()->append($self->{gameInputStrings}->{NO_KEY})->appendint($keyCode)), $self, $self->{gameInputStrings}->{ADD_KEY_EVENT});
                }
            }
        } catch ($e) {
            $self->{logUtil}->put("Key Event Error", $self, $self->{gameInputStrings}->{ADD_KEY_EVENT}, $e);
        }
}


sub removeGameKeyEvent {
    my ($self, $keyCode, $repeated) = @_;
    return $self->SUPER::removeGameKeyEvent(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::removeGameKeyEvent');
        try {
            my $gameKey = $self->{inputToGameKeyMapping}->getInstanceForCanvas($self, $keyCode);
            if (!java::lang::Object::jsame($gameKey, $self->{NONE})
            ) {
                my $gameKeyEvent = $self->{gameKeyEventFactory}->getInstanceForInput($self, $gameKey);
                'org::allbinary::game::input::event::UpGameKeyEventHandler'->getInstance()->fireEvent($gameKeyEvent);
            } else {
                $self->{logUtil}->putF(java::lang::Object::jstring('org::allbinary::logic::string::StringMaker'->new()->append($self->{gameInputStrings}->{NO_KEY})->appendint($keyCode)), $self, $self->{gameInputStrings}->{REMOVE_KEY_EVENT});
            }
        } catch ($e) {
            $self->{logUtil}->put("Key Event Error", $self, $self->{gameInputStrings}->{REMOVE_KEY_EVENT}, $e);
        }
}


sub pause {
    my ($self) = @_;
    return $self->SUPER::pause(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::pause');
        $self->close();
        $self->setPaused(1);
        $self->{gameRunnable} = 'org::allbinary::game::displayable::canvas::NullWaitGameRunnable'->getInstance();
        $self->{gameCanvas}->pause();
}


sub unPause {
    my ($self) = @_;
    return $self->SUPER::unPause(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::unPause');
        $self->open();
        $self->{gameCanvas}->unPause();
        $self->{gameRunnable} = $self->{gameCanvas}->{gameRunnable};
        $self->setPaused(0);
}


sub isPausable {
    my ($self) = @_;
    return $self->SUPER::isPausable(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isPausable');
        if (java::lang::Object::jsame('org::allbinary::graphics::opengles::CurrentDisplayableFactory'->getInstance()->getUsedRunnable(), 'org::allbinary::game::displayable::canvas::NullWaitGameRunnable'->getInstance())
            ) {
            return 1;
        } else {
            return 0;
        }
}


sub isGameOver {
    my ($self) = @_;
    return $self->SUPER::isGameOver(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isGameOver');
        $self->{logUtil}->putF(java::lang::Object::jstring('org::allbinary::logic::string::StringMaker'->new()->append($self->{commonStrings}->{NOT_IMPLEMENTED})->append(" since not a game")), $self, "isGameOver");
        return 0;
}


# throws Exception
sub setLoadStateHashtable {
    my ($self, $hashtable) = @_;
    return $self->SUPER::setLoadStateHashtable(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::util::ABHashtable'))) && __PACKAGE__->can('SUPER::setLoadStateHashtable');
        $self->{logUtil}->putF("Trying to continue a demo lol - only continue a game canvas not the demo", $self, "setLoadStateHashtable");
}


# throws Exception
sub getLoadStateHashtable {
    my ($self) = @_;
    return $self->SUPER::getLoadStateHashtable(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getLoadStateHashtable');
        $self->{logUtil}->putF("Trying to continue a demo lol - only continue a game canvas not the demo", $self, "getLoadStateHashtable");
        return $self->{stdUtil}->{NULL_TABLE};
}


# throws Exception
sub getCurrentStateHashtable {
    my ($self) = @_;
    return $self->SUPER::getCurrentStateHashtable(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getCurrentStateHashtable');
        $self->{logUtil}->putF("Trying to save the AI lol", $self, "getCurrentStateHashtable");
        return $self->{stdUtil}->{NULL_TABLE};
}


sub setHighScoreSubmitted {
    my ($self, $isNotUsed) = @_;
    return $self->SUPER::setHighScoreSubmitted(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setHighScoreSubmitted');
}


sub paint {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
        $self->{paintableInterface}->paint($graphics);
        $self->{paintedSpecialAnimationInterface}->paintXY($graphics, 0, 0);
        $self->{highScoresPaintable}->paint($graphics);
        $self->getBasicGameDemoPaintable()->paint($graphics);
        $self->{overlayPaintable}->paint($graphics);
        $self->{fullscreenPaintable}->paint($graphics);
        $self->{progressPaintable}->paint($graphics);
}


sub paintThreed {
    my ($self, $graphics) = @_;
    return $self->SUPER::paintThreed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paintThreed');
        $self->{paintableInterface}->paintThreed($graphics);
        $self->{paintedSpecialAnimationInterface}->paintThreedXYZ($graphics, 0, 0, 0);
}


sub processGameOver {
    my ($self) = @_;
    return $self->SUPER::processGameOver(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::processGameOver');
        $self->{logUtil}->putF("Not Implemented since not a game", $self, "setGameOver");
}


sub demoStateChange {
    my ($self) = @_;
    return $self->SUPER::demoStateChange(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::demoStateChange');
        my $newState = $self->{state} + 1;
        if ($newState > 2) {
            $newState = 0;
        } elsif ($newState == 2) {
            if (!($self->{highScoresHelper}->isAnyHighScores())) {
                $newState = 0;
            } else {
                my $highScores = $self->{highScoresHelper}->getNextHighScores();
                if (java::lang::Object::jsame($highScores, 'org::allbinary::game::score::NullHighScoresSingletonFactory'->getInstance())
            ) {
                    $newState = 0;
                } else {
                    $self->getRealHighScoresPaintable()->setHighScores($highScores);
                }
            }
        }
        $self->setState($newState);
        $self->updateDemoState();
}


sub updateDemoState {
    my ($self) = @_;
    return $self->SUPER::updateDemoState(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::updateDemoState');
        'org::allbinary::logic::communication::log::PreLogUtil'->put(java::lang::Object::jstring('org::allbinary::logic::math::SmallIntegerSingletonFactory'->getInstance()->createInstance($self->{state})), $self, $self->{SET_STATE});
        $self->getBasicGameDemoPaintable()->setState($self->{state});
        if ($self->{state} == 0) {
            $self->{highScoresPaintable} = 'org::allbinary::graphics::paint::NullPaintable'->getInstance();
            $self->{paintedSpecialAnimationInterface} = $self->getSpecialAnimationInterface();
            if (!($self->{demoGameRunnable}->isRunning()) && $self->{gameCanvas}->isInitialized()) {
                $self->getSpecialAnimationInterface()->reset();
            }
        } elsif ($self->{state} == 1) {
            $self->{paintedSpecialAnimationInterface} = 'org::allbinary::animation::special::SpecialAnimation'->getInstance();
        } elsif ($self->{state} == 2) {
            $self->{highScoresPaintable} = $self->getRealHighScoresPaintable();
        }
        my $gameAdState = $self->{gameAdStateFactory}->getCurrentInstance();
        $gameAdState->processPageAdState();
}


# throws Exception
sub getNextRandom {
    my ($self) = @_;
    return $self->SUPER::getNextRandom(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getNextRandom');
        die ($self->{commonStrings}->{NOT_IMPLEMENTED});
}


# throws Exception
sub createGameLayerManager {
    my ($self, $randomValue) = @_;
    return $self->SUPER::createGameLayerManager(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::createGameLayerManager');
        die ($self->{commonStrings}->{NOT_IMPLEMENTED});
}


# throws Exception
sub createRunnable {
    my ($self, $randomLevel) = @_;
    return $self->SUPER::createRunnable(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::createRunnable');
        die ($self->{commonStrings}->{NOT_IMPLEMENTED});
}


# throws Exception
sub create {
    my ($self) = @_;
    return $self->SUPER::create(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::create');
        'org::allbinary::logic::communication::log::PreLogUtil'->put($self->{commonStrings}->{START}, $self, "create");
        $self->{highScoresPaintable} = 'org::allbinary::graphics::paint::NullPaintable'->getInstance();
        my $randomLevel = $self->getNextRandom();
        $self->{gameCanvas} = $self->createRunnable($randomLevel);
        $self->{basicColor} = $self->{gameCanvas}->getLayerManager()->getForegroundBasicColor();
        $self->getRealHighScoresPaintable()->setBasicColorP($self->{basicColor});
        $self->{gameCanvas}->setGameCanvasStartListener($self);
        my $gameInfo = $self->{gameCanvas}->getLayerManager()->getGameInfo();
        $self->getHighScoresFactoryInterface()->fetchHighScores($gameInfo, $self->{highScoresHelper});
}


# throws Exception
sub start {
    my ($self) = @_;
    return $self->SUPER::start(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::start');
        my $gameCanvas = $self->{gameCanvas};
        'org::allbinary::logic::communication::log::PreLogUtil'->put(java::lang::Object::jstring('org::allbinary::logic::string::StringMaker'->new()->append("Game Thread in DemoCanvas: ")->append($self->{stringUtil}->toString($gameCanvas))), $self, $self->{commonStrings}->{START});
        $self->{canvasThread} = $self->{threadFactoryUtil}->getInstanceGameCanvasRunnable($gameCanvas);
        $self->{gameCanvas}->setThread($self->{canvasThread});
        $self->{threadFactoryUtil}->start($self->{canvasThread});
        if (java::lang::Object::jsame($self->getWait(), 'org::allbinary::game::displayable::canvas::NullWaitGameRunnable'->getInstance()->{WAIT})
            ) {
            $self->setWait($self->getTempWait());
        }
}


sub preDemoProcess {
    my ($self) = @_;
    return $self->SUPER::preDemoProcess(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::preDemoProcess');
        if (!($self->{gameCanvas}->isInitialized()) || java::lang::Object::jsame($self->{gameCanvas}->getTitle(), ($org::allbinary::game::displayable::canvas::NullGameCanvas::NO_GAME // java::lang::Object::jstatic('org::allbinary::game::displayable::canvas::NullGameCanvas', 'NO_GAME')))
            ) {
            if ('org::allbinary::media::audio::AllBinaryMediaManager'->update()) {
                if (!('org::allbinary::media::audio::PrimaryPlayerQueueFactory'->getInstance()->process())) {
                    'org::allbinary::media::audio::SecondaryPlayerQueueFactory'->getInstance()->process();
                }
            }
        }
        $self->{overlayPaintable}->update();
}


# throws Exception
sub process {
    my ($self) = @_;
    return $self->SUPER::process(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::process');
        $self->SUPER::process();
        $self->getMenuInputProcessor()->processInputList();
        $self->preDemoProcess();
        if ($self->{state} == 0) {
            my $indexedAnimationBehavior = ($self->getSpecialAnimationInterface()->getAnimationBehavior());
            if ($indexedAnimationBehavior->{loopIndex} < 1) {
                $self->{timeDelayHelper}->setStartTimeTNT();
            }
            my $demoGameMidlet = $self->getCustomCommandListener();
            if (!java::lang::Object::jsame($self->{gameCanvas}, 'org::allbinary::game::displayable::canvas::NullGameCanvas'->getInstance())
             && $self->{gameCanvas}->isGameOver()) {
                $self->stopGameDemo();
                my $randomLevel = $self->getNextRandom();
                my $gameInfo = $self->{gameCanvas}->getLayerManager()->getGameInfo();
                $gameInfo->setCurrentLevel($randomLevel);
                $self->{gameCanvas}->setGameOver(0);
                $self->start();
            } elsif (java::lang::Object::jsame($self->{gameCanvas}, 'org::allbinary::game::displayable::canvas::NullGameCanvas'->getInstance())
             && $demoGameMidlet->isReady()) {
                if (!($self->{demoGameRunnable}->isRunning())) {
                    $self->startDemoGame();
                    $self->{demoGameRunnable}->setRunning(1);
                    my $thread = $self->{threadFactoryUtil}->getInstanceForRunnable($self->{demoGameRunnable});
                    $self->{demoGameRunnable}->setThread($thread);
                    $self->{threadFactoryUtil}->start($thread);
                }
            }
        }
}


# throws Exception
sub startDemoGame {
    my ($self) = @_;
    return $self->SUPER::startDemoGame(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::startDemoGame');
        'org::allbinary::game::displayable::canvas::DemoCanvasProgressUtil'->showProgress($self);
}


# throws Exception
sub stopGameDemo {
    my ($self) = @_;
    return $self->SUPER::stopGameDemo(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::stopGameDemo');
        if (!java::lang::Object::jsame($self->{gameCanvas}, 'org::allbinary::game::displayable::canvas::NullGameCanvas'->getInstance())
            ) {
            $self->{logUtil}->putF("Set Running False", $self, "stopGameDemo");
            $self->{gameCanvas}->setRunning(0);
        }
        'org::allbinary::thread::ThreadUtil'->getInstance()->join($self->{canvasThread});
}


sub showGamePaintable {
    my ($self) = @_;
    return $self->SUPER::showGamePaintable(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::showGamePaintable');
        my $METHOD_NAME = "showGamePaintable";
        'org::allbinary::logic::communication::log::PreLogUtil'->put($self->{commonStrings}->{START}, $self, $METHOD_NAME);
        my $isDefault = 'org::allbinary::J2MEUtil'->isHTML();
        if (!java::lang::Object::jsame($self->{gameCanvas}, 'org::allbinary::game::displayable::canvas::NullGameCanvas'->getInstance())
             && ($self->{gameCanvas}->isRunning() || $isDefault || ($org::allbinary::game::layer::SWTUtil::isSWT // java::lang::Object::jstatic('org::allbinary::game::layer::SWTUtil', 'isSWT'))) && !((java::lang::Object::jsame($self->{gameCanvas}->getType(), ($org::allbinary::game::displayable::canvas::NullGameCanvas::TYPE // java::lang::Object::jstatic('org::allbinary::game::displayable::canvas::NullGameCanvas', 'TYPE')))
            ))) {
            $self->{gameRunnable} = $self->{gameCanvas}->{gameRunnable};
            'org::allbinary::logic::communication::log::PreLogUtil'->put("Showing Game", $self, $METHOD_NAME);
            $self->setPaintableInterface($self->{gameCanvas});
        } else {
            $self->{gameRunnable} = 'org::allbinary::game::displayable::canvas::NullWaitGameRunnable'->getInstance();
            'org::allbinary::logic::communication::log::PreLogUtil'->put("Not Showing Game", $self, $METHOD_NAME);
            $self->setPaintableInterface($self->getDefaultPaintableInterface());
        }
}


sub isReadyForStateChange {
    my ($self) = @_;
    return $self->SUPER::isReadyForStateChange(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isReadyForStateChange');
        return !($self->{demoGameRunnable}->isRunning()) && $self->{gameCanvas}->isInitialized();
}


# throws Exception
sub processGame {
    my ($self) = @_;
    return $self->SUPER::processGame(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::processGame');
        $self->{gameRunnable}->run();
        if (!($self->{specialAnimationInterface}->isComplete()) && $self->isReadyForStateChange()) {
            $self->{specialAnimationInterface}->nextFrame();
        }
        if ($self->{timeDelayHelper}->isTimeTNT() && $self->isReadyForStateChange()) {
            $self->demoStateChange();
        } else {
            $self->process();
        }
}


sub run {
    my ($self) = @_;
    return $self->SUPER::run(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::run');
        $self->{logUtil}->putF($self->{commonStrings}->{START_RUNNABLE}, $self, $self->{commonStrings}->{RUN});
        try {
            my $progressCanvas = 'org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'->getInstance();
            my $features = 'org::allbinary::game::configuration::feature::Features'->getInstance();
            my $openGLFeatureFactory = 'org::allbinary::graphics::opengles::OpenGLFeatureFactory'->getInstance();
            $progressCanvas->addNormalPortion(50, "Demo Thread");
            $self->setCurrentThread();
            $self->setRunning(1);
            if ($features->isFeature('org::allbinary::game::configuration::feature::MainFeatureFactory'->getInstance()->{LOAD_ONDEMAND})) {
                $progressCanvas->end();
            } else {
                $progressCanvas->addNormalPortion(50, "Demo Thread Running");
            }
            $self->{fullScreenUtil}->initOnRun($self, $self->getCustomCommandListener());
            $self->initMenu();
            $self->initPostPaint();
            $self->updateDemoState();
            if ($features->isDefault($openGLFeatureFactory->{OPENGL_AS_GAME_THREAD})) {
                while (java::lang::Object::jsame($self->{gameCanvas}, 'org::allbinary::game::displayable::canvas::NullGameCanvas'->getInstance())
             || !($self->{gameCanvas}->isInitialized())) {
                    $self->{loopTimeHelper}->setStartTimeTNT();
                    $self->processGame();
                    $self->processLoopSleep();
                }
                my $demoGameRunnable = 'org::allbinary::game::displayable::canvas::DemoGameRunnable'->new($self);
                my $currentDisplayableFactory = 'org::allbinary::graphics::opengles::CurrentDisplayableFactory'->getInstance();
                $currentDisplayableFactory->setRunnable($demoGameRunnable);
                $currentDisplayableFactory->setMyCanvas($self);
                'org::allbinary::graphics::opengles::OpenGLThreadUtil'->getInstance()->onResume();
            }
            if ($features->isDefault($openGLFeatureFactory->{OPENGL_AS_GAME_THREAD}) || 'org::allbinary::J2MEUtil'->isHTML()) {
                my $demoGameRunnable = 'org::allbinary::game::displayable::canvas::DemoGameRunnable'->new($self);
                my $currentDisplayableFactory = 'org::allbinary::graphics::opengles::CurrentDisplayableFactory'->getInstance();
                $currentDisplayableFactory->setRunnable($demoGameRunnable);
                $currentDisplayableFactory->setMyCanvas($self);
            } else {
                while ($self->isRunning()) {
                    $self->run3();
                }
                $self->end();
            }
        } catch ($e) {
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{RUN}, $e);
        }
        $self->{logUtil}->putF($self->{commonStrings}->{END_RUNNABLE}, $self, $self->{commonStrings}->{RUN});
}


# throws Exception
sub run3 {
    my ($self) = @_;
    return $self->SUPER::run3(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::run3');
        $self->{loopTimeHelper}->setStartTimeTNT();
        $self->processGame();
        $self->processLoopSleep();
}


sub setRunning {
    my ($self, $running) = @_;
    return $self->SUPER::setRunning(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setRunning');
        $self->SUPER::setRunning($running);
        try {
            my $features = 'org::allbinary::game::configuration::feature::Features'->getInstance();
            my $openGLFeatureFactory = 'org::allbinary::graphics::opengles::OpenGLFeatureFactory'->getInstance();
            if ($running) {
            } else {
                if (($features->isDefault($openGLFeatureFactory->{OPENGL}) || 'org::allbinary::J2MEUtil'->isHTML()) || ($org::allbinary::game::layer::SWTUtil::isSWT // java::lang::Object::jstatic('org::allbinary::game::layer::SWTUtil', 'isSWT'))) {
                    my $currentDisplayableFactory = 'org::allbinary::graphics::opengles::CurrentDisplayableFactory'->getInstance();
                    $currentDisplayableFactory->clearRunnable();
                    $self->end();
                }
            }
        } catch ($e) {
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{SET_RUNNING}, $e);
        }
}


# throws Exception
sub end {
    my ($self) = @_;
    return $self->SUPER::end(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::end');
        my $progressCanvas = 'org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'->getInstance();
        my $features = 'org::allbinary::game::configuration::feature::Features'->getInstance();
        $self->{baseGameStatistics}->add(java::lang::Object::jstring('org::allbinary::logic::string::StringMaker'->new()->append($org::allbinary::game::displayable::canvas::DemoCanvas::BOT_GAME_STATS)->append(java::lang::Object::jstring($self->{baseGameStatistics}))->append('org::allbinary::string::CommonSeps'->getInstance()->{NEW_LINE})));
        $self->{baseGameStatistics}->init();
        if ($features->isFeature('org::allbinary::game::configuration::feature::MainFeatureFactory'->getInstance()->{LOAD_ONDEMAND})) {
            $progressCanvas->start();
        }
        $self->{logUtil}->putF("Demo End", $self, $self->{commonStrings}->{RUN});
        $self->close();
        'org::allbinary::graphics::displayable::event::DisplayChangeEventHandler'->getInstance()->removeListener($self);
        $self->stopGameDemo();
}


sub setGameState {
    my ($self, $gameState) = @_;
    return $self->SUPER::setGameState(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::state::GameState'))) && __PACKAGE__->can('SUPER::setGameState');
}


sub getGameState {
    my ($self) = @_;
    return $self->SUPER::getGameState(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getGameState');
        return $self->{gameStateFactory}->{PLAYING_GAME_STATE};
}


sub getGameCanvasRunnableInterface {
    my ($self) = @_;
    return $self->SUPER::getGameCanvasRunnableInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getGameCanvasRunnableInterface');
        return $self->{gameCanvas};
}


sub isDemoLoading {
    my ($self) = @_;
    return $self->SUPER::isDemoLoading(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isDemoLoading');
        my $gameCanvas = $self->{gameCanvas};
        if (java::lang::Object::jsame($gameCanvas, 'org::allbinary::game::displayable::canvas::NullGameCanvas'->getInstance())
            ) {
            return 1;
        } elsif ($gameCanvas->isInitialized()) {
            return 0;
        }
        return 1;
}


sub getState {
    my ($self) = @_;
    return $self->SUPER::getState(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getState');
        return unpack('l', pack('L', ($self->{state}) & 0xffffffff));
}


sub setState {
    my ($self, $state) = @_;
    return $self->SUPER::setState(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setState');
        $self->{state} = $state;
}


sub isHighScoreSubmitted {
    my ($self) = @_;
    return $self->SUPER::isHighScoreSubmitted(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isHighScoreSubmitted');
        $self->{logUtil}->putF("Wow the AI got a high score!", $self, "isHighScoreSubmitted");
        return 0;
}


sub getRealHighScoresPaintable {
    my ($self) = @_;
    return $self->SUPER::getRealHighScoresPaintable(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getRealHighScoresPaintable');
        return $self->{realHighScoresPaintable};
}


sub setSpecialAnimationInterface {
    my ($self, $specialAnimationInterface) = @_;
    return $self->SUPER::setSpecialAnimationInterface(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::animation::special::SpecialAnimation'))) && __PACKAGE__->can('SUPER::setSpecialAnimationInterface');
        $specialAnimationInterface->setFrame(0);
        $self->{specialAnimationInterface} = $specialAnimationInterface;
}


sub getSpecialAnimationInterface {
    my ($self) = @_;
    return $self->SUPER::getSpecialAnimationInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getSpecialAnimationInterface');
        return $self->{specialAnimationInterface};
}


sub setPaintableInterface {
    my ($self, $paintableInterface) = @_;
    return $self->SUPER::setPaintableInterface(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::graphics::paint::PaintableInterface'))) && __PACKAGE__->can('SUPER::setPaintableInterface');
        $self->{paintableInterface} = $paintableInterface;
}


sub getPaintableInterface {
    my ($self) = @_;
    return $self->SUPER::getPaintableInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getPaintableInterface');
        return $self->{paintableInterface};
}


sub setDefaultPaintableInterface {
    my ($self, $defaultPaintableInterface) = @_;
    return $self->SUPER::setDefaultPaintableInterface(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::graphics::paint::Paintable'))) && __PACKAGE__->can('SUPER::setDefaultPaintableInterface');
        $self->{defaultPaintableInterface} = $defaultPaintableInterface;
}


sub getDefaultPaintableInterface {
    my ($self) = @_;
    return $self->SUPER::getDefaultPaintableInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getDefaultPaintableInterface');
        return $self->{defaultPaintableInterface};
}


sub getHighScoresFactoryInterface {
    my ($self) = @_;
    return $self->SUPER::getHighScoresFactoryInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getHighScoresFactoryInterface');
        return $self->{highScoresFactoryInterface};
}


sub setMenuInputProcessor {
    my ($self, $menuInputProcessor) = @_;
    return $self->SUPER::setMenuInputProcessor(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setMenuInputProcessor');
        $self->{menuInputProcessor} = $menuInputProcessor;
}


sub getMenuInputProcessor {
    my ($self) = @_;
    return $self->SUPER::getMenuInputProcessor(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getMenuInputProcessor');
        return $self->{menuInputProcessor};
}


sub getMenuForm {
    my ($self) = @_;
    return $self->SUPER::getMenuForm(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getMenuForm');
        return $self->{menuForm};
}


sub setMenuForm {
    my ($self, $menuForm) = @_;
    return $self->SUPER::setMenuForm(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::graphics::form::ScrollSelectionForm'))) && __PACKAGE__->can('SUPER::setMenuForm');
        $self->{menuForm} = $menuForm;
}


sub isInitialized {
    my ($self) = @_;
    return $self->SUPER::isInitialized(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isInitialized');
        return $self->{initialized};
}


sub getOverlayPaintable {
    my ($self) = @_;
    return $self->SUPER::getOverlayPaintable(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getOverlayPaintable');
        return $self->{overlayPaintable};
}


sub setBasicGameDemoPaintable {
    my ($self, $basicGameDemoPaintable) = @_;
    return $self->SUPER::setBasicGameDemoPaintable(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::graphics::paint::StatePaintable'))) && __PACKAGE__->can('SUPER::setBasicGameDemoPaintable');
        $self->{basicGameDemoPaintable} = $basicGameDemoPaintable;
}


sub getBasicGameDemoPaintable {
    my ($self) = @_;
    return $self->SUPER::getBasicGameDemoPaintable(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getBasicGameDemoPaintable');
        return $self->{basicGameDemoPaintable};
}


sub setTempWait {
    my ($self, $tempWait) = @_;
    return $self->SUPER::setTempWait(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setTempWait');
        $self->{tempWait} = $tempWait;
}


sub getTempWait {
    my ($self) = @_;
    return $self->SUPER::getTempWait(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTempWait');
        return unpack('l', pack('L', ($self->{tempWait}) & 0xffffffff));
}


sub isSingleThread {
    my ($self) = @_;
    return $self->SUPER::isSingleThread(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isSingleThread');
        return 'org::allbinary::graphics::opengles::OpenGLFeatureUtil'->getInstance()->isAnyThreed() || ($org::allbinary::game::layer::SWTUtil::isSWT // java::lang::Object::jstatic('org::allbinary::game::layer::SWTUtil', 'isSWT'));
}


sub isRunningInAnotherThread {
    my ($self) = @_;
    return $self->SUPER::isRunningInAnotherThread(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isRunningInAnotherThread');
        my $features = 'org::allbinary::game::configuration::feature::Features'->getInstance();
        my $openGLFeatureFactory = 'org::allbinary::graphics::opengles::OpenGLFeatureFactory'->getInstance();
        if ($features->isDefault($openGLFeatureFactory->{OPENGL_AS_GAME_THREAD})) {
            return 1;
        } else {
            return $self->isRunning();
        }
}


sub getGameInitializationInterfaceFactoryInterface {
    my ($self) = @_;
    return $self->SUPER::getGameInitializationInterfaceFactoryInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getGameInitializationInterfaceFactoryInterface');
        return $self->{gameInitializationInterfaceFactoryInterface};
}


sub getType {
    my ($self) = @_;
    return $self->SUPER::getType(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getType');
        return unpack('l', pack('L', ($org::allbinary::game::displayable::canvas::DemoCanvas::TYPE) & 0xffffffff));
}


sub getTitle {
    my ($self) = @_;
    return $self->SUPER::getTitle(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTitle');
        return $self->SUPER::getTitle();
}


sub isPaused {
    my ($self) = @_;
    return $self->SUPER::isPaused(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isPaused');
        return $self->SUPER::isPaused();
}

use java::lang::Object ();
use javax::microedition::lcdui::Command ();
use javax::microedition::lcdui::CommandListener ();
use javax::microedition::lcdui::Graphics ();
use javax::microedition::lcdui::Item ();
use org::allbinary::J2MEUtil ();
use org::allbinary::animation::Animation ();
use org::allbinary::animation::IndexedAnimationBehavior ();
use org::allbinary::animation::special::SpecialAnimation ();
use org::allbinary::business::advertisement::GameAdStateFactory ();
use org::allbinary::canvas::BaseGameStatistics ();
use org::allbinary::canvas::CustomGameMenuUtil ();
use org::allbinary::canvas::FullScreenUtil ();
use org::allbinary::canvas::GameStatisticsFactory ();
use org::allbinary::canvas::RunnableCanvas ();
use org::allbinary::game::GameAdState ();
use org::allbinary::game::GameInfo ();
use org::allbinary::game::commands::GameCommandsFactory ();
use org::allbinary::game::configuration::event::ChangedGameFeatureListener ();
use org::allbinary::game::configuration::feature::Features ();
use org::allbinary::game::configuration::feature::GameFeatureFactory ();
use org::allbinary::game::configuration::feature::InputFeatureFactory ();
use org::allbinary::game::configuration::feature::MainFeatureFactory ();
use org::allbinary::game::init::BasicBuildGameInitializerFactory ();
use org::allbinary::game::init::GameInitializationUtil ();
use org::allbinary::game::input::GameInputStrings ();
use org::allbinary::game::input::GameKey ();
use org::allbinary::game::input::GameKeyFactory ();
use org::allbinary::game::input::PlatformInputMappingFactory ();
use org::allbinary::game::input::event::DownGameKeyEventHandler ();
use org::allbinary::game::input::event::GameKeyEvent ();
use org::allbinary::game::input::event::GameKeyEventFactory ();
use org::allbinary::game::input::event::GameKeyEventHandler ();
use org::allbinary::game::input::event::UpGameKeyEventHandler ();
use org::allbinary::game::input::mapping::InputToGameKeyMapping ();
use org::allbinary::game::layer::AllBinaryGameLayerManager ();
use org::allbinary::game::layer::SWTUtil ();
use org::allbinary::game::midlet::DemoGameMidlet ();
use org::allbinary::game::score::HighScoreCommands ();
use org::allbinary::game::score::HighScores ();
use org::allbinary::game::score::HighScoresFactoryInterface ();
use org::allbinary::game::score::HighScoresHelper ();
use org::allbinary::game::score::HighScoresHelperBase ();
use org::allbinary::game::score::HighScoresPaintable ();
use org::allbinary::game::score::NullHighScoresSingletonFactory ();
use org::allbinary::game::state::GameState ();
use org::allbinary::game::state::GameStateFactory ();
use org::allbinary::graphics::Rectangle ();
use org::allbinary::graphics::ResizableListenerHandler ();
use org::allbinary::graphics::canvas::transition::progress::ProgressCanvas ();
use org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory ();
use org::allbinary::graphics::color::BasicColor ();
use org::allbinary::graphics::color::BasicColorFactory ();
use org::allbinary::graphics::displayable::command::MyCommandsFactory ();
use org::allbinary::graphics::displayable::event::DisplayChangeEvent ();
use org::allbinary::graphics::displayable::event::DisplayChangeEventHandler ();
use org::allbinary::graphics::displayable::event::DisplayChangeEventListener ();
use org::allbinary::graphics::displayable::screen::FullScreenPaintableFactory ();
use org::allbinary::graphics::form::CommandCurrentSelectionFormFactory ();
use org::allbinary::graphics::form::FormType ();
use org::allbinary::graphics::form::FormTypeFactory ();
use org::allbinary::graphics::form::ScrollSelectionForm ();
use org::allbinary::graphics::form::ScrollSelectionFormNoneFactory ();
use org::allbinary::graphics::form::item::CommandTextItemArrayFactory ();
use org::allbinary::graphics::form::item::ABCustomItem ();
use org::allbinary::graphics::opengles::CurrentDisplayableFactory ();
use org::allbinary::graphics::opengles::OpenGLFeatureFactory ();
use org::allbinary::graphics::opengles::OpenGLFeatureUtil ();
use org::allbinary::graphics::opengles::OpenGLThreadUtil ();
use org::allbinary::graphics::paint::InitUpdatePaintable ();
use org::allbinary::graphics::paint::NullPaintable ();
use org::allbinary::graphics::paint::Paintable ();
use org::allbinary::graphics::paint::PaintableInterface ();
use org::allbinary::graphics::paint::StatePaintable ();
use org::allbinary::graphics::paint::StatePaintableFactory ();
use org::allbinary::input::motion::gesture::observer::BasicMotionGesturesHandler ();
use org::allbinary::logic::communication::log::ForcedLogUtil ();
use org::allbinary::logic::communication::log::PreLogUtil ();
use org::allbinary::logic::math::SmallIntegerSingletonFactory ();
use org::allbinary::logic::string::StringMaker ();
use org::allbinary::logic::string::StringUtil ();
use org::allbinary::logic::system::os::OperatingSystemFactory ();
use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
use org::allbinary::logic::system::security::licensing::InApplicationPurchaseFactory ();
use org::allbinary::logic::system::security::licensing::LockableFeature ();
use org::allbinary::logic::system::security::licensing::LockableFeatureFactory ();
use org::allbinary::logic::util::event::AllBinaryEventObject ();
use org::allbinary::logic::util::event::EventStrings ();
use org::allbinary::media::audio::AllBinaryMediaManager ();
use org::allbinary::media::audio::EarlySoundsFactory ();
use org::allbinary::media::audio::PrimaryPlayerQueueFactory ();
use org::allbinary::media::audio::SecondaryPlayerQueueFactory ();
use org::allbinary::string::CommonSeps ();
use org::allbinary::thread::NullThread ();
use org::allbinary::thread::ThreadFactoryUtil ();
use org::allbinary::thread::ThreadUtil ();
use org::allbinary::time::TimeDelayHelper ();
use org::allbinary::util::ABHashtable ();
use org::allbinary::util::BasicArrayList ();
use org::allbinary::util::BasicArrayListD ();
use org::allbinary::game::displayable::canvas::GameCanvasRunnableInterface ();
use org::allbinary::game::displayable::canvas::MenuListener ();
use org::allbinary::game::displayable::canvas::DemoPaintableInterface ();
use org::allbinary::game::displayable::canvas::FormUtil ();
use org::allbinary::game::displayable::canvas::NullGameCanvas ();
use org::allbinary::game::displayable::canvas::NoMenuInputProcessor ();
use org::allbinary::game::displayable::canvas::NullWaitGameRunnable ();
use org::allbinary::game::displayable::canvas::DemoGameStartupRunnable ();
use org::allbinary::game::displayable::canvas::GameInputMappingCanvas ();
use org::allbinary::game::displayable::canvas::DemoLimitedCommandTextItemArrayFactory ();
use org::allbinary::game::displayable::canvas::CommandFormInputProcessor ();
use org::allbinary::game::displayable::canvas::DemoCanvasProgressUtil ();
use org::allbinary::game::displayable::canvas::DemoGameRunnable ();

1;

