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

package org::allbinary::game::score::RecordStoreHighScores;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::score::HighScores';

tie our $hashTable, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashtable() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{platformRecordIdUtil} = ($java::lang::Object::jloaded{'org::allbinary::persistance::PlatformRecordIdUtil'} // java::lang::Object::jload('org::allbinary::persistance::PlatformRecordIdUtil'))->getInstance();
    $self->{tsUtil} = ($java::lang::Object::jloaded{'org::allbinary::TsUtil'} // java::lang::Object::jload('org::allbinary::TsUtil'))->getInstance();
    $self->{RECORD_ID} = "_HS";
    $self->{MAXHIGHSCORES} = 100;
    $self->{gameInfo} = undef unless exists $self->{gameInfo};
    $self->{abeClientInformation} = undef unless exists $self->{abeClientInformation};
    $self->{recordComparatorInterface} = undef unless exists $self->{recordComparatorInterface};
}


sub new {
    my ($class, $abeClientInformation, $gameInfo, $name, $heading, $columnTwoHeading, $recordComparatorInterface) = @_;
    @{$java::lang::Object::jpre{$class}}{'MAXHIGHSCORES'} = (0); my $self = $class->SUPER::new($name, $heading, $columnTwoHeading);
    _init_fields($self);
        # super(...) made $self above
        $self->{abeClientInformation} = $abeClientInformation;
        $self->{gameInfo} = $gameInfo;
        $self->{recordComparatorInterface} = $recordComparatorInterface;
        $self->load();
    return $self;
}


sub getInstance {
    my ($class, $abeClientInformation, $gameInfo, $highScoreName, $heading, $columnTwoHeading, $recordComparatorInterface) = @_;
        my $highScoresCanBeNull = $org::allbinary::game::score::RecordStoreHighScores::hashTable->get($highScoreName);
        if (!defined($highScoresCanBeNull)) {
            my $highScores = 'org::allbinary::game::score::RecordStoreHighScores'->new($abeClientInformation, $gameInfo, $highScoreName, $heading, $columnTwoHeading, $recordComparatorInterface);
            $org::allbinary::game::score::RecordStoreHighScores::hashTable->put($highScores->getName(), $highScores);
            return $highScores;
        }
        return $highScoresCanBeNull;
}


sub getRecordId {
    my ($self, $abeClientInformation) = @_;
    return $self->SUPER::getRecordId(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::system::security::licensing::AbeClientInformationInterface'))) && __PACKAGE__->can('SUPER::getRecordId');
        return $self->{platformRecordIdUtil}->getRecordId($abeClientInformation, java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{UNDERSCORE})->append($self->getName())->append($self->{RECORD_ID})));
}


sub addHighScore {
    my ($self, $newHighScore) = @_;
    return $self->SUPER::addHighScore(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::addHighScore');
        my $recordStore = ($org::allbinary::game::configuration::persistance::NullRecordStore::NULL_RECORD_STORE // java::lang::Object::jstatic('org::allbinary::game::configuration::persistance::NullRecordStore', 'NULL_RECORD_STORE'));
        try {
            $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append("Adding HighScore: ")->appendlong($newHighScore->getScore())), $self, $self->{commonStrings}->{ADD});
            if ($self->isTooManyHighScores()) {
                $self->{logUtil}->putF("Removing Lowest Score", $self, $self->{commonStrings}->{ADD});
                $self->removeLowestHighScore();
            }
            $recordStore = ($java::lang::Object::jloaded{'javax::microedition::rms::RecordStore'} // java::lang::Object::jload('javax::microedition::rms::RecordStore'))->openRecordStore($self->getRecordId($self->{abeClientInformation}), 1);
            my $highScoreBytes = $newHighScore->getAsBytes();
            my $recordId = $recordStore->addRecord($highScoreBytes, 0, scalar(@{$highScoreBytes}));
            $self->load();
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('javax::microedition::rms::RecordStoreException')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{ADD}, $e);
            }
            elsif ($jexception->isa('java::io::IOException')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{ADD}, $e);
            }
            elsif ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{ADD}, $e);
            } else { die $jexception; }} finally {
            try {
                if (defined($recordStore)) {
                    ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put("Closing RecordStore", $self, $self->{commonStrings}->{ADD});
                    $recordStore->closeRecordStore();
                }
            } catch ($jexception) {
                $jexception = java::lang::Throwable::jwrap($jexception);
                if ($jexception->isa('javax::microedition::rms::RecordStoreException')) { my $e = $jexception;
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{ADD}, $e);
                } else { die $jexception; }
        }
        }
}


sub removeLowestHighScore {
    my ($self) = @_;
    return $self->SUPER::removeLowestHighScore(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::removeLowestHighScore');
        my $recordStore = ($org::allbinary::game::configuration::persistance::NullRecordStore::NULL_RECORD_STORE // java::lang::Object::jstatic('org::allbinary::game::configuration::persistance::NullRecordStore', 'NULL_RECORD_STORE'));
        try {
            $recordStore = ($java::lang::Object::jloaded{'javax::microedition::rms::RecordStore'} // java::lang::Object::jload('javax::microedition::rms::RecordStore'))->openRecordStore($self->getRecordId($self->{abeClientInformation}), 1);
            my $recordEnum = $recordStore->enumerateRecords(($org::allbinary::game::configuration::persistance::NullRecordFilter::NULL_RECORD_FILTER // java::lang::Object::jstatic('org::allbinary::game::configuration::persistance::NullRecordFilter', 'NULL_RECORD_FILTER')), ($org::allbinary::game::configuration::persistance::NullRecordComparator::NULL_RECORD_COMPARATOR // java::lang::Object::jstatic('org::allbinary::game::configuration::persistance::NullRecordComparator', 'NULL_RECORD_COMPARATOR')), 1);
            my $scoreComparator = ($self->{recordComparatorInterface});
            my $bestHighScore = ($java::lang::Object::jloaded{'org::allbinary::game::score::HighScore'} // java::lang::Object::jload('org::allbinary::game::score::HighScore'))->new(-1, "none", ($org::allbinary::game::GameInfo::NONE // java::lang::Object::jstatic('org::allbinary::game::GameInfo', 'NONE')), $scoreComparator->getBestScore());
            my $recordAsBytes = undef;
            my $byteArrayInputStream = undef;
            my $inputStream = undef;
            while ($recordEnum->hasNextElement()) {
                my $id = $recordEnum->nextRecordId();
                $recordAsBytes = $self->{tsUtil}->getRecord($recordStore, $id);
                if (defined($recordAsBytes)) {
                    $byteArrayInputStream = 'java::io::ByteArrayInputStream'->new($recordAsBytes);
                    $inputStream = 'java::io::DataInputStream'->new($byteArrayInputStream);
                    my $name = $inputStream->readUTF();
                    my $nextScore = $inputStream->readLong();
                    my $nextCurrentHighScore = ($java::lang::Object::jloaded{'org::allbinary::game::score::HighScore'} // java::lang::Object::jload('org::allbinary::game::score::HighScore'))->new($id, $name, ($org::allbinary::game::GameInfo::NONE // java::lang::Object::jstatic('org::allbinary::game::GameInfo', 'NONE')), $nextScore);
                    if ($self->{recordComparatorInterface}->compare($nextCurrentHighScore->getAsBytes(), $bestHighScore->getAsBytes()) == ($javax::microedition::rms::RecordComparator::FOLLOWS // java::lang::Object::jstatic('javax::microedition::rms::RecordComparator', 'FOLLOWS'))) {
                        $bestHighScore = $nextCurrentHighScore;
                    }
                }
            }
            if ($bestHighScore->getId() != -1) {
                $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append("Removing Lowest HighScore: ")->appendlong($bestHighScore->getScore())), $self, $self->{commonStrings}->{LOAD});
                $recordStore->deleteRecord($bestHighScore->getId());
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('javax::microedition::rms::RecordStoreException')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "removeLowestHighScore", $e);
            }
            elsif ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "removeLowestHighScore", $e);
            } else { die $jexception; }} finally {
            try {
                if (defined($recordStore)) {
                    ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put("Closing RecordStore", $self, "removeLowestHighScore");
                    $recordStore->closeRecordStore();
                }
            } catch ($jexception) {
                $jexception = java::lang::Throwable::jwrap($jexception);
                if ($jexception->isa('javax::microedition::rms::RecordStoreException')) { my $e = $jexception;
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "removeLowestHighScore", $e);
                } else { die $jexception; }
        }
        }
}


sub load {
    my ($self) = @_;
    return $self->SUPER::load(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::load');
        my $recordStore = ($org::allbinary::game::configuration::persistance::NullRecordStore::NULL_RECORD_STORE // java::lang::Object::jstatic('org::allbinary::game::configuration::persistance::NullRecordStore', 'NULL_RECORD_STORE'));
        try {
            $recordStore = ($java::lang::Object::jloaded{'javax::microedition::rms::RecordStore'} // java::lang::Object::jload('javax::microedition::rms::RecordStore'))->openRecordStore($self->getRecordId($self->{abeClientInformation}), 1);
            $self->setList(($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new());
            my $recordEnum = $recordStore->enumerateRecords(($org::allbinary::game::configuration::persistance::NullRecordFilter::NULL_RECORD_FILTER // java::lang::Object::jstatic('org::allbinary::game::configuration::persistance::NullRecordFilter', 'NULL_RECORD_FILTER')), ($org::allbinary::game::configuration::persistance::NullRecordComparator::NULL_RECORD_COMPARATOR // java::lang::Object::jstatic('org::allbinary::game::configuration::persistance::NullRecordComparator', 'NULL_RECORD_COMPARATOR')), 1);
            my $recordAsBytes = undef;
            my $byteArrayInputStream = undef;
            my $inputStream = undef;
            while ($recordEnum->hasNextElement()) {
                my $id = $recordEnum->nextRecordId();
                $recordAsBytes = $self->{tsUtil}->getRecord($recordStore, $id);
                if (defined($recordAsBytes)) {
                    $byteArrayInputStream = 'java::io::ByteArrayInputStream'->new($recordAsBytes);
                    $inputStream = 'java::io::DataInputStream'->new($byteArrayInputStream);
                    try {
                        my $name = $inputStream->readUTF();
                        my $score = $inputStream->readLong();
                        my $newHighScore = ($java::lang::Object::jloaded{'org::allbinary::game::score::HighScore'} // java::lang::Object::jload('org::allbinary::game::score::HighScore'))->new($id, $name, ($org::allbinary::game::GameInfo::NONE // java::lang::Object::jstatic('org::allbinary::game::GameInfo', 'NONE')), $score);
                        my $list = $self->getList();
                        my $size = $list->size();
                        my $lastIndex = $size;
                        for (my $index = 0; $index < $size; $index++) {
                            my $highScore = $list->{objectArray}->[$index];
                            if ($self->{recordComparatorInterface}->compare($newHighScore->getAsBytes(), $highScore->getAsBytes()) == ($javax::microedition::rms::RecordComparator::PRECEDES // java::lang::Object::jstatic('javax::microedition::rms::RecordComparator', 'PRECEDES'))) {
                                $lastIndex = $index;
                                last;
                            }
                        }
                        $list->addAt($lastIndex, $newHighScore);
                    } catch ($jexception) {
                        $jexception = java::lang::Throwable::jwrap($jexception);
                        if ($jexception->isa('java::io::EOFException')) { my $e = $jexception;
                        $self->{logUtil}->put("EOF", $self, $self->{commonStrings}->{LOAD}, $e);
                        die $e;
                        } else { die $jexception; }
                }
                }
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('javax::microedition::rms::RecordStoreNotFoundException')) { my $e = $jexception;
            $self->{logUtil}->put("No High Scores", $self, $self->{commonStrings}->{LOAD}, $e);
            }
            elsif ($jexception->isa('javax::microedition::rms::RecordStoreException')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{UNKNOWN}, $self, $self->{commonStrings}->{LOAD}, $e);
            }
            elsif ($jexception->isa('java::io::IOException')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{UNKNOWN}, $self, $self->{commonStrings}->{LOAD}, $e);
            }
            elsif ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{UNKNOWN}, $self, $self->{commonStrings}->{LOAD}, $e);
            } else { die $jexception; }} finally {
            try {
                if (defined($recordStore)) {
                    ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put("Closing RecordStore", $self, $self->{commonStrings}->{LOAD});
                    $recordStore->closeRecordStore();
                }
            } catch ($jexception) {
                $jexception = java::lang::Throwable::jwrap($jexception);
                if ($jexception->isa('javax::microedition::rms::RecordStoreException')) { my $e = $jexception;
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{LOAD}, $e);
                } else { die $jexception; }
        }
        }
}


sub isTooManyHighScores {
    my ($self) = @_;
    return $self->SUPER::isTooManyHighScores(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isTooManyHighScores');
        if (defined($self->getList()) && $self->getList()->size() < $self->{MAXHIGHSCORES}) {
            return 0;
        } else {
            $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append("HighScores RecordStore Max Reached: ")->appendint($self->{MAXHIGHSCORES})), $self, "isTooManyHighScores");
            return 1;
        }
}


# throws Exception
sub isBestScore {
    my ($self, $newHighScore) = @_;
    return $self->SUPER::isBestScore(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::isBestScore');
        try {
            if (!($self->isTooManyHighScores())) {
                $self->{logUtil}->putF("Slot Available for a High Score", $self, "isBestScore");
                return 1;
            } else {
                my $list = $self->getList();
                my $size = $list->size();
                for (my $index = 0; $index < $size; $index++) {
                    my $highScore = $list->{objectArray}->[$index];
                    if ($self->{recordComparatorInterface}->compare($newHighScore->getAsBytes(), $highScore->getAsBytes()) == ($javax::microedition::rms::RecordComparator::FOLLOWS // java::lang::Object::jstatic('javax::microedition::rms::RecordComparator', 'FOLLOWS'))) {
                        $self->{logUtil}->putF("Obtained a High Score", $self, "isBestScore");
                        return 1;
                    }
                }
            }
            $self->{logUtil}->putF("Not a High Score", $self, "isBestScore");
            return 0;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{ADD}, $e);
            die $e;
            } else { die $jexception; }}
}


sub toString {
    my ($self) = @_;
    return $self->SUPER::toString(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toString');
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append($self->SUPER::toString());
        my $list = $self->getList();
        my $size = $list->size();
        for (my $index = 0; $index < $size; $index++) {
            my $highScore = $list->{objectArray}->[$index];
            $stringBuffer->append($highScore->getScoreString());
            $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{COMMA_SEP});
        }
        return java::lang::Object::jstring($stringBuffer);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use java::io::ByteArrayInputStream ();
use java::io::DataInputStream ();
# use java::io::EOFException ();
# use java::io::IOException ();
use javax::microedition::rms::RecordComparator ();
# lazy: use javax::microedition::rms::RecordEnumeration ();
# lazy: use javax::microedition::rms::RecordStore ();
# lazy: use javax::microedition::rms::RecordStoreException ();
# lazy: use javax::microedition::rms::RecordStoreNotFoundException ();
# lazy: use org::allbinary::TsUtil ();
use org::allbinary::game::GameInfo ();
use org::allbinary::game::configuration::persistance::NullRecordComparator ();
use org::allbinary::game::configuration::persistance::NullRecordFilter ();
use org::allbinary::game::configuration::persistance::NullRecordStore ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::communication::log::PreLogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
# lazy: use org::allbinary::persistance::PlatformRecordIdUtil ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::util::ABHashtable ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
use org::allbinary::game::score::HighScores ();
# lazy: use org::allbinary::game::score::HighScore ();

1;

