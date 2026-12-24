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

#J2SEMediaMIDPMinimalJavaLibrary
package org::allbinary::media::audio::AllBinaryMediaManager;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

our $THIS = "AllBinaryMediaManagerPC";
our $CREATE_PLAYER = "createPlayer";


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
        ($java::lang::Object::jloaded{'org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'} // java::lang::Object::jload('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'))->getInstance()->addNormalPortion(50, "Media Manager");
        ($java::lang::Object::jloaded{'org::allbinary::media::audio::Sounds'} // java::lang::Object::jload('org::allbinary::media::audio::Sounds'))->new($soundsFactoryInterface)->init();
}


# throws Exception
sub shutdown {
    my ($class, $soundsFactoryInterface) = @_;
        ($java::lang::Object::jloaded{'org::allbinary::media::audio::Sounds'} // java::lang::Object::jload('org::allbinary::media::audio::Sounds'))->new($soundsFactoryInterface)->stopAll();
        ($java::lang::Object::jloaded{'org::allbinary::media::audio::Sounds'} // java::lang::Object::jload('org::allbinary::media::audio::Sounds'))->new($soundsFactoryInterface)->closeAll();
        ($java::lang::Object::jloaded{'org::allbinary::TsUtil'} // java::lang::Object::jload('org::allbinary::TsUtil'))->getInstance()->gc();
}


# throws Exception
sub createPlayer {
    my ($class, $resource) = @_;
        if (defined($resource) && defined(($javax::microedition::media::Manager::TONE_DEVICE_LOCATOR // java::lang::Object::jstatic('javax::microedition::media::Manager', 'TONE_DEVICE_LOCATOR'))) && (index($resource, ($javax::microedition::media::Manager::TONE_DEVICE_LOCATOR // java::lang::Object::jstatic('javax::microedition::media::Manager', 'TONE_DEVICE_LOCATOR'))) == 0)) {
            return 'org::allbinary::media::audio::AllBinaryMediaManager'->createPlayerFromInputStream('java::io::ByteArrayInputStream'->new(($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_BYTE_ARRAY}), ($java::lang::Object::jloaded{'org::allbinary::audio::AudioContentTypeDataFactory'} // java::lang::Object::jload('org::allbinary::audio::AudioContentTypeDataFactory'))->getInstance()->{MIME_AUDIO_TONE}->getName());
        } elsif (($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::Features'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::Features'))->getInstance()->isFeature(($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::GameFeatureFactory'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::GameFeatureFactory'))->getInstance()->{SOUND})) {
            try {
                my $inputStream = ($java::lang::Object::jloaded{'org::allbinary::data::resource::ResourceUtil'} // java::lang::Object::jload('org::allbinary::data::resource::ResourceUtil'))->getInstance()->getResourceAsStream($resource);
                my $bufferedInputStream = 'java::io::BufferedInputStream'->new($inputStream);
                return ($java::lang::Object::jloaded{'org::allbinary::media::audio::PCClipWavPlayer'} // java::lang::Object::jload('org::allbinary::media::audio::PCClipWavPlayer'))->new($bufferedInputStream);
            } catch ($jexception) {
                $jexception = java::lang::Throwable::jwrap($jexception);
                if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
                my $logUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
                my $commonString = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
                $logUtil->put($commonString->{EXCEPTION}, $org::allbinary::media::audio::AllBinaryMediaManager::THIS, $CREATE_PLAYER, $e);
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
        die ($java::lang::Object::jloaded{'javax::microedition::media::MediaException'} // java::lang::Object::jload('javax::microedition::media::MediaException'))->new("No Impl");
}


# throws MediaException
sub playTone {
    my ($class, $frequency, $time, $volume) = @_;
        die ($java::lang::Object::jloaded{'javax::microedition::media::MediaException'} // java::lang::Object::jload('javax::microedition::media::MediaException'))->new("No Impl");
}


sub isInitialized {
    my ($class) = @_;
        return 1;
}

use java::lang::Object ();
use java::io::BufferedInputStream ();
use java::io::ByteArrayInputStream ();
# use java::io::IOException ();
use java::io::InputStream ();
use javax::microedition::media::Manager ();
# lazy: use javax::microedition::media::MediaException ();
# lazy: use javax::microedition::media::Player ();
# lazy: use org::allbinary::TsUtil ();
# lazy: use org::allbinary::audio::AudioContentTypeDataFactory ();
# lazy: use org::allbinary::data::resource::ResourceUtil ();
# lazy: use org::allbinary::game::configuration::feature::Features ();
# lazy: use org::allbinary::game::configuration::feature::GameFeatureFactory ();
# lazy: use org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::media::audio::Sounds ();
use org::allbinary::media::audio::NoPlayer ();
# lazy: use org::allbinary::media::audio::PCClipWavPlayer ();

1;

