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

#NotDeviceSpecificNoMediaMIDP1Library
package org::allbinary::media::audio::AllBinaryMediaManager;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

our $THIS = "AllBinaryMediaManagerNoMediaMIDP1";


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


sub createPlayerFromInputStream {
    my ($class, $stream, $type) = @_;
        my $logUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
        my $commonString = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
        $logUtil->putF($commonString->{START}, $org::allbinary::media::audio::AllBinaryMediaManager::THIS, "creatPlayer(InputStream)");
        return ($org::allbinary::media::audio::NoPlayer::NO_PLAYER // java::lang::Object::jstatic('org::allbinary::media::audio::NoPlayer', 'NO_PLAYER'));
}


sub createPlayer {
    my ($class, $locator) = @_;
        my $logUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
        my $commonString = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
        $logUtil->putF($commonString->{START}, $org::allbinary::media::audio::AllBinaryMediaManager::THIS, "creatPlayer(locator)");
        return ($org::allbinary::media::audio::NoPlayer::NO_PLAYER // java::lang::Object::jstatic('org::allbinary::media::audio::NoPlayer', 'NO_PLAYER'));
}


sub playTone {
    my ($class, $frequency, $time, $volume) = @_;
}


sub getSupportedContentTypes {
    my ($class, $protocol) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->getArrayInstance();
}


sub getSupportedProtocols {
    my ($class, $content_type) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->getArrayInstance();
}

use java::lang::Object ();
use java::io::InputStream ();
# lazy: use javax::microedition::media::Player ();
# lazy: use org::allbinary::TsUtil ();
# lazy: use org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::media::audio::Sounds ();
use org::allbinary::media::audio::NoPlayer ();

1;

