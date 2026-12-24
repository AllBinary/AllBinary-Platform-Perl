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

package org::allbinary::game::score::HighScore;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{id} = 0 unless exists $self->{id};
    $self->{name} = undef unless exists $self->{name};
    $self->{gameInfo} = undef unless exists $self->{gameInfo};
    $self->{score} = 0 unless exists $self->{score};
    $self->{scoreString} = undef unless exists $self->{scoreString};
}


sub new {
    my ($class, $id, $name, $gameInfo, $score) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{id} = $id;
        $self->{name} = $name;
        $self->{gameInfo} = $gameInfo;
        $self->{score} = $score;
        $self->{scoreString} = ("" . ($self->{score}));
    return $self;
}


sub getId {
    my ($self) = @_;
        return $self->{id};
}


sub getName {
    my ($self) = @_;
        return $self->{name};
}


sub getScore {
    my ($self) = @_;
        return $self->{score};
}


# throws Exception
sub getAsBytes {
    my ($self) = @_;
        my $byteArrayOutputStream = 'java::io::ByteArrayOutputStream'->new();
        my $outputStream = 'java::io::DataOutputStream'->new($byteArrayOutputStream);
        $outputStream->writeUTF($self->getName());
        $outputStream->writeLong($self->getScore());
        return $byteArrayOutputStream->toByteArray();
}


sub getGameInfo {
    my ($self) = @_;
        return $self->{gameInfo};
}


sub getScoreString {
    my ($self) = @_;
        return $self->{scoreString};
}


sub setName {
    my ($self, $name) = @_;
        $self->{name} = $name;
}


sub toString {
    my ($self) = @_;
        my $commonSeps = ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance();
        return java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($self->{name})->append($commonSeps->{COLON})->appendlong($self->{score})->append($commonSeps->{FORWARD_SLASH})->append($self->{scoreString}));
}

use java::lang::Object ();
use java::io::ByteArrayOutputStream ();
use java::io::DataOutputStream ();
# lazy: use org::allbinary::game::GameInfo ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::string::CommonSeps ();

1;

