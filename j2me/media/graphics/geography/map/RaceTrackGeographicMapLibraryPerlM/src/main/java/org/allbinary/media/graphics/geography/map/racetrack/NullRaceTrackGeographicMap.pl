# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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

package org::allbinary::media::graphics::geography::map::racetrack::NullRaceTrackGeographicMap;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMapInterface';

tie our $NULL_RACE_TRACK_GEOGRAPHIC_MAP, 'java::lang::LazyStatic', sub { 'org::allbinary::media::graphics::geography::map::racetrack::NullRaceTrackGeographicMap'->new() };

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


sub getId {
    my ($self) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub getName {
    my ($self) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub reset {
    my ($self) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub getAllBinaryTiledLayer {
    my ($self) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


# throws Exception
sub getCellPositionsAt {
    my ($self, $layer, $currentCellPositionArray, $cellPositionArray) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


# throws Exception
sub getCellPositionAtXY {
    my ($self, $x, $y) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


# throws Exception
sub getCellPositionAtXYNoThrow {
    my ($self, $x, $y) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub getCellTypeFromMapCellTypeInt {
    my ($self, $cellTypeId) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


# throws Exception
sub getCellTypeAtXY {
    my ($self, $x, $y) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


# throws Exception
sub getCellTypeAt {
    my ($self, $geographicMapCellPosition) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub getGeographicMapCellPositionFactory {
    my ($self) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub getGeographicMapCellPositionFactoryInterface {
    my ($self) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub getForegroundBasicColor {
    my ($self) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub getBackgroundBasicColor {
    my ($self) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub getRaceTrackInfo {
    my ($self) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub setRaceTrackInfo {
    my ($self, $aRaceTrackInfo) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub getRaceTrackData {
    my ($self) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub setRaceTrackData {
    my ($self, $raceTrackData) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::game::layer::AllBinaryTiledLayer ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::layer::Layer ();
# lazy: use org::allbinary::media::graphics::geography::map::BasicGeographicMapCellPositionFactory ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellPosition ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellPositionFactoryInterface ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellType ();
use org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMapInterface ();

1;

