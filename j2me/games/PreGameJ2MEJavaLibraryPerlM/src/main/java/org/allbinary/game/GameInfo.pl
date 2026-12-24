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

package org::allbinary::game::GameInfo;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $NONE, 'java::lang::LazyStatic', sub { 'org::allbinary::game::GameInfo'->new(($java::lang::Object::jloaded{'org::allbinary::game::GameTypeFactory'} // java::lang::Object::jload('org::allbinary::game::GameTypeFactory'))->getInstance()->{NONE}, ($org::allbinary::game::GameMode::NONE // java::lang::Object::jstatic('org::allbinary::game::GameMode', 'NONE')), ($java::lang::Object::jloaded{'org::allbinary::game::PlayerTypesFactory'} // java::lang::Object::jload('org::allbinary::game::PlayerTypesFactory'))->getInstance()->{PLAYER_TYPE_ONE}, -1, -1) };
our $LEVEL_NAME = "LEVEL";

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{gameInfoData} = ($java::lang::Object::jloaded{'org::allbinary::game::GameInfoData'} // java::lang::Object::jload('org::allbinary::game::GameInfoData'))->getInstance();
    $self->{gameType} = undef unless exists $self->{gameType};
    $self->{gameMode} = undef unless exists $self->{gameMode};
    $self->{playerType} = undef unless exists $self->{playerType};
    $self->{highestLevel} = 0 unless exists $self->{highestLevel};
    $self->{currentLevel} = 0 unless exists $self->{currentLevel};
    $self->{NEW_LEVEL} = "New Level: ";
    $self->{SET_CURRENT_LEVEL} = "setCurrentLevel";
    $self->{NEXT_GAME_LEVEL} = "nextGameLevel";
}


sub new {
    my ($class, $gameType, $gameMode, $playerType, $highestLevel, $currentLevel) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{gameType} = $gameType;
        $self->{gameMode} = $gameMode;
        $self->setHighestLevel($highestLevel);
        $self->{currentLevel} = $currentLevel;
        $self->{playerType} = $playerType;
    return $self;
}


sub getGameType {
    my ($self) = @_;
        return $self->{gameType};
}


sub getGameMode {
    my ($self) = @_;
        return $self->{gameMode};
}


sub getPlayerType {
    my ($self) = @_;
        return $self->{playerType};
}


sub getHighestLevel {
    my ($self) = @_;
        return $self->{highestLevel};
}


sub setHighestLevel {
    my ($self, $highestLevel) = @_;
        $self->{highestLevel} = $highestLevel;
}


sub getCurrentLevel {
    my ($self) = @_;
        return $self->{currentLevel};
}


sub setCurrentLevel {
    my ($self, $currentLevel) = @_;
        $self->{currentLevel} = $currentLevel;
        $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($self->{NEW_LEVEL})->appendint($self->getCurrentLevel())), $self, $self->{SET_CURRENT_LEVEL});
}


sub nextGameLevel {
    my ($self) = @_;
        if ($self->getCurrentLevel() < $self->getHighestLevel()) {
            (++$self->{currentLevel} > 2147483647 && ($self->{currentLevel} = -2147483648));
        }
        $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonLabels'} // java::lang::Object::jload('org::allbinary::string::CommonLabels'))->getInstance()->{NEXT})->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{SPACE})->append($self->{NEW_LEVEL})->appendint($self->getCurrentLevel())), $self, $self->{NEXT_GAME_LEVEL});
}


sub previousGameLevel {
    my ($self) = @_;
        if ($self->getCurrentLevel() > 1) {
            (--$self->{currentLevel} < -2147483648 && ($self->{currentLevel} = 2147483647));
        }
}


sub isLastLevel {
    my ($self) = @_;
        if ($self->getCurrentLevel() >= $self->getHighestLevel()) {
            return 1;
        } else {
            return 0;
        }
}


sub toHashtable {
    my ($self) = @_;
        my $hashtable = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashtable();
        $hashtable->put($self->{gameInfoData}->{GAME_TYPE}, java::lang::Object::jstring($self->getGameType()));
        $hashtable->put($self->{gameInfoData}->{GAME_MODE}, java::lang::Object::jstring($self->{gameMode}));
        $hashtable->put($self->{gameInfoData}->{PLAYER_TYPE}, java::lang::Object::jstring($self->{playerType}));
        $hashtable->put($self->{gameInfoData}->{HIGHEST_LEVEL}, ("" . ($self->getHighestLevel())));
        $hashtable->put($self->{gameInfoData}->{CURRENT_LEVEL}, ("" . ($self->{currentLevel})));
        return $hashtable;
}


sub toString {
    my ($self) = @_;
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        my $commonSeps = ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance();
        $stringBuffer->append($self->{gameInfoData}->{GAME_TYPE});
        $stringBuffer->append($commonSeps->{EQUALS});
        $stringBuffer->append(java::lang::Object::jstring($self->getGameType()));
        $stringBuffer->append($commonSeps->{COMMA_SEP});
        $stringBuffer->append($self->{gameInfoData}->{GAME_MODE});
        $stringBuffer->append($commonSeps->{EQUALS});
        $stringBuffer->append(java::lang::Object::jstring($self->{gameMode}));
        $stringBuffer->append($commonSeps->{COMMA_SEP});
        $stringBuffer->append($self->{gameInfoData}->{PLAYER_TYPE});
        $stringBuffer->append($commonSeps->{EQUALS});
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->toString($self->{playerType}));
        $stringBuffer->append($commonSeps->{COMMA_SEP});
        $stringBuffer->append($self->{gameInfoData}->{HIGHEST_LEVEL});
        $stringBuffer->append($commonSeps->{EQUALS});
        $stringBuffer->appendint($self->getHighestLevel());
        $stringBuffer->append($commonSeps->{COMMA_SEP});
        $stringBuffer->append($self->{gameInfoData}->{CURRENT_LEVEL});
        $stringBuffer->append($commonSeps->{EQUALS});
        $stringBuffer->appendint($self->{currentLevel});
        return java::lang::Object::jstring($stringBuffer);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::string::CommonLabels ();
# lazy: use org::allbinary::util::ABHashtable ();
# lazy: use org::allbinary::game::GameTypeFactory ();
use org::allbinary::game::GameMode ();
# lazy: use org::allbinary::game::PlayerTypesFactory ();
# lazy: use org::allbinary::game::GameInfoData ();

1;

