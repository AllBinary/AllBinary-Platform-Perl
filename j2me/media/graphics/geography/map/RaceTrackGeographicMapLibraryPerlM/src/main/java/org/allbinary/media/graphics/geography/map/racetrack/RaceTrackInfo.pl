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

package org::allbinary::media::graphics::geography::map::racetrack::RaceTrackInfo;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{id} = undef unless exists $self->{id};
    $self->{name} = undef unless exists $self->{name};
    $self->{raceTrackFrictionProperties} = undef unless exists $self->{raceTrackFrictionProperties};
    $self->{foregroundBasicColor} = undef unless exists $self->{foregroundBasicColor};
    $self->{backgroundBasicColor} = undef unless exists $self->{backgroundBasicColor};
    $self->{qualifyTime} = undef unless exists $self->{qualifyTime};
    $self->{worstContinuePosition} = undef unless exists $self->{worstContinuePosition};
    $self->{totalLaps} = undef unless exists $self->{totalLaps};
}


sub new {
    my ($class, $id, $name, $raceTrackFrictionProperties, $foregroundBasicColor, $backgroundBasicColor, $qualifyTime, $worstContinuePosition, $totalLaps) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
        $self->{id} = $id;
        $self->{name} = $name;
        $self->{raceTrackFrictionProperties} = $raceTrackFrictionProperties;
        $self->{backgroundBasicColor} = $backgroundBasicColor;
        $self->{foregroundBasicColor} = $foregroundBasicColor;
        $self->{qualifyTime} = $qualifyTime;
        $self->{worstContinuePosition} = $worstContinuePosition;
        $self->{totalLaps} = $totalLaps;
    return $self;
}


sub getId {
    my ($self) = @_;
        return $self->{id};
}


sub setId {
    my ($self, $id) = @_;
        $self->{id} = $id;
}


sub getName {
    my ($self) = @_;
        return $self->{name};
}


sub setName {
    my ($self, $name) = @_;
        $self->{name} = $name;
}


sub getQualifyTime {
    my ($self) = @_;
        return unpack('l', pack('L', ($self->{qualifyTime}) & 0xffffffff));
}


sub setQualifyTime {
    my ($self, $qualifyTime) = @_;
        $self->{qualifyTime} = $qualifyTime;
}


sub getWorstContinuePosition {
    my ($self) = @_;
        return unpack('l', pack('L', ($self->{worstContinuePosition}) & 0xffffffff));
}


sub setWorstContinuePosition {
    my ($self, $worstContinuePosition) = @_;
        $self->{worstContinuePosition} = $worstContinuePosition;
}


sub getTotalLaps {
    my ($self) = @_;
        return unpack('l', pack('L', ($self->{totalLaps}) & 0xffffffff));
}


sub setTotalLaps {
    my ($self, $totalLaps) = @_;
        $self->{totalLaps} = $totalLaps;
}


sub getForegroundBasicColor {
    my ($self) = @_;
        return $self->{foregroundBasicColor};
}


sub setForegroundBasicColor {
    my ($self, $foregroundBasicColor) = @_;
        $self->{foregroundBasicColor} = $foregroundBasicColor;
}


sub getBackgroundBasicColor {
    my ($self) = @_;
        return $self->{backgroundBasicColor};
}


sub setBackgroundBasicColor {
    my ($self, $backgroundBasicColor) = @_;
        $self->{backgroundBasicColor} = $backgroundBasicColor;
}


sub getRaceTrackFrictionProperties {
    my ($self) = @_;
        return $self->{raceTrackFrictionProperties};
}


sub setRaceTrackFrictionProperties {
    my ($self, $raceTrackFrictionProperties) = @_;
        $self->{raceTrackFrictionProperties} = $raceTrackFrictionProperties;
}

use java::lang::Object ();
use org::allbinary::graphics::color::BasicColor ();

1;

