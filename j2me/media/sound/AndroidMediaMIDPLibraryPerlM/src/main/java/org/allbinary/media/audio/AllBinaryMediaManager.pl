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

#AndroidMediaMIDPLibrary
package org::allbinary::media::audio::AllBinaryMediaManager;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use Scalar::Util ();
use parent -norequire,'java::lang::Object';

our $THIS = "AllBinaryMediaManagerAndroid";
our $mostUsedTotal = 0;


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


sub isMuted {
    my ($class) = @_;
        return 0;
}


sub setMuted {
    my ($class, $aMuted) = @_;
}


sub update {
    my ($class) = @_;
        return 1;
}


# throws Exception
sub init {
    my ($class, $soundsFactoryInterface) = @_;
        my $logUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
        my $commonString = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
        $logUtil->putF($commonString->{START}, $org::allbinary::media::audio::AllBinaryMediaManager::THIS, $commonString->{INIT});
        'org::allbinary::media::audio::AllBinaryMediaManager'->shutdown($soundsFactoryInterface);
        ($java::lang::Object::jloaded{'org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'} // java::lang::Object::jload('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'))->getInstance()->addNormalPortion(50, "Media Manager");
        ($java::lang::Object::jloaded{'org::allbinary::TsUtil'} // java::lang::Object::jload('org::allbinary::TsUtil'))->getInstance()->gc();
        ($java::lang::Object::jloaded{'org::allbinary::media::audio::Sounds'} // java::lang::Object::jload('org::allbinary::media::audio::Sounds'))->new($soundsFactoryInterface)->init();
        $logUtil->putF($commonString->{END}, $org::allbinary::media::audio::AllBinaryMediaManager::THIS, $commonString->{INIT});
}


# throws Exception
sub shutdown {
    my ($class, $soundsFactoryInterface) = @_;
        my $logUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
        my $commonString = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
        $logUtil->putF($commonString->{START}, $org::allbinary::media::audio::AllBinaryMediaManager::THIS, "shutdown");
        if ($soundsFactoryInterface->isInitialized()) {
            ($java::lang::Object::jloaded{'org::allbinary::media::audio::Sounds'} // java::lang::Object::jload('org::allbinary::media::audio::Sounds'))->new($soundsFactoryInterface)->stopAll();
            my $soundInterfaceArray = $soundsFactoryInterface->getSoundInterfaceArray();
            my $player = undef;
            my $player2 = undef;
            my $androidMediaPlayerWrapper = undef;
            for (my $i = 0; $i < scalar(@{$soundInterfaceArray}); $i++) {
                if (defined($soundInterfaceArray->[$i])) {
                    $player = $soundInterfaceArray->[$i]->getPlayerP();
                    if (defined($player)) {
                        $player2 = ($player)->getPlayerP();
                        if ((Scalar::Util::blessed($player2) && $player2->isa('org::allbinary::media::audio::AndroidMediaPlayerWrapper'))) {
                            $androidMediaPlayerWrapper = $player2;
                            ($java::lang::Object::jloaded{'org::allbinary::media::audio::MediaPlayerUtil'} // java::lang::Object::jload('org::allbinary::media::audio::MediaPlayerUtil'))->getInstance()->waitForMediaPlayer($androidMediaPlayerWrapper->getMediaPlayer());
                        } else {
                            die java::lang::Throwable::jnew('java::lang::Exception', "Unknown Property Player: " . (ref($player) // 'null'));
                        }
                    }
                }
            }
            ($java::lang::Object::jloaded{'org::allbinary::media::audio::Sounds'} // java::lang::Object::jload('org::allbinary::media::audio::Sounds'))->new($soundsFactoryInterface)->closeAll();
            ($java::lang::Object::jloaded{'org::allbinary::TsUtil'} // java::lang::Object::jload('org::allbinary::TsUtil'))->getInstance()->gc();
            $soundsFactoryInterface->setInitialized(0);
            $org::allbinary::media::audio::AllBinaryMediaManager::mostUsedTotal = 0;
        }
        $logUtil->putF($commonString->{START}, $org::allbinary::media::audio::AllBinaryMediaManager::THIS, "shutdown");
}


# throws Exception
sub createPlayer {
    my ($class, $resource) = @_;
        $org::allbinary::media::audio::AllBinaryMediaManager::mostUsedTotal++;
        my $logUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
        if (($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::Features'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::Features'))->getInstance()->isFeature(($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::GameFeatureFactory'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::GameFeatureFactory'))->getInstance()->{SOUND})) {
            try {
                return ($java::lang::Object::jloaded{'org::allbinary::media::audio::AndroidMediaPlayerWrapper'} // java::lang::Object::jload('org::allbinary::media::audio::AndroidMediaPlayerWrapper'))->new($resource);
            } catch ($jexception) {
                $jexception = java::lang::Throwable::jwrap($jexception);
                if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
                $logUtil->put("Could not create AndroidMediaPlayerWrapper using NoPlayer at " . (($java::lang::Object::jloaded{'org::allbinary::string::CommonLabels'} // java::lang::Object::jload('org::allbinary::string::CommonLabels'))->getInstance()->{TOTAL_LABEL} // 'null') . ($org::allbinary::media::audio::AllBinaryMediaManager::mostUsedTotal // 'null'), $org::allbinary::media::audio::AllBinaryMediaManager::THIS, "createPlayer", $e);
                return ($org::allbinary::media::audio::NoPlayer::NO_PLAYER // java::lang::Object::jstatic('org::allbinary::media::audio::NoPlayer', 'NO_PLAYER'));
                } else { die $jexception; }
        }
        } else {
            return ($org::allbinary::media::audio::NoPlayer::NO_PLAYER // java::lang::Object::jstatic('org::allbinary::media::audio::NoPlayer', 'NO_PLAYER'));
        }
}


# throws IOException, MediaException
sub createPlayerFromInputStream {
    my ($class, $stream, $type) = @_;
        die ($java::lang::Object::jloaded{'javax::microedition::media::MediaException'} // java::lang::Object::jload('javax::microedition::media::MediaException'))->new("No Input Stream Player");
}


# throws MediaException
sub playTone {
    my ($class, $frequency, $time, $volume) = @_;
        die ($java::lang::Object::jloaded{'javax::microedition::media::MediaException'} // java::lang::Object::jload('javax::microedition::media::MediaException'))->new("No Tone Player");
}


sub isInitialized {
    my ($class) = @_;
        return 1;
}

use java::lang::Object ();
# use java::io::IOException ();
use java::io::InputStream ();
# lazy: use javax::microedition::media::MediaException ();
# lazy: use javax::microedition::media::Player ();
# lazy: use org::allbinary::TsUtil ();
# lazy: use org::allbinary::game::configuration::feature::Features ();
# lazy: use org::allbinary::game::configuration::feature::GameFeatureFactory ();
# lazy: use org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory ();
# lazy: use org::allbinary::logic::ABSystemWrapper ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::string::CommonLabels ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::media::audio::Sounds ();
# lazy: use org::allbinary::media::audio::MediaPlayerUtil ();
use org::allbinary::media::audio::NoPlayer ();
# lazy: use org::allbinary::media::audio::AndroidMediaPlayerWrapper ();

1;

