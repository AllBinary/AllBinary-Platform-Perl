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

package org::allbinary::game::input::MapSelectionGameInputProcessor;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::canvas::Processor','org::allbinary::game::input::GameInputProcessorInterface','org::allbinary::game::input::PlayerGameInputCompositeInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = 'org::allbinary::logic::communication::log::LogUtil'->getInstance();
    $self->{gameCanvas} = undef unless exists $self->{gameCanvas};
    $self->{raceTrackGeographicMapInterfaceFactoryInterface} = undef unless exists $self->{raceTrackGeographicMapInterfaceFactoryInterface};
    $self->{preGameSelectorPaintable} = undef unless exists $self->{preGameSelectorPaintable};
    $self->{inputTimeHelper} = 'org::allbinary::time::TimeDelayHelper'->new(650);
    $self->{playerGameInput} = undef unless exists $self->{playerGameInput};
    $self->{lockedIndex} = undef unless exists $self->{lockedIndex};
    $self->{abRunnable} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::input::MapSelectionRunnable'->new($self) };
}


sub new {
    my ($class, $gameCanvas, $raceTrackGeographicMapInterfaceFactoryInterface, $mapSelectorPaintable, $lockedIndex) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{gameCanvas} = $gameCanvas;
        $self->{raceTrackGeographicMapInterfaceFactoryInterface} = $raceTrackGeographicMapInterfaceFactoryInterface;
        $self->{preGameSelectorPaintable} = $mapSelectorPaintable;
        $self->{playerGameInput} = 'org::allbinary::game::input::GameInputProcessorComposite'->new("Map Selection", $self);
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
                    $self->{preGameSelectorPaintable}->getPreGameSelectionForm()->processInputKey($key);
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
            $list->clear();
        }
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
    package org::allbinary::game::input::MapSelectionRunnable;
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
                my $track = $self->{inputProcessor}->{preGameSelectorPaintable}->getPreGameSelectionForm()->getSelectedIndex() + 1;
                my $wave = $self->{inputProcessor}->{raceTrackGeographicMapInterfaceFactoryInterface}->getFirstWaveWithTrack($track);
                $self->{inputProcessor}->{gameCanvas}->getLayerManager()->getGameInfo()->setCurrentLevel($wave);
                $self->{inputProcessor}->{gameCanvas}->buildGameInit(0);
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
use org::allbinary::layer::AllBinaryLayerManager ();
use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::string::CommonStrings ();
use org::allbinary::media::audio::SecondaryPlayerQueueFactory ();
use org::allbinary::media::audio::SelectSound ();
use org::allbinary::media::graphics::geography::map::racetrack::MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface ();
use org::allbinary::thread::ABRunnable ();
use org::allbinary::thread::ThreadObjectUtil ();
use org::allbinary::time::TimeDelayHelper ();
use org::allbinary::game::input::GameInputProcessorInterface ();
use org::allbinary::game::input::PlayerGameInputCompositeInterface ();
use org::allbinary::game::input::GameInputProcessorComposite ();

1;

