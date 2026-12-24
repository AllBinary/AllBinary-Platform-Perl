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

package org::allbinary::media::audio::NullClip;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $NULL_CONTROL, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::media::audio::NullJ2SEControl'} // java::lang::Object::jload('org::allbinary::media::audio::NullJ2SEControl'))->new(($javax::sound::sampled::BooleanControl::Type // java::lang::Object::jstatic('javax::sound::sampled::BooleanControl', 'Type'))->{MUTE}) };

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


# throws LineUnavailableException
sub open_j4 {
    my ($self, $format, $data, $offset, $bufferSize) = @_;
}


# throws LineUnavailableException, IOException
sub open_j1 {
    my ($self, $stream) = @_;
}


sub getFrameLength {
    my ($self) = @_;
        return 0;
}


sub getMicrosecondLength {
    my ($self) = @_;
        return 0;
}


sub setFramePosition {
    my ($self, $frames) = @_;
}


sub setMicrosecondPosition {
    my ($self, $microseconds) = @_;
}


sub setLoopPoints {
    my ($self, $start, $end) = @_;
}


sub loop {
    my ($self, $count) = @_;
}


sub drain {
    my ($self) = @_;
}


sub flush {
    my ($self) = @_;
}


sub start {
    my ($self) = @_;
}


sub stop {
    my ($self) = @_;
}


sub isRunning {
    my ($self) = @_;
        return 0;
}


sub isActive {
    my ($self) = @_;
        return 0;
}


sub getFormat {
    my ($self) = @_;
        return ($org::allbinary::media::audio::NullAudioFormat::NULL_AUDIO_FORMAT // java::lang::Object::jstatic('org::allbinary::media::audio::NullAudioFormat', 'NULL_AUDIO_FORMAT'));
}


sub getBufferSize {
    my ($self) = @_;
        return 0;
}


sub available {
    my ($self) = @_;
        return 0;
}


sub getFramePosition {
    my ($self) = @_;
        return 0;
}


sub getLongFramePosition {
    my ($self) = @_;
        return 0;
}


sub getMicrosecondPosition {
    my ($self) = @_;
        return 0;
}


sub getLevel {
    my ($self) = @_;
        return 0.0;
}


sub getLineInfo {
    my ($self) = @_;
        return 'javax::sound::sampled::DataLine::Info'->new(ref($self), ($org::allbinary::media::audio::NullAudioFormat::NULL_AUDIO_FORMAT // java::lang::Object::jstatic('org::allbinary::media::audio::NullAudioFormat', 'NULL_AUDIO_FORMAT')));
}


# throws LineUnavailableException
sub open_j0 {
    my ($self) = @_;
}

sub open {
    my ($invocant, @arguments) = @_;
    return open_j4($invocant, @arguments) if scalar(@arguments) == 4;
    return open_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return open_j0($invocant, @arguments) if scalar(@arguments) == 0;
    die "No method open takes " . scalar(@arguments) . " arguments";
}


sub close {
    my ($self) = @_;
}


sub isOpen {
    my ($self) = @_;
        return 0;
}


sub getControls {
    my ($self) = @_;
        return [(undef) x (0)];
}


sub isControlSupported {
    my ($self, $control) = @_;
        return 0;
}


sub getControl {
    my ($self, $control) = @_;
        return $org::allbinary::media::audio::NullClip::NULL_CONTROL;
}


sub addLineListener {
    my ($self, $listener) = @_;
}


sub removeLineListener {
    my ($self, $listener) = @_;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# use java::io::IOException ();
use javax::sound::sampled::AudioFormat ();
use javax::sound::sampled::AudioInputStream ();
# use javax::sound::sampled::BooleanControl ();
use javax::sound::sampled::Clip ();
# use javax::sound::sampled::Control ();
# use javax::sound::sampled::Control ();
# use javax::sound::sampled::DataLine ();
# use javax::sound::sampled::LineListener ();
# use javax::sound::sampled::LineUnavailableException ();
# lazy: use org::allbinary::media::audio::NullJ2SEControl ();
use org::allbinary::media::audio::NullAudioFormat ();

1;

