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

package org::allbinary::game::score::BasicHighScoresFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::score::HighScoresBase';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{abeClientInformation} = undef unless exists $self->{abeClientInformation};
    $self->{softwareInformation} = undef unless exists $self->{softwareInformation};
    $self->{highScoresArray} = [(undef) x (2)];
    $self->{TOP} = "Top";
    $self->{SCORES} = "Scores";
    $self->{PERSONAL_HIGH_SCORES} = "Personal Top Scores";
    $self->{WORLD_TOP_SCORES} = "World Top Scores";
    $self->{FETCH} = "fetchHighScores";
}


sub new {
    my ($class, $abeClientInformation, $softwareInformation) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{abeClientInformation} = $abeClientInformation;
        $self->{softwareInformation} = $softwareInformation;
    return $self;
}


sub fetchHighScores {
    my ($self, $gameInfo, $highScoresResultsListener) = @_;
    return $self->SUPER::fetchHighScores(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::GameInfo'))) && __PACKAGE__->can('SUPER::fetchHighScores');
        $self->{logUtil}->putF("Getting Remote/Local HighScores", $self, $self->{FETCH});
        $self->fetchHighScoresPreload($gameInfo, $highScoresResultsListener, 1);
}


sub fetchHighScoresPreload {
    my ($self, $gameInfo, $highScoresResultsListener, $preload) = @_;
    return $self->SUPER::fetchHighScoresPreload(@_[1..$#_]) if (@_ != 4 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::GameInfo'))) && __PACKAGE__->can('SUPER::fetchHighScoresPreload');
        ($java::lang::Object::jloaded{'org::allbinary::thread::SecondaryThreadPool'} // java::lang::Object::jload('org::allbinary::thread::SecondaryThreadPool'))->getInstance()->runTask(do {
            package org::allbinary::game::score::BasicHighScoresFactory::AnonymousN66612 { our @ISA = ('org::allbinary::thread::ARunnable', 'java::lang::Object');
            

            sub run {
                my ($self) = @_;
                my $logUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
                try {
                    $logUtil->putF($self->{jouter}->{commonStrings}->{START}, $self, $self->{jouter}->{FETCH});
                    $self->{jouter}->{highScoresArray}->[0] = ($java::lang::Object::jloaded{'org::allbinary::game::score::RecordStoreHighScores'} // java::lang::Object::jload('org::allbinary::game::score::RecordStoreHighScores'))->getInstance(do { my $jc = $self->{jouter}->{abeClientInformation}; $jc }, $self->{jcaptures}->{gameInfo}, $self->{jouter}->{TOP}, $self->{jouter}->{PERSONAL_HIGH_SCORES}, $self->{jouter}->{SCORES}, ($java::lang::Object::jloaded{'org::allbinary::game::score::ScoreComparator'} // java::lang::Object::jload('org::allbinary::game::score::ScoreComparator'))->new(1));
                    my $gameType = $self->{jcaptures}->{gameInfo}->getGameType();
                    my $gameTypeFactory = ($java::lang::Object::jloaded{'org::allbinary::game::GameTypeFactory'} // java::lang::Object::jload('org::allbinary::game::GameTypeFactory'))->getInstance();
                    my $gameInfo2 = $self->{jcaptures}->{gameInfo};
                    if (java::lang::Object::jsame($gameType, $gameTypeFactory->{SINGLE_PLAYER})
             || java::lang::Object::jsame($gameType, $gameTypeFactory->{BOT})
            ) {
                        $gameInfo2 = ($java::lang::Object::jloaded{'org::allbinary::game::BasicHighScoresGameInfoFactory'} // java::lang::Object::jload('org::allbinary::game::BasicHighScoresGameInfoFactory'))->getInstance()->{SINGLE_PLAYER_SERVER};
                    } elsif (java::lang::Object::jsame($gameType, $gameTypeFactory->{MULTI_PLAYER})
            ) {
                        $gameInfo2 = ($java::lang::Object::jloaded{'org::allbinary::game::BasicHighScoresGameInfoFactory'} // java::lang::Object::jload('org::allbinary::game::BasicHighScoresGameInfoFactory'))->getInstance()->{MULTI_PLAYER_SERVER};
                    }
                    $self->{jouter}->{highScoresArray}->[1] = ($java::lang::Object::jloaded{'org::allbinary::game::score::remote::RemoteHighScores'} // java::lang::Object::jload('org::allbinary::game::score::remote::RemoteHighScores'))->getInstancePreload($self->{jouter}->{abeClientInformation}, $self->{jouter}->{softwareInformation}, $gameInfo2, $self->{jouter}->{WORLD_TOP_SCORES}, $self->{jouter}->{SCORES}, ($java::lang::Object::jloaded{'org::allbinary::logic::java::bool::BooleanFactory'} // java::lang::Object::jload('org::allbinary::logic::java::bool::BooleanFactory'))->getInstance()->{FALSE}, $self->{jcaptures}->{preload});
                    $logUtil->putF($self->{jouter}->{commonStrings}->{END}, $self, $self->{jouter}->{FETCH});
                    ($java::lang::Object::jloaded{'org::allbinary::game::score::LastFetchHighScoresFactory'} // java::lang::Object::jload('org::allbinary::game::score::LastFetchHighScoresFactory'))->getInstance()->{highScoresArray} = $self->{jouter}->{highScoresArray};
                    $self->{jcaptures}->{highScoresResultsListener}->setHighScoresArray($self->{jouter}->{highScoresArray});
                } catch ($jexception) {
                    $jexception = java::lang::Throwable::jwrap($jexception);
                    if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
                    $logUtil->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{jouter}->{FETCH}, $e);
                    } else { die $jexception; }
        }
            }
            }
            my $anonymous = 'org::allbinary::game::score::BasicHighScoresFactory::AnonymousN66612'->can('new') ? 'org::allbinary::game::score::BasicHighScoresFactory::AnonymousN66612'->new() : bless({}, 'org::allbinary::game::score::BasicHighScoresFactory::AnonymousN66612'); $anonymous->{jouter} = $self; $anonymous->{jcaptures}->{gameInfo} = $gameInfo; $anonymous->{jcaptures}->{highScoresResultsListener} = $highScoresResultsListener; $anonymous->{jcaptures}->{preload} = $preload; $anonymous
        });
}


sub createHighScoresHelper {
    my ($self) = @_;
    return $self->SUPER::createHighScoresHelper(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::createHighScoresHelper');
        return ($java::lang::Object::jloaded{'org::allbinary::game::score::HighScoresHelper2'} // java::lang::Object::jload('org::allbinary::game::score::HighScoresHelper2'))->new();
}


sub loaded {
    my ($class, $index2) = @_;
        if ($index2 >= 0) {
            return 1;
        }
        return 0;
}

use java::lang::Object ();
use org::allbinary::thread::ARunnable ();
# lazy: use org::allbinary::game::BasicHighScoresGameInfoFactory ();
# lazy: use org::allbinary::game::GameInfo ();
# lazy: use org::allbinary::game::GameType ();
# lazy: use org::allbinary::game::GameTypeFactory ();
# lazy: use org::allbinary::game::score::remote::RemoteHighScores ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::java::bool::BooleanFactory ();
# lazy: use org::allbinary::logic::system::SoftwareInformation ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
# lazy: use org::allbinary::thread::SecondaryThreadPool ();
use org::allbinary::game::score::HighScoresBase ();
# lazy: use org::allbinary::game::score::RecordStoreHighScores ();
# lazy: use org::allbinary::game::score::ScoreComparator ();
# lazy: use org::allbinary::game::score::LastFetchHighScoresFactory ();
# lazy: use org::allbinary::game::score::HighScoresHelper2 ();

1;

