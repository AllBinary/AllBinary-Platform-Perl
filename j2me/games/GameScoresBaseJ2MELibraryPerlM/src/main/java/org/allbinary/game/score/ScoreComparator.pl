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

package org::allbinary::game::score::ScoreComparator;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','javax::microedition::rms::RecordComparator';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{isHighestBest} = 0 unless exists $self->{isHighestBest};
}


sub new {
    my ($class, $isHighestBest) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
        $self->{isHighestBest} = $isHighestBest;
    return $self;
}


sub getBestScore {
    my ($self) = @_;
        return ($self->{isHighestBest} ? 9223372036854775807 : 0);
}


sub compare {
    my ($self, $recordOne, $recordTwo) = @_;
        my $byteArrayInputStreamOne = 'java::io::ByteArrayInputStream'->new($recordOne);
        my $inputStreamOne = 'java::io::DataInputStream'->new($byteArrayInputStreamOne);
        my $byteArrayInputStreamTwo = 'java::io::ByteArrayInputStream'->new($recordTwo);
        my $inputStreamTwo = 'java::io::DataInputStream'->new($byteArrayInputStreamTwo);
        my $scoreOne = 0;
        my $scoreTwo = 0;
        try {
            $inputStreamOne->readUTF();
            $inputStreamTwo->readUTF();
            $scoreOne = $inputStreamOne->readLong();
            $scoreTwo = $inputStreamTwo->readLong();
        } catch ($e) {
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            $self->{logUtil}->put($commonStrings->{EXCEPTION}, $self, "compare", $e);
        }
        if ($self->{isHighestBest}) {
            return unpack('l', pack('L', ($self->getHighTooLow($scoreOne, $scoreTwo)) & 0xffffffff));
        } else {
            return unpack('l', pack('L', ($self->getLowTooHigh($scoreOne, $scoreTwo)) & 0xffffffff));
        }
}


sub getHighTooLow {
    my ($self, $scoreOne, $scoreTwo) = @_;
        if ($scoreOne > $scoreTwo) {
            return unpack('l', pack('L', (($javax::microedition::rms::RecordComparator::PRECEDES // java::lang::Object::jstatic('javax::microedition::rms::RecordComparator', 'PRECEDES'))) & 0xffffffff));
        } elsif ($scoreOne < $scoreTwo) {
            return unpack('l', pack('L', (($javax::microedition::rms::RecordComparator::FOLLOWS // java::lang::Object::jstatic('javax::microedition::rms::RecordComparator', 'FOLLOWS'))) & 0xffffffff));
        } else {
            return unpack('l', pack('L', (($javax::microedition::rms::RecordComparator::EQUIVALENT // java::lang::Object::jstatic('javax::microedition::rms::RecordComparator', 'EQUIVALENT'))) & 0xffffffff));
        }
}


sub getLowTooHigh {
    my ($self, $scoreOne, $scoreTwo) = @_;
        if ($scoreOne < $scoreTwo) {
            return unpack('l', pack('L', (($javax::microedition::rms::RecordComparator::PRECEDES // java::lang::Object::jstatic('javax::microedition::rms::RecordComparator', 'PRECEDES'))) & 0xffffffff));
        } elsif ($scoreOne > $scoreTwo) {
            return unpack('l', pack('L', (($javax::microedition::rms::RecordComparator::FOLLOWS // java::lang::Object::jstatic('javax::microedition::rms::RecordComparator', 'FOLLOWS'))) & 0xffffffff));
        } else {
            return unpack('l', pack('L', (($javax::microedition::rms::RecordComparator::EQUIVALENT // java::lang::Object::jstatic('javax::microedition::rms::RecordComparator', 'EQUIVALENT'))) & 0xffffffff));
        }
}

use java::lang::Object ();
use java::io::ByteArrayInputStream ();
use java::io::DataInputStream ();
# use java::io::EOFException ();
# use java::io::IOException ();
use javax::microedition::rms::RecordComparator ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::string::CommonStrings ();

1;

