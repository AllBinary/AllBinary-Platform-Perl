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

package org::allbinary::game::score::remote::RemoteHighScoresSubmissionProcessor;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::game::score::remote::RemoteHighScoresSubmissionProcessorInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{noCrypt} = ($java::lang::Object::jloaded{'org::allbinary::logic::system::security::crypt::jcehelper::NoCrypt'} // java::lang::Object::jload('org::allbinary::logic::system::security::crypt::jcehelper::NoCrypt'))->new();
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub process {
    my ($self, $remoteHighScores, $abeClientInformation, $highScore) = @_;
        try {
            $self->{logUtil}->putF("Begin Remote HighScores Submission", $self, $self->{commonStrings}->{PROCESS});
            my $gameInfoData = ($java::lang::Object::jloaded{'org::allbinary::game::GameInfoData'} // java::lang::Object::jload('org::allbinary::game::GameInfoData'))->getInstance();
            my $hashtable = $abeClientInformation->toHashtable();
            ($java::lang::Object::jloaded{'org::allbinary::util::HashtableUtil'} // java::lang::Object::jload('org::allbinary::util::HashtableUtil'))->getInstance()->putAll($highScore->getGameInfo()->toHashtable(), $hashtable);
            $hashtable->put(($java::lang::Object::jloaded{'org::allbinary::game::score::remote::RemoteHighScoresData'} // java::lang::Object::jload('org::allbinary::game::score::remote::RemoteHighScoresData'))->getInstance()->{CUSTOMER_USER_NAME}, "None");
            $hashtable->put(($java::lang::Object::jloaded{'org::allbinary::game::score::remote::RemoteHighScoresData'} // java::lang::Object::jload('org::allbinary::game::score::remote::RemoteHighScoresData'))->getInstance()->{DISPLAY_NAME}, $highScore->getName());
            $hashtable->put($gameInfoData->{SOFTWARE_INFORMATION}, java::lang::Object::jstring($remoteHighScores->getSoftwareInformation()));
            $hashtable->put($remoteHighScores->{ASCENDING}, ($remoteHighScores->getAscending() ? "true" : "false"));
            my $displayInfoSingleton = ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::DisplayInfoSingleton'} // java::lang::Object::jload('org::allbinary::graphics::displayable::DisplayInfoSingleton'))->getInstance();
            $hashtable->put($displayInfoSingleton->{ORIENTATION}, ($java::lang::Object::jloaded{'org::allbinary::logic::java::bool::BooleanFactory'} // java::lang::Object::jload('org::allbinary::logic::java::bool::BooleanFactory'))->getInstance()->toStringb($displayInfoSingleton->isPortrait()));
            $hashtable->put(($java::lang::Object::jloaded{'org::allbinary::game::score::remote::RemoteHighScoresData'} // java::lang::Object::jload('org::allbinary::game::score::remote::RemoteHighScoresData'))->getInstance()->{GAME_CONFIGURATION}, java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::game::configuration::GameConfigurationCentral'} // java::lang::Object::jload('org::allbinary::game::configuration::GameConfigurationCentral'))->getInstance()));
            $hashtable->put(($java::lang::Object::jloaded{'org::allbinary::game::score::remote::RemoteHighScoresData'} // java::lang::Object::jload('org::allbinary::game::score::remote::RemoteHighScoresData'))->getInstance()->{SCORE}, ("" . ($highScore->getScore())));
            if (($org::allbinary::logic::communication::xmlrpc::XmlRpcAbeClient::isOnline // java::lang::Object::jstatic('org::allbinary::logic::communication::xmlrpc::XmlRpcAbeClient', 'isOnline'))) {
                my $resultHashtable = ($java::lang::Object::jloaded{'org::allbinary::game::score::remote::XmlRpcRemoteHighScoresClient'} // java::lang::Object::jload('org::allbinary::game::score::remote::XmlRpcRemoteHighScoresClient'))->new($abeClientInformation, "highscoresubmissionservicessl.php", "HighScoreSubmissionService.process")->get($hashtable, $self->{noCrypt});
                $remoteHighScores->update($resultHashtable);
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{PROCESS}, $e);
            } else { die $jexception; }}
}

use java::lang::Object ();
# lazy: use org::allbinary::game::GameInfoData ();
# lazy: use org::allbinary::game::configuration::GameConfigurationCentral ();
# lazy: use org::allbinary::game::score::HighScore ();
# lazy: use org::allbinary::graphics::displayable::DisplayInfoSingleton ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::logic::communication::xmlrpc::XmlRpcAbeClient ();
# lazy: use org::allbinary::logic::java::bool::BooleanFactory ();
# lazy: use org::allbinary::logic::system::security::crypt::jcehelper::NoCrypt ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::util::ABHashtable ();
# lazy: use org::allbinary::util::HashtableUtil ();
use org::allbinary::game::score::remote::RemoteHighScoresSubmissionProcessorInterface ();
# lazy: use org::allbinary::game::score::remote::RemoteHighScoresData ();
# lazy: use org::allbinary::game::score::remote::XmlRpcRemoteHighScoresClient ();

1;

