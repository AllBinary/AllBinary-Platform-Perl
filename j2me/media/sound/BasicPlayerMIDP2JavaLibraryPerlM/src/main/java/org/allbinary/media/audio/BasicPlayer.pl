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

#BasicPlayerMIDP2JavaLibrary
package org::allbinary::media::audio::BasicPlayer;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','javax::microedition::media::Player','org::allbinary::media::audio::TimeBaseInterface','org::allbinary::media::audio::Controllable2';

our $CONTROL_TYPE = "ToneControl";

sub _init_fields {
    my ($self) = @_;
    $self->{listenersList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    $self->{timeBase} = undef unless exists $self->{timeBase};
    $self->{stateP} = 0 unless exists $self->{stateP};
    $self->{loopCountP} = 0 unless exists $self->{loopCountP};
}


sub new {
    my ($class) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
        $self->setLoopCount(0);
        $self->setState(($javax::microedition::media::Player::UNREALIZED // java::lang::Object::jstatic('javax::microedition::media::Player', 'UNREALIZED')));
    return $self;
}


sub getContentType {
    my ($self) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
}


sub getControl {
    my ($self, $controlType) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::media::audio::NullControl'} // java::lang::Object::jload('org::allbinary::media::audio::NullControl'))->new();
}


sub getControls {
    my ($self) = @_;
        return [(undef) x (0)];
}


sub close {
    my ($self) = @_;
}


sub addPlayerListener {
    my ($self, $playerListener) = @_;
        if (!($self->{listenersList}->contains($playerListener))) {
            $self->{listenersList}->add($playerListener);
        }
}


sub removePlayerListener {
    my ($self, $playerListener) = @_;
        $self->{listenersList}->remove($playerListener);
}


sub getState {
    my ($self) = @_;
        return unpack('l', pack('L', ($self->{stateP}) & 0xffffffff));
}


sub setState {
    my ($self, $state) = @_;
        $self->{stateP} = $state;
}


sub getDuration {
    my ($self) = @_;
        return 0;
}


sub getMediaTime {
    my ($self) = @_;
        return 0;
}


sub getTimeBase {
    my ($self) = @_;
        return $self->{timeBase};
}


sub setTimeBase {
    my ($self, $timeBase) = @_;
        $self->{timeBase} = $timeBase;
}


sub deallocate {
    my ($self) = @_;
}


# throws MediaException
sub prefetch {
    my ($self) = @_;
}


# throws MediaException
sub realize {
    my ($self) = @_;
}


sub setLoopCount {
    my ($self, $count) = @_;
        $self->{loopCountP} = $count;
}


sub getLoopCount {
    my ($self) = @_;
        return unpack('l', pack('L', ($self->{loopCountP}) & 0xffffffff));
}


# throws MediaException
sub setMediaTime {
    my ($self, $now) = @_;
        return 0;
}


# throws MediaException
sub start {
    my ($self) = @_;
        $self->setState(($javax::microedition::media::Player::STARTED // java::lang::Object::jstatic('javax::microedition::media::Player', 'STARTED')));
}


# throws MediaException
sub stop {
    my ($self) = @_;
        $self->setState(($javax::microedition::media::Player::PREFETCHED // java::lang::Object::jstatic('javax::microedition::media::Player', 'PREFETCHED')));
}


sub setVolume {
    my ($self, $leftVolume, $rightVolume) = @_;
}

use java::lang::Object ();
# lazy: use javax::microedition::media::Control ();
# lazy: use javax::microedition::media::MediaException ();
use javax::microedition::media::Player ();
# lazy: use javax::microedition::media::PlayerListener ();
# lazy: use javax::microedition::media::TimeBase ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
use org::allbinary::media::audio::TimeBaseInterface ();
use org::allbinary::media::audio::Controllable2 ();
# lazy: use org::allbinary::media::audio::NullControl ();

1;

