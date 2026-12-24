# Generated Code Do Not Modify

package org::allbinary::media::audio::music::MusicManager;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{PLAY} = "Play ";
    $self->{FOR} = " for: ";
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{musicStrings} = ($java::lang::Object::jloaded{'org::allbinary::media::audio::music::MusicStrings'} // java::lang::Object::jload('org::allbinary::media::audio::music::MusicStrings'))->getInstance();
    $self->{commonStateStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStateStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStateStrings'))->getInstance();
    $self->{basicArrayListUtil} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListUtil'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListUtil'))->getInstance();
    $self->{resourceUtil} = ($java::lang::Object::jloaded{'org::allbinary::data::resource::ResourceUtil'} // java::lang::Object::jload('org::allbinary::data::resource::ResourceUtil'))->getInstance();
    $self->{androidServicesUtil} = ($java::lang::Object::jloaded{'org::allbinary::android::AndroidServicesUtil'} // java::lang::Object::jload('org::allbinary::android::AndroidServicesUtil'))->getInstance();
    $self->{gameTickTimeDelayHelper} = ($java::lang::Object::jloaded{'org::allbinary::time::GameTickTimeDelayHelperFactory'} // java::lang::Object::jload('org::allbinary::time::GameTickTimeDelayHelperFactory'))->getInstance();
    $self->{timeDelayHelper} = ($java::lang::Object::jloaded{'org::allbinary::time::TimeDelayHelper'} // java::lang::Object::jload('org::allbinary::time::TimeDelayHelper'))->new(0);
    $self->{timeDelayHelper2} = ($java::lang::Object::jloaded{'org::allbinary::time::TimeDelayHelper'} // java::lang::Object::jload('org::allbinary::time::TimeDelayHelper'))->new(1200);
    $self->{songList} = undef unless exists $self->{songList};
    $self->{currentSongSound} = ($java::lang::Object::jloaded{'org::allbinary::media::audio::NoSound'} // java::lang::Object::jload('org::allbinary::media::audio::NoSound'))->getInstance();
    $self->{nextSongSound} = ($java::lang::Object::jloaded{'org::allbinary::media::audio::NoSound'} // java::lang::Object::jload('org::allbinary::media::audio::NoSound'))->getInstance();
    $self->{leftVolume} = 100;
    $self->{rightVolume} = 100;
    $self->{musicServiceClass} = undef unless exists $self->{musicServiceClass};
    $self->{currentIntent} = undef unless exists $self->{currentIntent};
}


sub new {
    my ($class, $musicServiceClass, $songList) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put(($self->{commonStateStrings}->{CONTEXT} // 'null') . ($self->{resourceUtil}->getContext() // 'null'), $self, $self->{commonStrings}->{CONSTRUCTOR});
        $self->{musicServiceClass} = $musicServiceClass;
        $self->{currentIntent} = 'android::content::Intent'->new($self->{resourceUtil}->getContext(), $musicServiceClass);
        $self->{songList} = $songList;
    return $self;
}


sub nextSong {
    my ($self, $nextSongSound, $leftVolume, $rightVolume) = @_;
        if (!defined($nextSongSound)) {
            $nextSongSound = ($java::lang::Object::jloaded{'org::allbinary::media::audio::NoSound'} // java::lang::Object::jload('org::allbinary::media::audio::NoSound'))->getInstance();
        }
        $self->{nextSongSound} = $nextSongSound;
        $self->{leftVolume} = $leftVolume;
        $self->{rightVolume} = $rightVolume;
        $self->reset();
}


sub reset {
    my ($self) = @_;
        $self->{timeDelayHelper}->{delay} = 0;
}


sub process {
    my ($self) = @_;
        if ($self->{songList}->size() == 0) {
            return;
        }
        if ($self->{timeDelayHelper}->isTime($self->{gameTickTimeDelayHelper}->{startTime})) {
            $self->startNewSong();
            return;
        }
        if ($self->{timeDelayHelper2}->isTime($self->{gameTickTimeDelayHelper}->{startTime})) {
            if ($self->{androidServicesUtil}->isServiceRunning((($self->{musicServiceClass}) =~ s/::/./gr))) {
            } else {
                $self->startNewSong();
            }
        }
}


sub show {
    my ($self) = @_;
        for (my $index = $self->{songList}->size(); (--$index < -2147483648 ? ($index = 2147483647) : $index) >= 0; ) {
            my $sound = $self->{songList}->get($index);
            my $duration = $sound->getDuration();
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($self->{PLAY})->append($sound->getResource())->append($self->{FOR})->appendlong($duration)), $self, $self->{commonStrings}->{PROCESS});
        }
}


sub startNewSong {
    my ($self) = @_;
        try {
            $self->{resourceUtil}->getContext()->stopService($self->{currentIntent});
            if (java::lang::Object::jsame(do { my $jc = $self->{nextSongSound}; $jc }, ($java::lang::Object::jloaded{'org::allbinary::media::audio::NoSound'} // java::lang::Object::jload('org::allbinary::media::audio::NoSound'))->getInstance())
            ) {
                $self->{currentSongSound} = $self->{basicArrayListUtil}->getRandom($self->{songList});
            } else {
                $self->{currentSongSound} = $self->{nextSongSound};
                $self->{nextSongSound} = ($java::lang::Object::jloaded{'org::allbinary::media::audio::NoSound'} // java::lang::Object::jload('org::allbinary::media::audio::NoSound'))->getInstance();
            }
            my $duration = $self->{currentSongSound}->getDuration();
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($self->{PLAY})->append($self->{currentSongSound}->getResource())->append($self->{FOR})->appendlong($duration)), $self, $self->{commonStrings}->{PROCESS});
            $self->{timeDelayHelper}->{delay} = (((($duration) & 4294967295) ^ 2147483648) - 2147483648);
            $self->{currentIntent}->putExtra($self->{musicStrings}->{SONG_EXTRA}, int($self->{resourceUtil}->getResourceId($self->{currentSongSound}->getResource()) // java::lang::Object::jnpe()));
            $self->{currentIntent}->putExtra($self->{musicStrings}->{LEFT_VOLUME}, $self->{leftVolume});
            $self->{currentIntent}->putExtra($self->{musicStrings}->{RIGHT_VOLUME}, $self->{rightVolume});
            $self->{resourceUtil}->getContext()->startService($self->{currentIntent});
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $resource = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
            if (defined($self->{currentSongSound})) {
                $resource = $self->{currentSongSound}->getResource();
            }
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->putOE(($self->{commonStrings}->{EXCEPTION_LABEL} // 'null') . ($resource // 'null'), $self, $self->{commonStrings}->{PROCESS}, $e);
            } else { die $jexception; }}
}


# throws Exception
sub stop {
    my ($self) = @_;
        $self->{resourceUtil}->getContext()->stopService($self->{currentIntent});
}


sub pause {
    my ($class, $activity, $musicServiceClass) = @_;
        my $commonStateStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStateStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStateStrings'))->getInstance();
        my $musicPauseIntent = 'android::content::Intent'->new($activity, $musicServiceClass);
        $musicPauseIntent->putExtra($commonStateStrings->{ON_START_COMMAND}, 1);
        $activity->startService($musicPauseIntent);
}


sub resume {
    my ($class, $activity, $musicServiceClass) = @_;
        if (($java::lang::Object::jloaded{'org::allbinary::android::AndroidServicesUtil'} // java::lang::Object::jload('org::allbinary::android::AndroidServicesUtil'))->getInstance()->isServiceRunning((($musicServiceClass) =~ s/::/./gr))) {
            my $commonStateStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStateStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStateStrings'))->getInstance();
            my $musicResumeIntent = 'android::content::Intent'->new($activity, $musicServiceClass);
            $musicResumeIntent->putExtra($commonStateStrings->{ON_START_COMMAND}, 2);
            $activity->startService($musicResumeIntent);
        }
}

use java::lang::Object ();
# use android::app::Activity ();
# use android::content::Context ();
# use android::content::Intent ();
# lazy: use org::allbinary::android::AndroidServicesUtil ();
# lazy: use org::allbinary::data::resource::ResourceUtil ();
# lazy: use org::allbinary::logic::communication::log::PreLogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::media::audio::NoSound ();
# lazy: use org::allbinary::media::audio::Sound ();
# lazy: use org::allbinary::string::CommonStateStrings ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::time::GameTickTimeDelayHelper ();
# lazy: use org::allbinary::time::GameTickTimeDelayHelperFactory ();
# lazy: use org::allbinary::time::TimeDelayHelper ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListUtil ();
# lazy: use org::allbinary::media::audio::music::MusicStrings ();

1;

