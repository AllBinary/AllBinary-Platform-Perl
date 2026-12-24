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

package org::allbinary::game::score::displayable::HighScoreUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::game::score::HighScoresResultsListener';

tie our $SUBMIT_TEXTBOX_COMMAND, 'java::lang::LazyStatic', sub { 'javax::microedition::lcdui::Command'->new("Submit", ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, ($javax::microedition::lcdui::Command::SCREEN // java::lang::Object::jstatic('javax::microedition::lcdui::Command', 'SCREEN')), 1) };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{highScoresFactoryInterface} = undef unless exists $self->{highScoresFactoryInterface};
    $self->{highScoresArray} = undef unless exists $self->{highScoresArray};
    $self->{highScore} = undef unless exists $self->{highScore};
    $self->{abeClientInformation} = undef unless exists $self->{abeClientInformation};
    $self->{gameInfo} = undef unless exists $self->{gameInfo};
    $self->{highScoresHelper} = undef unless exists $self->{highScoresHelper};
    $self->{firstTime} = 1;
}


sub new {
    my ($class, $highScoresFactoryInterface, $highScoresHelper, $abeClientInformation, $gameInfo, $cmdListener, $name, $highScore) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{highScoresFactoryInterface} = $highScoresFactoryInterface;
        $self->{highScoresHelper} = $highScoresHelper;
        $self->{highScoresArray} = $self->{highScoresHelper}->getHighScoresArray();
        $self->{highScore} = $highScore;
        $self->{abeClientInformation} = $abeClientInformation;
        $self->{gameInfo} = $gameInfo;
    return $self;
}


sub setHighScoresArray {
    my ($self, $highScoresArray) = @_;
        $self->{highScoresArray} = $highScoresArray;
        $self->{firstTime} = 0;
        $self->saveHighScore();
}


sub update {
    my ($self, $name) = @_;
        ($java::lang::Object::jloaded{'org::allbinary::game::score::HighScoreNamePersistanceSingleton'} // java::lang::Object::jload('org::allbinary::game::score::HighScoreNamePersistanceSingleton'))->getInstance()->save($self->{abeClientInformation}, $self->{gameInfo}, $name);
        $self->{highScore}->setName($name);
}


sub saveHighScore {
    my ($self) = @_;
        $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($self->{commonStrings}->{START})->append(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->toString($self->{highScore}))), $self, "saveHighScore");
        my $size = scalar(@{$self->{highScoresArray}});
        if ($self->{firstTime} && $size == 0) {
            $self->{logUtil}->putF("Games canvas did not give us any HighScores", $self, "saveHighScore");
            $self->{highScoresFactoryInterface}->fetchHighScores($self->{gameInfo}, $self);
            return;
        }
        my $highScores = undef;
        my $highScoresAsString = undef;
        for (my $index = 0; $index < $size; $index++) {
            $highScores = $self->{highScoresArray}->[$index];
            $highScores->addHighScore($self->{highScore});
            $highScoresAsString = java::lang::Object::jstring($highScores);
            $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append("Added/Adding Score: ")->append($highScoresAsString)), $self, "saveHighScore");
        }
        $self->{highScoresHelper}->setHighScoresArray($self->{highScoresArray});
}


sub submit {
    my ($self, $myCanvas) = @_;
        my $commandListener = $myCanvas->getCustomCommandListener();
        $commandListener->commandAction($org::allbinary::game::score::displayable::HighScoreUtil::SUBMIT_TEXTBOX_COMMAND, $myCanvas);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use javax::microedition::lcdui::Command ();
# lazy: use javax::microedition::lcdui::CommandListener ();
# lazy: use org::allbinary::game::GameInfo ();
# lazy: use org::allbinary::game::score::HighScore ();
# lazy: use org::allbinary::game::score::HighScoreNamePersistanceSingleton ();
# lazy: use org::allbinary::game::score::HighScores ();
# lazy: use org::allbinary::game::score::HighScoresFactoryInterface ();
# lazy: use org::allbinary::game::score::HighScoresHelperBaseInterface ();
use org::allbinary::game::score::HighScoresResultsListener ();
# lazy: use org::allbinary::graphics::displayable::MyCanvas ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
# lazy: use org::allbinary::string::CommonStrings ();

1;

