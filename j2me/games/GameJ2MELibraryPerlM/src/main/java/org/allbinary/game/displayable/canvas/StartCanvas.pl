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

package org::allbinary::game::displayable::canvas::StartCanvas;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::canvas::RunnableCanvas','org::allbinary::game::displayable::canvas::GameCanvasRunnableInterface','org::allbinary::game::displayable::canvas::MenuListener','org::allbinary::graphics::displayable::event::DisplayChangeEventListener';

our $id = 0;
our $BOT_GAME_STATS = "Bot Game Statistics: ";

sub _init_fields {
    my ($self) = @_;
    $self->{basicColorFactory} = ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance();
    $self->{features} = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::Features'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::Features'))->getInstance();
    $self->{openGLFeatureFactory} = ($java::lang::Object::jloaded{'org::allbinary::graphics::opengles::OpenGLFeatureFactory'} // java::lang::Object::jload('org::allbinary::graphics::opengles::OpenGLFeatureFactory'))->getInstance();
    $self->{myCommandsFactory} = ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::command::MyCommandsFactory'} // java::lang::Object::jload('org::allbinary::graphics::displayable::command::MyCommandsFactory'))->getInstance();
    $self->{gameAdStateFactory} = ($java::lang::Object::jloaded{'org::allbinary::business::advertisement::GameAdStateFactory'} // java::lang::Object::jload('org::allbinary::business::advertisement::GameAdStateFactory'))->getInstance();
    $self->{gameStateFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::state::GameStateFactory'} // java::lang::Object::jload('org::allbinary::game::state::GameStateFactory'))->getInstance();
    $self->{gameInputStrings} = ($java::lang::Object::jloaded{'org::allbinary::game::input::GameInputStrings'} // java::lang::Object::jload('org::allbinary::game::input::GameInputStrings'))->getInstance();
    $self->{formUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::displayable::canvas::FormUtil'} // java::lang::Object::jload('org::allbinary::game::displayable::canvas::FormUtil'))->getInstance();
    $self->{basicGameDemoPaintable} = ($java::lang::Object::jloaded{'org::allbinary::graphics::paint::StatePaintableFactory'} // java::lang::Object::jload('org::allbinary::graphics::paint::StatePaintableFactory'))->getInstance();
    $self->{specialAnimationInterface} = ($java::lang::Object::jloaded{'org::allbinary::animation::special::SpecialAnimation'} // java::lang::Object::jload('org::allbinary::animation::special::SpecialAnimation'))->getInstance();
    $self->{paintedSpecialAnimationInterface} = ($java::lang::Object::jloaded{'org::allbinary::animation::special::SpecialAnimation'} // java::lang::Object::jload('org::allbinary::animation::special::SpecialAnimation'))->getInstance();
    $self->{fullScreenUtil} = ($java::lang::Object::jloaded{'org::allbinary::canvas::FullScreenUtil'} // java::lang::Object::jload('org::allbinary::canvas::FullScreenUtil'))->getInstance();
    $self->{highScoresHelper} = ($java::lang::Object::jloaded{'org::allbinary::game::score::HighScoresHelper'} // java::lang::Object::jload('org::allbinary::game::score::HighScoresHelper'))->new();
    $self->{realHighScoresPaintable} = ($java::lang::Object::jloaded{'org::allbinary::game::score::HighScoresPaintable'} // java::lang::Object::jload('org::allbinary::game::score::HighScoresPaintable'))->new();
    $self->{highScoresPaintable} = ($java::lang::Object::jloaded{'org::allbinary::graphics::paint::NullPaintable'} // java::lang::Object::jload('org::allbinary::graphics::paint::NullPaintable'))->getInstance();
    $self->{state} = 0;
    $self->{timeDelayHelper} = ($java::lang::Object::jloaded{'org::allbinary::time::TimeDelayHelper'} // java::lang::Object::jload('org::allbinary::time::TimeDelayHelper'))->new(6000);
    $self->{highScoresFactoryInterface} = undef unless exists $self->{highScoresFactoryInterface};
    $self->{menuInputProcessor} = ($java::lang::Object::jloaded{'org::allbinary::game::displayable::canvas::NoMenuInputProcessor'} // java::lang::Object::jload('org::allbinary::game::displayable::canvas::NoMenuInputProcessor'))->getInstance();
    $self->{menuForm} = ($java::lang::Object::jloaded{'org::allbinary::graphics::form::ScrollSelectionForm'} // java::lang::Object::jload('org::allbinary::graphics::form::ScrollSelectionForm'))->getNullScrollSelectionForm();
    $self->{gameInitializationInterfaceFactoryInterface} = undef unless exists $self->{gameInitializationInterfaceFactoryInterface};
    $self->{initialized} = 0 unless exists $self->{initialized};
    $self->{defaultPaintableInterface} = ($java::lang::Object::jloaded{'org::allbinary::graphics::paint::NullPaintable'} // java::lang::Object::jload('org::allbinary::graphics::paint::NullPaintable'))->getInstance();
    $self->{paintableInterface} = ($java::lang::Object::jloaded{'org::allbinary::graphics::paint::NullPaintable'} // java::lang::Object::jload('org::allbinary::graphics::paint::NullPaintable'))->getInstance();
    $self->{overlayPaintable} = undef unless exists $self->{overlayPaintable};
    $self->{tempWait} = ($java::lang::Object::jloaded{'org::allbinary::game::displayable::canvas::NullWaitGameRunnable'} // java::lang::Object::jload('org::allbinary::game::displayable::canvas::NullWaitGameRunnable'))->getInstance()->{WAIT};
    $self->{inputToGameKeyMapping} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PlatformInputMappingFactory'} // java::lang::Object::jload('org::allbinary::game::input::PlatformInputMappingFactory'))->getInstance()->getPersistentInputMappingInstance()->getInputMapping();
    $self->{gameRunnable} = ($java::lang::Object::jloaded{'org::allbinary::game::displayable::canvas::NullWaitGameRunnable'} // java::lang::Object::jload('org::allbinary::game::displayable::canvas::NullWaitGameRunnable'))->getInstance();
    $self->{progressPaintable} = ($java::lang::Object::jloaded{'org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'} // java::lang::Object::jload('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'))->getLazyInstance();
    $self->{isSingleKeyRepeatableProcessing} = $self->{features}->isFeature(($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::InputFeatureFactory'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::InputFeatureFactory'))->getInstance()->{SINGLE_KEY_REPEAT_PRESS});
    $self->{NONE} = ($java::lang::Object::jloaded{'org::allbinary::game::input::GameKeyFactory'} // java::lang::Object::jload('org::allbinary::game::input::GameKeyFactory'))->getInstance()->{NONE};
    $self->{gameKeyEventFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::input::event::GameKeyEventFactory'} // java::lang::Object::jload('org::allbinary::game::input::event::GameKeyEventFactory'))->getInstance();
    $self->{SET_STATE} = "setState";
    $self->{baseGameStatistics} = ($java::lang::Object::jloaded{'org::allbinary::canvas::GameStatisticsFactory'} // java::lang::Object::jload('org::allbinary::canvas::GameStatisticsFactory'))->getInstance();
}


sub new {
    my ($class, $abeClientInformation, $commandListener, $highScoresFactoryInterface, $paintable, $overlayPaintable, $gameInitializationInterfaceFactoryInterface, $isContinue) = @_;
    @{$java::lang::Object::jpre{$class}}{'state', 'initialized', 'tempWait', 'isSingleKeyRepeatableProcessing'} = (0, 0, 0, 0); my $self = $class->SUPER::new($commandListener, ($java::lang::Object::jloaded{'org::allbinary::graphics::opengles::CurrentDisplayableFactory'} // java::lang::Object::jload('org::allbinary::graphics::opengles::CurrentDisplayableFactory'))->getInstance()->{DEFAULT_CHILD_NAME_LIST}, 1);
    _init_fields($self);
        # super(...) made $self above
        $self->setWait(($java::lang::Object::jloaded{'org::allbinary::game::displayable::canvas::NullWaitGameRunnable'} // java::lang::Object::jload('org::allbinary::game::displayable::canvas::NullWaitGameRunnable'))->getInstance()->{WAIT});
        $self->{gameInitializationInterfaceFactoryInterface} = $gameInitializationInterfaceFactoryInterface;
        ($java::lang::Object::jloaded{'org::allbinary::game::init::GameInitializationUtil'} // java::lang::Object::jload('org::allbinary::game::init::GameInitializationUtil'))->getInstance()->initDemo($abeClientInformation, $self, $gameInitializationInterfaceFactoryInterface);
        ($java::lang::Object::jloaded{'org::allbinary::graphics::ResizableListenerHandler'} // java::lang::Object::jload('org::allbinary::graphics::ResizableListenerHandler'))->getInstance()->fireEvent(0);
        $self->{overlayPaintable} = $overlayPaintable;
        $self->{highScoresFactoryInterface} = $highScoresFactoryInterface;
        $self->setDefaultPaintableInterface($paintable);
        $self->setPaintableInterface($self->getDefaultPaintableInterface());
        if ($isContinue) {
            $self->addCommand(($java::lang::Object::jloaded{'org::allbinary::game::commands::GameCommandsFactory'} // java::lang::Object::jload('org::allbinary::game::commands::GameCommandsFactory'))->getInstance()->{CONTINUE_COMMAND});
        }
        if (($java::lang::Object::jloaded{'org::allbinary::game::configuration::event::ChangedGameFeatureListener'} // java::lang::Object::jload('org::allbinary::game::configuration::event::ChangedGameFeatureListener'))->getInstance()->isChangedFeature(($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::GameFeatureFactory'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::GameFeatureFactory'))->getInstance()->{SOUND})) {
            $self->mediaInit();
        }
        ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::event::DisplayChangeEventHandler'} // java::lang::Object::jload('org::allbinary::graphics::displayable::event::DisplayChangeEventHandler'))->getInstance()->addListenerInterface($self);
    return $self;
}


sub onEvent {
    my ($self, $eventObject) = @_;
    return $self->SUPER::onEvent(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::util::event::AllBinaryEventObject'))) && __PACKAGE__->can('SUPER::onEvent');
        ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::ForcedLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::ForcedLogUtil'))->log(($java::lang::Object::jloaded{'org::allbinary::logic::util::event::EventStrings'} // java::lang::Object::jload('org::allbinary::logic::util::event::EventStrings'))->getInstance()->{PERFORMANCE_MESSAGE}, $self);
}


sub onDisplayChangeEvent {
    my ($self, $displayChangeEvent) = @_;
    return $self->SUPER::onDisplayChangeEvent(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::graphics::displayable::event::DisplayChangeEvent'))) && __PACKAGE__->can('SUPER::onDisplayChangeEvent');
        try {
            my $scrollSelectionForm = $self->getMenuForm();
            if (defined($scrollSelectionForm)) {
                my $formType = ($java::lang::Object::jloaded{'org::allbinary::graphics::form::FormTypeFactory'} // java::lang::Object::jload('org::allbinary::graphics::form::FormTypeFactory'))->getInstance()->getFormType();
                my $rectangle = $self->{formUtil}->createFormRectangle();
                $scrollSelectionForm->init($rectangle, $formType);
            }
            $self->{overlayPaintable}->init();
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{canvasStrings}->{ON_DISPLAY_CHANGE_EVENT}, $e);
            } else { die $jexception; }}
}


sub getCustomCommands {
    my ($self) = @_;
    return $self->SUPER::getCustomCommands(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getCustomCommands');
        my $gameCommandsFactory = ($java::lang::Object::jloaded{'org::allbinary::game::commands::GameCommandsFactory'} // java::lang::Object::jload('org::allbinary::game::commands::GameCommandsFactory'))->getInstance();
        if (($java::lang::Object::jloaded{'org::allbinary::J2MEUtil'} // java::lang::Object::jload('org::allbinary::J2MEUtil'))->isHTML()) {
            my $commandArray = [$gameCommandsFactory->{START_COMMAND}, ($java::lang::Object::jloaded{'org::allbinary::game::score::HighScoreCommands'} // java::lang::Object::jload('org::allbinary::game::score::HighScoreCommands'))->getInstance()->{DISPLAY}, ($org::allbinary::game::displayable::canvas::GameInputMappingCanvas::DISPLAY // java::lang::Object::jstatic('org::allbinary::game::displayable::canvas::GameInputMappingCanvas', 'DISPLAY')), $gameCommandsFactory->{DISPLAY_ABOUT}];
            return $commandArray;
        } else {
            my $commandList = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
            $commandList->add($gameCommandsFactory->{START_COMMAND});
            my $inApplicationPurchaseFactory = ($java::lang::Object::jloaded{'org::allbinary::logic::system::security::licensing::InApplicationPurchaseFactory'} // java::lang::Object::jload('org::allbinary::logic::system::security::licensing::InApplicationPurchaseFactory'))->getInstance();
            if ($inApplicationPurchaseFactory->isEnabled()) {
                my $list = ($java::lang::Object::jloaded{'org::allbinary::logic::system::security::licensing::LockableFeatureFactory'} // java::lang::Object::jload('org::allbinary::logic::system::security::licensing::LockableFeatureFactory'))->getInstance()->getList();
                if ($list->size() > 0 && !($inApplicationPurchaseFactory->isPurchased($list->get(0)))) {
                    $commandList->add($gameCommandsFactory->{BUY_COMMAND});
                }
            }
            $commandList->add(($java::lang::Object::jloaded{'org::allbinary::game::score::HighScoreCommands'} // java::lang::Object::jload('org::allbinary::game::score::HighScoreCommands'))->getInstance()->{DISPLAY});
            try {
                my $isOverScan = ($java::lang::Object::jloaded{'org::allbinary::logic::system::os::OperatingSystemFactory'} // java::lang::Object::jload('org::allbinary::logic::system::os::OperatingSystemFactory'))->getInstance()->getOperatingSystemInstance()->isOverScan();
                if (($org::allbinary::game::layer::SWTUtil::isSWT // java::lang::Object::jstatic('org::allbinary::game::layer::SWTUtil', 'isSWT'))) {
                    $commandList->add(($org::allbinary::game::displayable::canvas::GameInputMappingCanvas::DISPLAY // java::lang::Object::jstatic('org::allbinary::game::displayable::canvas::GameInputMappingCanvas', 'DISPLAY')));
                } elsif (!($isOverScan)) {
                    $commandList->add($gameCommandsFactory->{DISPLAY_OPTIONS});
                    $commandList->add($gameCommandsFactory->{DISPLAY_LOAD_FORM});
                    $commandList->add(($org::allbinary::game::displayable::canvas::GameInputMappingCanvas::DISPLAY // java::lang::Object::jstatic('org::allbinary::game::displayable::canvas::GameInputMappingCanvas', 'DISPLAY')));
                }
            } catch ($jexception) {
                $jexception = java::lang::Throwable::jwrap($jexception);
                if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
                } else { die $jexception; }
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
        ($java::lang::Object::jloaded{'org::allbinary::canvas::CustomGameMenuUtil'} // java::lang::Object::jload('org::allbinary::canvas::CustomGameMenuUtil'))->add($self);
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
        ($java::lang::Object::jloaded{'org::allbinary::media::audio::AllBinaryMediaManager'} // java::lang::Object::jload('org::allbinary::media::audio::AllBinaryMediaManager'))->init(($java::lang::Object::jloaded{'org::allbinary::media::audio::EarlySoundsFactory'} // java::lang::Object::jload('org::allbinary::media::audio::EarlySoundsFactory'))->getInstance());
}


sub itemStateChanged {
    my ($self, $item) = @_;
    return $self->SUPER::itemStateChanged(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::itemStateChanged');
        ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::ForcedLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::ForcedLogUtil'))->log($self->{commonStrings}->{NOT_IMPLEMENTED}, $self);
}


# throws Exception
sub initMenu {
    my ($self) = @_;
    return $self->SUPER::initMenu(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::initMenu');
        $self->close();
        $self->open();
}


sub open {
    my ($self) = @_;
    return $self->SUPER::open(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::open');
        ($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::observer::BasicMotionGesturesHandler'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::observer::BasicMotionGesturesHandler'))->getInstance()->addListenerInterface($self->getMenuInputProcessor());
        ($java::lang::Object::jloaded{'org::allbinary::game::input::event::GameKeyEventHandler'} // java::lang::Object::jload('org::allbinary::game::input::event::GameKeyEventHandler'))->getInstance()->addListener($self->getMenuInputProcessor());
}


sub close {
    my ($self) = @_;
    return $self->SUPER::close(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::close');
        ($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::observer::BasicMotionGesturesHandler'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::observer::BasicMotionGesturesHandler'))->getInstance()->removeListener($self->getMenuInputProcessor());
        ($java::lang::Object::jloaded{'org::allbinary::game::input::event::GameKeyEventHandler'} // java::lang::Object::jload('org::allbinary::game::input::event::GameKeyEventHandler'))->getInstance()->removeListener($self->getMenuInputProcessor());
}


sub getSourceId {
    my ($self) = @_;
    return $self->SUPER::getSourceId(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getSourceId');
        return (((($org::allbinary::game::displayable::canvas::StartCanvas::id) & 4294967295) ^ 2147483648) - 2147483648);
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
                ($java::lang::Object::jloaded{'org::allbinary::game::input::event::DownGameKeyEventHandler'} // java::lang::Object::jload('org::allbinary::game::input::event::DownGameKeyEventHandler'))->getInstance()->fireEvent($gameKeyEvent);
            } else {
                $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($self->{gameInputStrings}->{NO_KEY})->appendint($keyCode)), $self, $self->{gameInputStrings}->{ADD_KEY_EVENT});
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put("Key Event Error", $self, $self->{gameInputStrings}->{ADD_KEY_EVENT}, $e);
            } else { die $jexception; }}
}


sub removeGameKeyEvent {
    my ($self, $keyCode, $repeated) = @_;
    return $self->SUPER::removeGameKeyEvent(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::removeGameKeyEvent');
        try {
            my $gameKey = $self->{inputToGameKeyMapping}->getInstanceForCanvas($self, $keyCode);
            if (!java::lang::Object::jsame($gameKey, $self->{NONE})
            ) {
                my $gameKeyEvent = $self->{gameKeyEventFactory}->getInstanceForInput($self, $gameKey);
                ($java::lang::Object::jloaded{'org::allbinary::game::input::event::UpGameKeyEventHandler'} // java::lang::Object::jload('org::allbinary::game::input::event::UpGameKeyEventHandler'))->getInstance()->fireEvent($gameKeyEvent);
            } else {
                $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($self->{gameInputStrings}->{NO_KEY})->appendint($keyCode)), $self, $self->{gameInputStrings}->{REMOVE_KEY_EVENT});
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put("Key Event Error", $self, $self->{gameInputStrings}->{REMOVE_KEY_EVENT}, $e);
            } else { die $jexception; }}
}


sub pause {
    my ($self) = @_;
    return $self->SUPER::pause(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::pause');
        $self->close();
        $self->setPaused(1);
}


sub unPause {
    my ($self) = @_;
    return $self->SUPER::unPause(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::unPause');
        $self->open();
        $self->setPaused(0);
}


sub isPausable {
    my ($self) = @_;
    return $self->SUPER::isPausable(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isPausable');
        if (java::lang::Object::jsame(($java::lang::Object::jloaded{'org::allbinary::graphics::opengles::CurrentDisplayableFactory'} // java::lang::Object::jload('org::allbinary::graphics::opengles::CurrentDisplayableFactory'))->getInstance()->getUsedRunnable(), ($java::lang::Object::jloaded{'org::allbinary::game::displayable::canvas::NullWaitGameRunnable'} // java::lang::Object::jload('org::allbinary::game::displayable::canvas::NullWaitGameRunnable'))->getInstance())
            ) {
            return 1;
        } else {
            return 0;
        }
}


sub isGameOver {
    my ($self) = @_;
    return $self->SUPER::isGameOver(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isGameOver');
        $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($self->{commonStrings}->{NOT_IMPLEMENTED})->append(" since not a game")), $self, "isGameOver");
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
        my $newState = (((($self->{state} + 1) & 4294967295) ^ 2147483648) - 2147483648);
        if ($newState > 2) {
            $newState = 0;
        } elsif ($newState == 2) {
            if (!($self->{highScoresHelper}->isAnyHighScores())) {
                $newState = 0;
            } else {
                my $highScores = $self->{highScoresHelper}->getNextHighScores();
                if (java::lang::Object::jsame($highScores, ($java::lang::Object::jloaded{'org::allbinary::game::score::NullHighScoresSingletonFactory'} // java::lang::Object::jload('org::allbinary::game::score::NullHighScoresSingletonFactory'))->getInstance())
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
        ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put(("" . (($java::lang::Object::jloaded{'org::allbinary::logic::math::SmallIntegerSingletonFactory'} // java::lang::Object::jload('org::allbinary::logic::math::SmallIntegerSingletonFactory'))->getInstance()->createInstance($self->{state}))), $self, $self->{SET_STATE});
        $self->getBasicGameDemoPaintable()->setState($self->{state});
        if ($self->{state} == 0) {
            $self->{highScoresPaintable} = ($java::lang::Object::jloaded{'org::allbinary::graphics::paint::NullPaintable'} // java::lang::Object::jload('org::allbinary::graphics::paint::NullPaintable'))->getInstance();
            $self->{paintedSpecialAnimationInterface} = $self->getSpecialAnimationInterface();
            $self->getSpecialAnimationInterface()->reset();
        } elsif ($self->{state} == 1) {
            $self->{paintedSpecialAnimationInterface} = ($java::lang::Object::jloaded{'org::allbinary::animation::special::SpecialAnimation'} // java::lang::Object::jload('org::allbinary::animation::special::SpecialAnimation'))->getInstance();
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
        die java::lang::Throwable::jnew('java::lang::Exception', $self->{commonStrings}->{NOT_IMPLEMENTED});
}


# throws Exception
sub createGameLayerManager {
    my ($self, $randomValue) = @_;
    return $self->SUPER::createGameLayerManager(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::createGameLayerManager');
        die java::lang::Throwable::jnew('java::lang::Exception', $self->{commonStrings}->{NOT_IMPLEMENTED});
}


# throws Exception
sub createRunnable {
    my ($self, $randomLevel) = @_;
    return $self->SUPER::createRunnable(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::createRunnable');
        die java::lang::Throwable::jnew('java::lang::Exception', $self->{commonStrings}->{NOT_IMPLEMENTED});
}


# throws Exception
sub createCanvas {
    my ($self) = @_;
    return $self->SUPER::createCanvas(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::createCanvas');
        $self->{highScoresPaintable} = ($java::lang::Object::jloaded{'org::allbinary::graphics::paint::NullPaintable'} // java::lang::Object::jload('org::allbinary::graphics::paint::NullPaintable'))->getInstance();
        my $randomLevel = $self->getNextRandom();
}


# throws Exception
sub start {
    my ($self) = @_;
    return $self->SUPER::start(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::start');
}


sub preDemoProcess {
    my ($self) = @_;
    return $self->SUPER::preDemoProcess(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::preDemoProcess');
        $self->{overlayPaintable}->update();
}


# throws Exception
sub process {
    my ($self) = @_;
    return $self->SUPER::process(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::process');
        $self->getMenuInputProcessor()->processInputList();
        $self->preDemoProcess();
        if ($self->{state} == 0) {
            my $indexedAnimationBehavior = $self->getSpecialAnimationInterface()->getAnimationBehavior();
            if ($indexedAnimationBehavior->{loopIndex} < 1) {
                $self->{timeDelayHelper}->setStartTimeTNT();
            }
            my $demoGameMidlet = $self->getCustomCommandListener();
        }
}


# throws Exception
sub startDemoGame {
    my ($self) = @_;
    return $self->SUPER::startDemoGame(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::startDemoGame');
}


# throws Exception
sub processGame {
    my ($self) = @_;
    return $self->SUPER::processGame(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::processGame');
        $self->{gameRunnable}->run();
        $self->{specialAnimationInterface}->nextFrame();
        $self->process();
}


sub run {
    my ($self) = @_;
    return $self->SUPER::run(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::run');
        $self->{logUtil}->putF($self->{commonStrings}->{START_RUNNABLE}, $self, $self->{commonStrings}->{RUN});
        try {
            my $progressCanvas = ($java::lang::Object::jloaded{'org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'} // java::lang::Object::jload('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'))->getInstance();
            $progressCanvas->addNormalPortion(50, "Demo Thread");
            $self->setCurrentThread();
            $self->setRunning(1);
            if ($self->{features}->isFeature(($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::MainFeatureFactory'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::MainFeatureFactory'))->getInstance()->{LOAD_ONDEMAND})) {
                $progressCanvas->end();
            } else {
                $progressCanvas->addNormalPortion(50, "Demo Thread Running");
            }
            $self->{fullScreenUtil}->initOnRun($self, $self->getCustomCommandListener());
            $self->initMenu();
            $self->initPostPaint();
            $self->updateDemoState();
            if ($self->{features}->isDefault($self->{openGLFeatureFactory}->{OPENGL_AS_GAME_THREAD})) {
                ($java::lang::Object::jloaded{'org::allbinary::graphics::opengles::OpenGLThreadUtil'} // java::lang::Object::jload('org::allbinary::graphics::opengles::OpenGLThreadUtil'))->getInstance()->onResume();
            }
            if ($self->{features}->isDefault($self->{openGLFeatureFactory}->{OPENGL_AS_GAME_THREAD}) || ($java::lang::Object::jloaded{'org::allbinary::J2MEUtil'} // java::lang::Object::jload('org::allbinary::J2MEUtil'))->isHTML()) {
            } else {
                while ($self->isRunning()) {
                    $self->{loopTimeHelper}->setStartTimeTNT();
                    $self->processGame();
                    $self->processLoopSleep();
                }
                $self->end();
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{RUN}, $e);
            } else { die $jexception; }}
        $self->{logUtil}->putF($self->{commonStrings}->{END_RUNNABLE}, $self, $self->{commonStrings}->{RUN});
}


sub setRunning {
    my ($self, $running) = @_;
    return $self->SUPER::setRunning(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setRunning');
        $self->SUPER::setRunning($running);
        try {
            if (($self->{features}->isDefault($self->{openGLFeatureFactory}->{OPENGL}) || ($java::lang::Object::jloaded{'org::allbinary::J2MEUtil'} // java::lang::Object::jload('org::allbinary::J2MEUtil'))->isHTML()) && !($running)) {
                my $currentDisplayableFactory = ($java::lang::Object::jloaded{'org::allbinary::graphics::opengles::CurrentDisplayableFactory'} // java::lang::Object::jload('org::allbinary::graphics::opengles::CurrentDisplayableFactory'))->getInstance();
                $currentDisplayableFactory->clearRunnable();
                $self->end();
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{SET_RUNNING}, $e);
            } else { die $jexception; }}
}


# throws Exception
sub end {
    my ($self) = @_;
    return $self->SUPER::end(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::end');
        my $progressCanvas = ($java::lang::Object::jloaded{'org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'} // java::lang::Object::jload('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'))->getInstance();
        $self->{baseGameStatistics}->add(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($org::allbinary::game::displayable::canvas::StartCanvas::BOT_GAME_STATS)->append(java::lang::Object::jstring($self->{baseGameStatistics}))->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{NEW_LINE})));
        $self->{baseGameStatistics}->init();
        if ($self->{features}->isFeature(($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::MainFeatureFactory'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::MainFeatureFactory'))->getInstance()->{LOAD_ONDEMAND})) {
            $progressCanvas->start();
        }
        $self->{logUtil}->putF("Demo End", $self, $self->{commonStrings}->{RUN});
        $self->close();
        ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::event::DisplayChangeEventHandler'} // java::lang::Object::jload('org::allbinary::graphics::displayable::event::DisplayChangeEventHandler'))->getInstance()->removeListener($self);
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


sub getState {
    my ($self) = @_;
    return $self->SUPER::getState(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getState');
        return $self->{state};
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
        return $self->{tempWait};
}


sub isSingleThread {
    my ($self) = @_;
    return $self->SUPER::isSingleThread(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isSingleThread');
        return ($java::lang::Object::jloaded{'org::allbinary::graphics::opengles::OpenGLFeatureUtil'} // java::lang::Object::jload('org::allbinary::graphics::opengles::OpenGLFeatureUtil'))->getInstance()->isAnyThreed() || ($org::allbinary::game::layer::SWTUtil::isSWT // java::lang::Object::jstatic('org::allbinary::game::layer::SWTUtil', 'isSWT'));
}


sub isRunningInAnotherThread {
    my ($self) = @_;
    return $self->SUPER::isRunningInAnotherThread(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isRunningInAnotherThread');
        my $features = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::Features'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::Features'))->getInstance();
        my $openGLFeatureFactory = ($java::lang::Object::jloaded{'org::allbinary::graphics::opengles::OpenGLFeatureFactory'} // java::lang::Object::jload('org::allbinary::graphics::opengles::OpenGLFeatureFactory'))->getInstance();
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


sub getType {
    my ($self) = @_;
    return $self->SUPER::getType(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getType');
        return (((($self->SUPER::getType()) & 4294967295) ^ 2147483648) - 2147483648);
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Command ();
# lazy: use javax::microedition::lcdui::CommandListener ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use javax::microedition::lcdui::Item ();
# lazy: use org::allbinary::J2MEUtil ();
# lazy: use org::allbinary::animation::Animation ();
# lazy: use org::allbinary::animation::IndexedAnimationBehavior ();
# lazy: use org::allbinary::animation::special::SpecialAnimation ();
# lazy: use org::allbinary::business::advertisement::GameAdStateFactory ();
# lazy: use org::allbinary::canvas::BaseGameStatistics ();
# lazy: use org::allbinary::canvas::CustomGameMenuUtil ();
# lazy: use org::allbinary::canvas::FullScreenUtil ();
# lazy: use org::allbinary::canvas::GameStatisticsFactory ();
use org::allbinary::canvas::RunnableCanvas ();
# lazy: use org::allbinary::game::GameAdState ();
# lazy: use org::allbinary::game::commands::GameCommandsFactory ();
# lazy: use org::allbinary::game::configuration::event::ChangedGameFeatureListener ();
# lazy: use org::allbinary::game::configuration::feature::Features ();
# lazy: use org::allbinary::game::configuration::feature::GameFeatureFactory ();
# lazy: use org::allbinary::game::configuration::feature::InputFeatureFactory ();
# lazy: use org::allbinary::game::configuration::feature::MainFeatureFactory ();
# lazy: use org::allbinary::game::init::BasicBuildGameInitializerFactory ();
# lazy: use org::allbinary::game::init::GameInitializationUtil ();
# lazy: use org::allbinary::game::input::GameInputStrings ();
# lazy: use org::allbinary::game::input::GameKey ();
# lazy: use org::allbinary::game::input::GameKeyFactory ();
# lazy: use org::allbinary::game::input::PlatformInputMappingFactory ();
# lazy: use org::allbinary::game::input::event::DownGameKeyEventHandler ();
# lazy: use org::allbinary::game::input::event::GameKeyEvent ();
# lazy: use org::allbinary::game::input::event::GameKeyEventFactory ();
# lazy: use org::allbinary::game::input::event::GameKeyEventHandler ();
# lazy: use org::allbinary::game::input::event::UpGameKeyEventHandler ();
# lazy: use org::allbinary::game::input::mapping::InputToGameKeyMapping ();
# lazy: use org::allbinary::game::layer::AllBinaryGameLayerManager ();
use org::allbinary::game::layer::SWTUtil ();
# lazy: use org::allbinary::game::midlet::DemoGameMidlet ();
# lazy: use org::allbinary::game::score::HighScoreCommands ();
# lazy: use org::allbinary::game::score::HighScores ();
# lazy: use org::allbinary::game::score::HighScoresFactoryInterface ();
# lazy: use org::allbinary::game::score::HighScoresHelper ();
# lazy: use org::allbinary::game::score::HighScoresPaintable ();
# lazy: use org::allbinary::game::score::NullHighScoresSingletonFactory ();
# lazy: use org::allbinary::game::state::GameState ();
# lazy: use org::allbinary::game::state::GameStateFactory ();
# lazy: use org::allbinary::graphics::Rectangle ();
# lazy: use org::allbinary::graphics::ResizableListenerHandler ();
# lazy: use org::allbinary::graphics::canvas::transition::progress::ProgressCanvas ();
# lazy: use org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory ();
# lazy: use org::allbinary::graphics::color::BasicColorFactory ();
# lazy: use org::allbinary::graphics::displayable::command::MyCommandsFactory ();
# lazy: use org::allbinary::graphics::displayable::event::DisplayChangeEvent ();
# lazy: use org::allbinary::graphics::displayable::event::DisplayChangeEventHandler ();
use org::allbinary::graphics::displayable::event::DisplayChangeEventListener ();
# lazy: use org::allbinary::graphics::form::FormType ();
# lazy: use org::allbinary::graphics::form::FormTypeFactory ();
# lazy: use org::allbinary::graphics::form::ScrollSelectionForm ();
# lazy: use org::allbinary::graphics::opengles::CurrentDisplayableFactory ();
# lazy: use org::allbinary::graphics::opengles::OpenGLFeatureFactory ();
# lazy: use org::allbinary::graphics::opengles::OpenGLFeatureUtil ();
# lazy: use org::allbinary::graphics::opengles::OpenGLThreadUtil ();
# lazy: use org::allbinary::graphics::paint::InitUpdatePaintable ();
# lazy: use org::allbinary::graphics::paint::NullPaintable ();
# lazy: use org::allbinary::graphics::paint::Paintable ();
# lazy: use org::allbinary::graphics::paint::PaintableInterface ();
# lazy: use org::allbinary::graphics::paint::StatePaintable ();
# lazy: use org::allbinary::graphics::paint::StatePaintableFactory ();
# lazy: use org::allbinary::input::motion::gesture::observer::BasicMotionGesturesHandler ();
# lazy: use org::allbinary::logic::communication::log::ForcedLogUtil ();
# lazy: use org::allbinary::logic::communication::log::PreLogUtil ();
# lazy: use org::allbinary::logic::math::SmallIntegerSingletonFactory ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::system::os::OperatingSystemFactory ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
# lazy: use org::allbinary::logic::system::security::licensing::InApplicationPurchaseFactory ();
# lazy: use org::allbinary::logic::system::security::licensing::LockableFeature ();
# lazy: use org::allbinary::logic::system::security::licensing::LockableFeatureFactory ();
# lazy: use org::allbinary::logic::util::event::AllBinaryEventObject ();
# lazy: use org::allbinary::logic::util::event::EventStrings ();
# lazy: use org::allbinary::media::audio::AllBinaryMediaManager ();
# lazy: use org::allbinary::media::audio::EarlySoundsFactory ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::time::TimeDelayHelper ();
# lazy: use org::allbinary::util::ABHashtable ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
use org::allbinary::game::displayable::canvas::GameCanvasRunnableInterface ();
use org::allbinary::game::displayable::canvas::MenuListener ();
# lazy: use org::allbinary::game::displayable::canvas::FormUtil ();
# lazy: use org::allbinary::game::displayable::canvas::NoMenuInputProcessor ();
# lazy: use org::allbinary::game::displayable::canvas::NullWaitGameRunnable ();
use org::allbinary::game::displayable::canvas::GameInputMappingCanvas ();

1;

