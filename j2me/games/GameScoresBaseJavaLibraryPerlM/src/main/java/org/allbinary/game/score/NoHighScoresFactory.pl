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

package org::allbinary::game::score::NoHighScoresFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::score::HighScoresBase';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::game::score::NoHighScoresFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{NO_HIGH_SCORES} = [(undef) x (0)];
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::score::NoHighScoresFactory::instance;
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
    return $self;
}


sub fetchHighScores {
    my ($self, $gameInfo, $highScoresResultsListener) = @_;
    return $self->SUPER::fetchHighScores(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::GameInfo'))) && __PACKAGE__->can('SUPER::fetchHighScores');
        $self->{logUtil}->putF("Getting No HighScores", $self, "fetchHighScores");
        $highScoresResultsListener->setHighScoresArray($self->{NO_HIGH_SCORES});
}


sub createHighScoresHelper {
    my ($self) = @_;
    return $self->SUPER::createHighScoresHelper(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::createHighScoresHelper');
        return ($java::lang::Object::jloaded{'org::allbinary::game::score::HighScoresHelperBase'} // java::lang::Object::jload('org::allbinary::game::score::HighScoresHelperBase'))->new();
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::game::GameInfo ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::game::score::HighScoresBase ();
# lazy: use org::allbinary::game::score::HighScoresHelperBase ();

1;

