# Generated Code Do Not Modify

package org::allbinary::media::audio::music::MusicManager;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use Time::HiRes ();
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{commonSeps} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance();
    $self->{basicArrayListUtil} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListUtil'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListUtil'))->getInstance();
    $self->{gameTickTimeDelayHelper} = ($java::lang::Object::jloaded{'org::allbinary::time::GameTickTimeDelayHelperFactory'} // java::lang::Object::jload('org::allbinary::time::GameTickTimeDelayHelperFactory'))->getInstance();
    $self->{playerStateUtil} = ($java::lang::Object::jloaded{'org::allbinary::media::audio::PlayerStateUtil'} // java::lang::Object::jload('org::allbinary::media::audio::PlayerStateUtil'))->getInstance();
    $self->{timeDelayHelper} = ($java::lang::Object::jloaded{'org::allbinary::time::TimeDelayHelper'} // java::lang::Object::jload('org::allbinary::time::TimeDelayHelper'))->new(0);
    $self->{playerListener} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::media::audio::music::MusicManagerPlayerListener'->new($self) };
    $self->{PLAY} = "Play ";
    $self->{SONG} = " for: ";
    $self->{NEXT_SONG} = (($java::lang::Object::jloaded{'org::allbinary::string::CommonLabels'} // java::lang::Object::jload('org::allbinary::string::CommonLabels'))->getInstance()->{NEXT} // 'null') . " Song: ";
    $self->{STOPPING} = "Stopping Current Song: ";
    $self->{ENDING} = "Ending Current Song: ";
    $self->{WAITING_FOR_MEDIA_TO_END} = "Waiting for media to end";
    $self->{ALREADY_PLAYING} = "Already Playing: ";
    $self->{ALREADY_ENDED} = "Last Song already ended: ";
    $self->{songList} = undef unless exists $self->{songList};
    $self->{currentSongSound} = ($java::lang::Object::jloaded{'org::allbinary::media::audio::NoSound'} // java::lang::Object::jload('org::allbinary::media::audio::NoSound'))->getInstance();
    $self->{nextSongSound} = ($java::lang::Object::jloaded{'org::allbinary::media::audio::NoSound'} // java::lang::Object::jload('org::allbinary::media::audio::NoSound'))->getInstance();
    $self->{reset} = 0 unless exists $self->{reset};
    $self->{noDuration} = 0 unless exists $self->{noDuration};
    $self->{stopped} = 1;
}


sub new {
    my ($class, $musicServiceClass, $songList) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{songList} = $songList;
    return $self;
}


sub startNewSong {
    my ($self) = @_;
        if (java::lang::Object::jsame(do { my $jc = $self->{nextSongSound}; $jc }, ($java::lang::Object::jloaded{'org::allbinary::media::audio::NoSound'} // java::lang::Object::jload('org::allbinary::media::audio::NoSound'))->getInstance())
            ) {
            my $randomSongSound = $self->{basicArrayListUtil}->getRandom($self->{songList});
            $self->nextSong($randomSongSound, 0, 0);
        }
        $self->process();
}


sub nextSong {
    my ($self, $nextSongSound, $leftVolume, $rightVolume) = @_;
        ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($self->{NEXT_SONG})->append($nextSongSound->getResource())), $self, $self->{commonStrings}->{PROCESS});
        $self->{nextSongSound} = $nextSongSound;
        $self->reset();
        $self->{stopped} = 0;
}


sub reset {
    my ($self) = @_;
        $self->{reset} = 1;
}


sub process {
    my ($self) = @_;
        try {
            if ($self->{stopped}) {
                return;
            }
            if ($self->{songList}->size() == 0) {
                return;
            }
            if (($self->{timeDelayHelper}->isTime($self->{gameTickTimeDelayHelper}->{startTime}) && !($self->{noDuration})) || $self->{reset}) {
                $self->{reset} = 0;
                $self->{noDuration} = 0;
                my $endingCurrentSongSound = $self->{currentSongSound};
                my $nextSongSound = $self->{nextSongSound};
                $self->{nextSongSound} = ($java::lang::Object::jloaded{'org::allbinary::media::audio::NoSound'} // java::lang::Object::jload('org::allbinary::media::audio::NoSound'))->getInstance();
                if (java::lang::Object::jsame($nextSongSound, ($java::lang::Object::jloaded{'org::allbinary::media::audio::NoSound'} // java::lang::Object::jload('org::allbinary::media::audio::NoSound'))->getInstance())
            ) {
                    $self->{currentSongSound} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListUtil'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListUtil'))->getInstance()->getRandom($self->{songList});
                } else {
                    $self->{currentSongSound} = $nextSongSound;
                }
                my $startingCurrentSongSound = $self->{currentSongSound};
                my $duration = $self->{currentSongSound}->getDuration();
                $self->{timeDelayHelper}->{delay} = (((($duration) & 4294967295) ^ 2147483648) - 2147483648);
                if ($duration <= 0) {
                    my $NO_DURATION_FOR = "No Duration for: ";
                    ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($NO_DURATION_FOR)->append($self->{currentSongSound}->getResource())), $self, $self->{commonStrings}->{PROCESS});
                    $self->{currentSongSound}->getPlayerP()->addPlayerListener($self->{playerListener});
                    $self->{noDuration} = 1;
                }
                if (!java::lang::Object::jsame($endingCurrentSongSound, ($java::lang::Object::jloaded{'org::allbinary::media::audio::NoSound'} // java::lang::Object::jload('org::allbinary::media::audio::NoSound'))->getInstance())
            ) {
                    if (java::lang::Object::jsame($endingCurrentSongSound, $startingCurrentSongSound)
             && $endingCurrentSongSound->getPlayerP()->getState() == ($javax::microedition::media::Player::STARTED // java::lang::Object::jstatic('javax::microedition::media::Player', 'STARTED'))) {
                        ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($self->{ALREADY_PLAYING})->append($endingCurrentSongSound->getResource())), $self, $self->{commonStrings}->{PROCESS});
                        ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($self->{STOPPING})->append($endingCurrentSongSound->getResource())->append($self->{SONG})->appendlong($duration)), $self, $self->{commonStrings}->{PROCESS});
                        $endingCurrentSongSound->getPlayerP()->stop();
                        $self->waitForStateChange($endingCurrentSongSound, $startingCurrentSongSound);
                    } else {
                        if ($endingCurrentSongSound->getPlayerP()->getState() == ($javax::microedition::media::Player::STARTED // java::lang::Object::jstatic('javax::microedition::media::Player', 'STARTED'))) {
                            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($self->{STOPPING})->append($endingCurrentSongSound->getResource())->append($self->{SONG})->appendlong($duration)), $self, $self->{commonStrings}->{PROCESS});
                            $endingCurrentSongSound->getPlayerP()->stop();
                            $self->waitForStateChange($endingCurrentSongSound, $startingCurrentSongSound);
                        } else {
                            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($self->{ALREADY_ENDED})->append($self->{PLAY})->append($startingCurrentSongSound->getResource())), $self, $self->{commonStrings}->{PROCESS});
                            if (($java::lang::Object::jloaded{'org::allbinary::AvianUtil'} // java::lang::Object::jload('org::allbinary::AvianUtil'))->isAvian()) {
                                $endingCurrentSongSound->getPlayerP()->stop();
                                $startingCurrentSongSound->getPlayerP()->stop();
                            }
                            $startingCurrentSongSound->getPlayerP()->start();
                        }
                    }
                } else {
                    ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($self->{PLAY})->append($self->{currentSongSound}->getResource())->append($self->{SONG})->appendlong($duration)), $self, $self->{commonStrings}->{PROCESS});
                    $self->{currentSongSound}->getPlayerP()->start();
                }
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $resource = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
            if (!java::lang::Object::jsame(do { my $jc = $self->{currentSongSound}; $jc }, ($java::lang::Object::jloaded{'org::allbinary::media::audio::NoSound'} // java::lang::Object::jload('org::allbinary::media::audio::NoSound'))->getInstance())
            ) {
                $resource = $self->{currentSongSound}->getResource();
            }
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->putOE(($self->{commonStrings}->{EXCEPTION_LABEL} // 'null') . ($resource // 'null'), $self, $self->{commonStrings}->{PROCESS}, $e);
            } else { die $jexception; }}
}


# throws Exception
sub waitForStateChange {
    my ($self, $endingCurrentSongSound, $startingCurrentSongSound) = @_;
        while ($endingCurrentSongSound->getPlayerP()->getState() == ($javax::microedition::media::Player::STARTED // java::lang::Object::jstatic('javax::microedition::media::Player', 'STARTED'))) {
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put($self->{WAITING_FOR_MEDIA_TO_END}, $self, $self->{commonStrings}->{PROCESS});
            'java::lang::Thread'->sleep(100);
        }
        ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($self->{playerStateUtil}->convert($endingCurrentSongSound->getPlayerP()->getState()))->append($self->{commonSeps}->{SPACE})->append($self->{PLAY})->append($startingCurrentSongSound->getResource())), $self, $self->{commonStrings}->{PROCESS});
        $startingCurrentSongSound->getPlayerP()->start();
}


# throws Exception
sub stop {
    my ($self) = @_;
        try {
            my $currentSongSound = $self->{currentSongSound};
            if (!java::lang::Object::jsame($currentSongSound, ($java::lang::Object::jloaded{'org::allbinary::media::audio::NoSound'} // java::lang::Object::jload('org::allbinary::media::audio::NoSound'))->getInstance())
            ) {
                $self->{stopped} = 1;
                ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($self->{ENDING})->append($currentSongSound->getResource())), $self, $self->{commonStrings}->{PROCESS});
                $currentSongSound->getPlayerP()->stop();
            }
            $self->{timeDelayHelper}->setStartTime(0);
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($self->{commonStrings}->{END})->append(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->toString($currentSongSound))), $self, $self->{commonStrings}->{END});
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $resource = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
            if (!java::lang::Object::jsame(do { my $jc = $self->{currentSongSound}; $jc }, ($java::lang::Object::jloaded{'org::allbinary::media::audio::NoSound'} // java::lang::Object::jload('org::allbinary::media::audio::NoSound'))->getInstance())
            ) {
                $resource = $self->{currentSongSound}->getResource();
            }
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->putOE(($self->{commonStrings}->{EXCEPTION_LABEL} // 'null') . ($resource // 'null'), $self, $self->{commonStrings}->{END}, $e);
            } else { die $jexception; }}
}
{
    #Handle Media ending for Avian
    package org::allbinary::media::audio::music::MusicManagerPlayerListener;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use Time::HiRes ();
    use parent -norequire,'java::lang::Object','javax::microedition::media::PlayerListener';
    

    sub _init_fields {
        my ($self) = @_;
        $self->{musicManager} = undef unless exists $self->{musicManager};
    }
    

    sub new {
        my ($class, $musicManager) = @_;
        my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
        $self->{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            $self->{musicManager} = $musicManager;
        return $self;
    }
    

    sub playerUpdate {
        my ($self, $player, $event, $eventData) = @_;
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put($event, $self, $self->{musicManager}->{commonStrings}->{PROCESS});
            if (($event // "\x{110000}") eq (($javax::microedition::media::PlayerListener::END_OF_MEDIA // java::lang::Object::jstatic('javax::microedition::media::PlayerListener', 'END_OF_MEDIA')) // "\x{110000}") || ($event // "\x{110000}") eq (($javax::microedition::media::PlayerListener::STOPPED // java::lang::Object::jstatic('javax::microedition::media::PlayerListener', 'STOPPED')) // "\x{110000}") || ($event // "\x{110000}") eq (($javax::microedition::media::PlayerListener::CLOSED // java::lang::Object::jstatic('javax::microedition::media::PlayerListener', 'CLOSED')) // "\x{110000}")) {
                $self->{musicManager}->reset();
            }
    }
    }


use java::lang::Object ();
# lazy: use org::allbinary::thread::ARunnable ();
use javax::microedition::media::Player ();
use javax::microedition::media::PlayerListener ();
# lazy: use org::allbinary::AvianUtil ();
# lazy: use org::allbinary::logic::communication::log::PreLogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::media::audio::NoSound ();
# lazy: use org::allbinary::media::audio::PlayerStateUtil ();
# lazy: use org::allbinary::media::audio::Sound ();
# lazy: use org::allbinary::string::CommonLabels ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::time::GameTickTimeDelayHelper ();
# lazy: use org::allbinary::time::GameTickTimeDelayHelperFactory ();
# lazy: use org::allbinary::time::TimeDelayHelper ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListUtil ();
use java::lang::Thread ();

1;

