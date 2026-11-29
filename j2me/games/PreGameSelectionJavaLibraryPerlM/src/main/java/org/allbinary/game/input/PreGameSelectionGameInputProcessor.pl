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

package org::allbinary::game::input::PreGameSelectionGameInputProcessor;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::canvas::Processor','org::allbinary::game::input::GameInputProcessorInterface','org::allbinary::game::input::PlayerGameInputCompositeInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = 'org::allbinary::logic::communication::log::LogUtil'->getInstance();
    $self->{gameCanvas} = undef unless exists $self->{gameCanvas};
    $self->{preGameSelectorPaintable} = undef unless exists $self->{preGameSelectorPaintable};
    $self->{inputTimeHelper} = 'org::allbinary::time::TimeDelayHelper'->new(650);
    $self->{nextGameState} = undef unless exists $self->{nextGameState};
    $self->{playerGameInput} = undef unless exists $self->{playerGameInput};
    $self->{lockedIndex} = undef unless exists $self->{lockedIndex};
    $self->{abRunnable} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::input::PreGameSelectionRunnable'->new($self) };
}


sub new {
    my ($class, $gameCanvas, $preGameSelectorPaintable, $nextGameState, $lockedIndex) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{gameCanvas} = $gameCanvas;
        $self->{preGameSelectorPaintable} = $preGameSelectorPaintable;
        $self->{nextGameState} = $nextGameState;
        $self->{playerGameInput} = 'org::allbinary::game::input::GameInputProcessorComposite'->new("Pre Game Selection", $self);
        $self->{lockedIndex} = $lockedIndex;
    return $self;
}


# throws Exception
sub process {
    my ($self) = @_;
    return $self->SUPER::process(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::process');
        $self->getPlayerGameInput()->update();
}


# throws Exception
sub onInput {
    my ($self, $list) = @_;
    return $self->SUPER::onInput(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::util::BasicArrayList'))) && __PACKAGE__->can('SUPER::onInput');
        my $size = $list->size();
        for (my $index = 0; $index < $size; $index++) {
            my $anyType = $list->get($index);
            my $key = 'org::allbinary::game::input::event::GameKeyEventUtil'->getKey($anyType);
            if ($key == ($javax::microedition::lcdui::Canvas::LEFT // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'LEFT')) || $key == ($javax::microedition::lcdui::Canvas::RIGHT // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'RIGHT')) || $key == ($javax::microedition::lcdui::Canvas::UP // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'UP')) || $key == ($javax::microedition::lcdui::Canvas::DOWN // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'DOWN'))) {
                if ($self->{inputTimeHelper}->isTimeTNT()) {
                    'org::allbinary::media::audio::SecondaryPlayerQueueFactory'->getInstance()->add('org::allbinary::media::audio::SelectSound'->getInstance());
                    $self->getPreGameSelectorPaintable()->getPreGameSelectionForm()->processInputKey($key);
                    last;
                }
            } elsif ($key == ($javax::microedition::lcdui::Canvas::KEY_NUM0 // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'KEY_NUM0'))) {
                my $selectedIndex = $self->{preGameSelectorPaintable}->getPreGameSelectionForm()->getSelectedIndex();
                if ($selectedIndex < $self->{lockedIndex} || !('org::allbinary::logic::system::security::licensing::LockedUtil'->getInstance()->isLocked())) {
                    if (!($self->{abRunnable}->isRunning())) {
                        $self->{abRunnable}->setRunning(1);
                        'org::allbinary::thread::ThreadObjectUtil'->getInstance()->processThread($self->{abRunnable});
                    }
                    last;
                } else {
                    'org::allbinary::logic::system::security::licensing::LockedFeatureNotificationUtil'->getInstance()->fire();
                }
            }
        }
        $list->clear();
}


sub getPreGameSelectorPaintable {
    my ($self) = @_;
    return $self->SUPER::getPreGameSelectorPaintable(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getPreGameSelectorPaintable');
        return $self->{preGameSelectorPaintable};
}


# throws Exception
sub processInput {
    my ($self, $layerManager) = @_;
    return $self->SUPER::processInput(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayerManager'))) && __PACKAGE__->can('SUPER::processInput');
}


sub initInputProcessors {
    my ($self) = @_;
    return $self->SUPER::initInputProcessors(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::initInputProcessors');
}


sub getName {
    my ($self) = @_;
    return $self->SUPER::getName(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getName');
        return java::lang::Object::jstring($self);
}


sub getPlayerGameInput {
    my ($self) = @_;
    return $self->SUPER::getPlayerGameInput(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getPlayerGameInput');
        return $self->{playerGameInput};
}
{
    package org::allbinary::game::input::PreGameSelectionRunnable;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::thread::ABRunnable';
    

    sub _init_fields {
        my ($self) = @_;
        $self->{inputProcessor} = undef unless exists $self->{inputProcessor};
    }
    

    sub new {
        my ($class, $inputProcessor) = @_;
        my $self = $class->SUPER::new();
        $self->{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            $self->{inputProcessor} = $inputProcessor;
        return $self;
    }
    

    sub run {
        my ($self) = @_;
        return $self->SUPER::run(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::run');
            try {
                $self->setRunning(1);
                'org::allbinary::media::audio::SecondaryPlayerQueueFactory'->getInstance()->add('org::allbinary::media::audio::SelectSound'->getInstance());
                $self->{inputProcessor}->{gameCanvas}->setGameState($self->{inputProcessor}->{nextGameState});
                'org::allbinary::game::input::event::GameKeyEventHandler'->getInstance()->removeListener($self->{inputProcessor}->getPlayerGameInput());
                $self->setRunning(0);
            } catch ($e) {
                $self->setRunning(0);
                my $logUtil = 'org::allbinary::logic::communication::log::LogUtil'->getInstance();
                my $commonStrings = 'org::allbinary::string::CommonStrings'->getInstance();
                $logUtil->put($commonStrings->{EXCEPTION}, $self, $commonStrings->{RUN}, $e);
            }
    }
    }


use java::lang::Object ();
use javax::microedition::lcdui::Canvas ();
use org::allbinary::util::BasicArrayList ();
use org::allbinary::logic::system::security::licensing::LockedFeatureNotificationUtil ();
use org::allbinary::logic::system::security::licensing::LockedUtil ();
use org::allbinary::canvas::Processor ();
use org::allbinary::game::displayable::canvas::AllBinaryGameCanvas ();
use org::allbinary::game::displayable::canvas::PreGameSelectorPaintable ();
use org::allbinary::game::input::event::GameKeyEventHandler ();
use org::allbinary::game::input::event::GameKeyEventUtil ();
use org::allbinary::game::state::GameState ();
use org::allbinary::layer::AllBinaryLayerManager ();
use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::string::CommonStrings ();
use org::allbinary::media::audio::SecondaryPlayerQueueFactory ();
use org::allbinary::media::audio::SelectSound ();
use org::allbinary::thread::ABRunnable ();
use org::allbinary::thread::ThreadObjectUtil ();
use org::allbinary::time::TimeDelayHelper ();
use org::allbinary::game::input::GameInputProcessorInterface ();
use org::allbinary::game::input::PlayerGameInputCompositeInterface ();
use org::allbinary::game::input::GameInputProcessorComposite ();

1;

