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
    $self->{highScoresArray} = [(undef) x (1)];
    $self->{TOP} = "Top";
    $self->{SCORES} = "Scores";
    $self->{PERSONAL_HIGH_SCORES} = "Personal Top Scores";
    $self->{FETCH} = "fetchHighScores";
}


sub new {
    my ($class, $abeClientInformation, $softwareInformation) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{abeClientInformation} = $abeClientInformation;
    return $self;
}


sub fetchHighScores {
    my ($self, $gameInfo, $highScoresResultsListener) = @_;
    return $self->SUPER::fetchHighScores(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::GameInfo'))) && __PACKAGE__->can('SUPER::fetchHighScores');
        $self->{logUtil}->putF("Getting Local HighScores", $self, $self->{FETCH});
        $self->fetchHighScoresPreload($gameInfo, $highScoresResultsListener, 1);
}


sub fetchHighScoresPreload {
    my ($self, $gameInfo, $highScoresResultsListener, $preload) = @_;
    return $self->SUPER::fetchHighScoresPreload(@_[1..$#_]) if (@_ != 4 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::GameInfo'))) && __PACKAGE__->can('SUPER::fetchHighScoresPreload');
        try {
            do { my $ja = $self->{highScoresArray}; my $ji = 0; $ja->[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::score::RecordStoreHighScores'} // java::lang::Object::jload('org::allbinary::game::score::RecordStoreHighScores'))->getInstance(do { my $jc = $self->{abeClientInformation}; $jc }, $gameInfo, $self->{TOP}, $self->{PERSONAL_HIGH_SCORES}, $self->{SCORES}, ($java::lang::Object::jloaded{'org::allbinary::game::score::ScoreComparator'} // java::lang::Object::jload('org::allbinary::game::score::ScoreComparator'))->new(1)) };
            $highScoresResultsListener->setHighScoresArray($self->{highScoresArray});
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{FETCH}, $e);
            } else { die $jexception; }}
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
# lazy: use org::allbinary::game::GameInfo ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::system::SoftwareInformation ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
use org::allbinary::game::score::HighScoresBase ();
# lazy: use org::allbinary::game::score::RecordStoreHighScores ();
# lazy: use org::allbinary::game::score::ScoreComparator ();
# lazy: use org::allbinary::game::score::HighScoresHelper2 ();

1;

