# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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

package org::allbinary::game::score::HighScoresHelperBase;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::game::score::HighScoresHelperBaseInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{highScoresArrayP} = ($java::lang::Object::jloaded{'org::allbinary::game::score::LastFetchHighScoresFactory'} // java::lang::Object::jload('org::allbinary::game::score::LastFetchHighScoresFactory'))->getInstance()->{highScoresArray};
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub setHighScoresArray {
    my ($self, $highScoresArrayP) = @_;
        if (defined($highScoresArrayP)) {
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($commonStrings->{START})->appendint(scalar(@{$highScoresArrayP}))), $self, "setHighScoresArray");
        } else {
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            $self->{logUtil}->putF($commonStrings->{START}, $self, "setHighScoresArray");
        }
        $self->{highScoresArrayP} = $highScoresArrayP;
}


sub getNextHighScores {
    my ($self) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::game::score::NullHighScoresSingletonFactory'} // java::lang::Object::jload('org::allbinary::game::score::NullHighScoresSingletonFactory'))->getInstance();
}


sub isAnyHighScores {
    my ($self) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub setSelectedHighScores {
    my ($self, $selectedHighScores) = @_;
}


sub getSelectedHighScores {
    my ($self) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::game::score::NullHighScoresSingletonFactory'} // java::lang::Object::jload('org::allbinary::game::score::NullHighScoresSingletonFactory'))->getInstance();
}


sub getHighScoresArray {
    my ($self) = @_;
        return $self->{highScoresArrayP};
}


sub selectHighScores {
    my ($self) = @_;
}

use java::lang::Object ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::string::CommonStrings ();
use org::allbinary::game::score::HighScoresHelperBaseInterface ();
# lazy: use org::allbinary::game::score::LastFetchHighScoresFactory ();
# lazy: use org::allbinary::game::score::NullHighScoresSingletonFactory ();

1;

