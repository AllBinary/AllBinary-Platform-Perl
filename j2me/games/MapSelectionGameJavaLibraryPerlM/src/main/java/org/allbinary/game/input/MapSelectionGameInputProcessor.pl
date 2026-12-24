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
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{gameCanvas} = undef unless exists $self->{gameCanvas};
    $self->{raceTrackGeographicMapInterfaceFactoryInterface} = undef unless exists $self->{raceTrackGeographicMapInterfaceFactoryInterface};
    $self->{preGameSelectorPaintable} = undef unless exists $self->{preGameSelectorPaintable};
    $self->{inputTimeHelper} = ($java::lang::Object::jloaded{'org::allbinary::time::TimeDelayHelper'} // java::lang::Object::jload('org::allbinary::time::TimeDelayHelper'))->new(650);
    $self->{playerGameInput} = undef unless exists $self->{playerGameInput};
    $self->{lockedIndex} = 0 unless exists $self->{lockedIndex};
    $self->{abRunnable} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::game::input::MapSelectionRunnable'->new($self) };
}


sub new {
    my ($class, $gameCanvas, $raceTrackGeographicMapInterfaceFactoryInterface, $mapSelectorPaintable, $lockedIndex) = @_;
    @{$java::lang::Object::jpre{$class}}{'lockedIndex'} = (0); my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{gameCanvas} = $gameCanvas;
        $self->{raceTrackGeographicMapInterfaceFactoryInterface} = $raceTrackGeographicMapInterfaceFactoryInterface;
        $self->{preGameSelectorPaintable} = $mapSelectorPaintable;
        $self->{playerGameInput} = ($java::lang::Object::jloaded{'org::allbinary::game::input::GameInputProcessorComposite'} // java::lang::Object::jload('org::allbinary::game::input::GameInputProcessorComposite'))->new("Map Selection", $self);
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
            my $key = ($java::lang::Object::jloaded{'org::allbinary::game::input::event::GameKeyEventUtil'} // java::lang::Object::jload('org::allbinary::game::input::event::GameKeyEventUtil'))->getKey($anyType);
            if ($key == ($javax::microedition::lcdui::Canvas::LEFT // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'LEFT')) || $key == ($javax::microedition::lcdui::Canvas::RIGHT // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'RIGHT')) || $key == ($javax::microedition::lcdui::Canvas::UP // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'UP')) || $key == ($javax::microedition::lcdui::Canvas::DOWN // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'DOWN'))) {
                if ($self->{inputTimeHelper}->isTimeTNT()) {
                    ($java::lang::Object::jloaded{'org::allbinary::media::audio::SecondaryPlayerQueueFactory'} // java::lang::Object::jload('org::allbinary::media::audio::SecondaryPlayerQueueFactory'))->getInstance()->add(($java::lang::Object::jloaded{'org::allbinary::media::audio::SelectSound'} // java::lang::Object::jload('org::allbinary::media::audio::SelectSound'))->getInstance());
                    $self->{preGameSelectorPaintable}->getPreGameSelectionForm()->processInputKey($key);
                    last;
                }
            } elsif ($key == ($javax::microedition::lcdui::Canvas::KEY_NUM0 // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'KEY_NUM0'))) {
                my $selectedIndex = $self->{preGameSelectorPaintable}->getPreGameSelectionForm()->getSelectedIndex();
                if ($selectedIndex < $self->{lockedIndex} || !(($java::lang::Object::jloaded{'org::allbinary::logic::system::security::licensing::LockedUtil'} // java::lang::Object::jload('org::allbinary::logic::system::security::licensing::LockedUtil'))->getInstance()->isLocked())) {
                    if (!($self->{abRunnable}->isRunning())) {
                        $self->{abRunnable}->setRunning(1);
                        ($java::lang::Object::jloaded{'org::allbinary::thread::ThreadObjectUtil'} // java::lang::Object::jload('org::allbinary::thread::ThreadObjectUtil'))->getInstance()->processThread($self->{abRunnable});
                    }
                    last;
                } else {
                    ($java::lang::Object::jloaded{'org::allbinary::logic::system::security::licensing::LockedFeatureNotificationUtil'} // java::lang::Object::jload('org::allbinary::logic::system::security::licensing::LockedFeatureNotificationUtil'))->getInstance()->fire();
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
                ($java::lang::Object::jloaded{'org::allbinary::media::audio::SecondaryPlayerQueueFactory'} // java::lang::Object::jload('org::allbinary::media::audio::SecondaryPlayerQueueFactory'))->getInstance()->add(($java::lang::Object::jloaded{'org::allbinary::media::audio::SelectSound'} // java::lang::Object::jload('org::allbinary::media::audio::SelectSound'))->getInstance());
                my $track = (((($self->{inputProcessor}->{preGameSelectorPaintable}->getPreGameSelectionForm()->getSelectedIndex() + 1) & 4294967295) ^ 2147483648) - 2147483648);
                my $wave = $self->{inputProcessor}->{raceTrackGeographicMapInterfaceFactoryInterface}->getFirstWaveWithTrack($track);
                $self->{inputProcessor}->{gameCanvas}->getLayerManager()->getGameInfo()->setCurrentLevel($wave);
                $self->{inputProcessor}->{gameCanvas}->buildGameInit(0);
                ($java::lang::Object::jloaded{'org::allbinary::game::input::event::GameKeyEventHandler'} // java::lang::Object::jload('org::allbinary::game::input::event::GameKeyEventHandler'))->getInstance()->removeListener($self->{inputProcessor}->getPlayerGameInput());
                $self->setRunning(0);
            } catch ($jexception) {
                $jexception = java::lang::Throwable::jwrap($jexception);
                if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
                $self->setRunning(0);
                my $logUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
                my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
                $logUtil->put($commonStrings->{EXCEPTION}, $self, $commonStrings->{RUN}, $e);
                } else { die $jexception; }}
    }
    }


use java::lang::Object ();
use javax::microedition::lcdui::Canvas ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::logic::system::security::licensing::LockedFeatureNotificationUtil ();
# lazy: use org::allbinary::logic::system::security::licensing::LockedUtil ();
use org::allbinary::canvas::Processor ();
# lazy: use org::allbinary::game::displayable::canvas::AllBinaryGameCanvas ();
# lazy: use org::allbinary::game::displayable::canvas::PreGameSelectorPaintable ();
# lazy: use org::allbinary::game::input::event::GameKeyEventHandler ();
# lazy: use org::allbinary::game::input::event::GameKeyEventUtil ();
# lazy: use org::allbinary::layer::AllBinaryLayerManager ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::media::audio::SecondaryPlayerQueueFactory ();
# lazy: use org::allbinary::media::audio::SelectSound ();
# lazy: use org::allbinary::media::graphics::geography::map::racetrack::MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface ();
use org::allbinary::thread::ABRunnable ();
# lazy: use org::allbinary::thread::ThreadObjectUtil ();
# lazy: use org::allbinary::time::TimeDelayHelper ();
use org::allbinary::game::input::GameInputProcessorInterface ();
use org::allbinary::game::input::PlayerGameInputCompositeInterface ();
# lazy: use org::allbinary::game::input::GameInputProcessorComposite ();

1;

