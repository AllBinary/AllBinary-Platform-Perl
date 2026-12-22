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

package org::allbinary::game::score::remote::RemoteHighScores;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::score::HighScores';

tie our $hashTable, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashtable() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{enumerationUtil} = ($java::lang::Object::jloaded{'org::allbinary::util::EnumerationUtil'} // java::lang::Object::jload('org::allbinary::util::EnumerationUtil'))->getInstance();
    $self->{abeClientInformation} = undef unless exists $self->{abeClientInformation};
    $self->{softwareInformation} = undef unless exists $self->{softwareInformation};
    $self->{ascending} = undef unless exists $self->{ascending};
    $self->{ASCENDING} = "ASCENDING";
}


sub new {
    my ($class, $abeClientInformation, $softwareInformation, $gameInfo, $heading, $columnTwoHeading, $ascending, $preload) = @_;
    my $self = $class->SUPER::new(java::lang::Object::jstring($gameInfo), $heading, $columnTwoHeading);
    _init_fields($self);
        # super(...) made $self above
        $self->{abeClientInformation} = $abeClientInformation;
        $self->{softwareInformation} = $softwareInformation;
        $self->setAscending($ascending);
        if ($preload) {
            ($java::lang::Object::jloaded{'org::allbinary::game::score::remote::RemoteHighScoresProcessorFactory'} // java::lang::Object::jload('org::allbinary::game::score::remote::RemoteHighScoresProcessorFactory'))->getInstance()->process($self, $self->{abeClientInformation}, $gameInfo);
        }
    return $self;
}


sub getInstance {
    my ($class, $abeClientInformation, $softwareInformation, $gameInfo, $heading, $columnTwoHeading, $isAscending) = @_;
        return 'org::allbinary::game::score::remote::RemoteHighScores'->getInstancePreload($abeClientInformation, $softwareInformation, $gameInfo, $heading, $columnTwoHeading, $isAscending, 1);
}


sub getInstancePreload {
    my ($class, $abeClientInformation, $softwareInformation, $gameInfo, $heading, $columnTwoHeading, $isAscending, $preload) = @_;
        my $logUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
        try {
            my $highScores = $org::allbinary::game::score::remote::RemoteHighScores::hashTable->get($gameInfo);
            if (!defined($highScores)) {
                $highScores = 'org::allbinary::game::score::remote::RemoteHighScores'->new($abeClientInformation, $softwareInformation, $gameInfo, $heading, $columnTwoHeading, $isAscending, $preload);
                $org::allbinary::game::score::remote::RemoteHighScores::hashTable->put($gameInfo, $highScores);
            }
            return $highScores;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            $logUtil->put($commonStrings->{EXCEPTION}, ($java::lang::Object::jloaded{'org::allbinary::game::score::RemoteErrorHighScoresSingletonFactory'} // java::lang::Object::jload('org::allbinary::game::score::RemoteErrorHighScoresSingletonFactory'))->getInstance(), $commonStrings->{GET_INSTANCE}, $e);
            return ($java::lang::Object::jloaded{'org::allbinary::game::score::RemoteErrorHighScoresSingletonFactory'} // java::lang::Object::jload('org::allbinary::game::score::RemoteErrorHighScoresSingletonFactory'))->getInstance();
            } else { die $jexception; }}
}


sub addHighScore {
    my ($self, $newHighScore) = @_;
    return $self->SUPER::addHighScore(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::score::HighScore'))) && __PACKAGE__->can('SUPER::addHighScore');
        ($java::lang::Object::jloaded{'org::allbinary::game::score::remote::RemoteHighScoresSubmissionProcessorFactory'} // java::lang::Object::jload('org::allbinary::game::score::remote::RemoteHighScoresSubmissionProcessorFactory'))->getInstance()->process($self, $self->{abeClientInformation}, $newHighScore);
}


sub update {
    my ($self, $hashtable) = @_;
    return $self->SUPER::update(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::util::ABHashtable'))) && __PACKAGE__->can('SUPER::update');
        $self->getList()->clear();
        my $vector = $hashtable->get(($java::lang::Object::jloaded{'org::allbinary::game::score::remote::RemoteHighScoresData'} // java::lang::Object::jload('org::allbinary::game::score::remote::RemoteHighScoresData'))->getInstance()->{HIGH_SCORES});
        if (defined($vector)) {
            my $size = $vector->size();
            for (my $index = 0; $index < $size; $index++) {
                my $highScoreVector = $vector->get($index);
                my $displayName = $highScoreVector->get(0);
                my $score = $highScoreVector->get(1);
                my $longScore = java::lang::Object::jparse_int($score);
                my $highScore = ($java::lang::Object::jloaded{'org::allbinary::game::score::HighScore'} // java::lang::Object::jload('org::allbinary::game::score::HighScore'))->new(-1, $displayName, undef, $longScore);
                $self->getList()->add($highScore);
            }
        } else {
            my $NEXT_ELEMENT = java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonLabels'} // java::lang::Object::jload('org::allbinary::string::CommonLabels'))->getInstance()->{NEXT})->append("Element: "));
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            my $enumeration = $hashtable->elements();
            my $nextElement = undef;
            while ($self->{enumerationUtil}->hasMoreElements($enumeration)) {
                $nextElement = $self->{enumerationUtil}->nextElement($enumeration);
                $self->{logUtil}->putF(($NEXT_ELEMENT // 'null') . ($nextElement // 'null'), $self, $commonStrings->{PROCESS});
            }
        }
}


sub setAscending {
    my ($self, $ascending) = @_;
    return $self->SUPER::setAscending(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setAscending');
        $self->{ascending} = $ascending;
}


sub getAscending {
    my ($self) = @_;
    return $self->SUPER::getAscending(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getAscending');
        return $self->{ascending};
}


sub getSoftwareInformation {
    my ($self) = @_;
    return $self->SUPER::getSoftwareInformation(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getSoftwareInformation');
        return $self->{softwareInformation};
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use java::util::Enumeration ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::game::GameInfo ();
# lazy: use org::allbinary::game::score::HighScore ();
use org::allbinary::game::score::HighScores ();
# lazy: use org::allbinary::game::score::RemoteErrorHighScoresSingletonFactory ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::system::SoftwareInformation ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
# lazy: use org::allbinary::string::CommonLabels ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::util::ABHashtable ();
# lazy: use org::allbinary::util::EnumerationUtil ();
# lazy: use org::allbinary::game::score::remote::RemoteHighScoresProcessorFactory ();
# lazy: use org::allbinary::game::score::remote::RemoteHighScoresSubmissionProcessorFactory ();
# lazy: use org::allbinary::game::score::remote::RemoteHighScoresData ();

1;

