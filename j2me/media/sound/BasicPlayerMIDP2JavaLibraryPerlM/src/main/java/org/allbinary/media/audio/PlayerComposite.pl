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

#BasicPlayerMIDP2
package org::allbinary::media::audio::PlayerComposite;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','javax::microedition::media::Controllable','javax::microedition::media::Player';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{player} = undef unless exists $self->{player};
    $self->{timeElapsedHelper} = ($java::lang::Object::jloaded{'org::allbinary::time::TimeDelayHelper'} // java::lang::Object::jload('org::allbinary::time::TimeDelayHelper'))->new(0);
    $self->{gameTickTimeDelayHelper} = ($java::lang::Object::jloaded{'org::allbinary::time::GameTickTimeDelayHelperFactory'} // java::lang::Object::jload('org::allbinary::time::GameTickTimeDelayHelperFactory'))->getInstance();
}


sub new {
    my ($class, $player, $repeatTime) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{player} = $player;
        $self->{timeElapsedHelper}->{delay} = $repeatTime;
    return $self;
}


sub addPlayerListener {
    my ($self, $playerListener) = @_;
        $self->{player}->addPlayerListener($playerListener);
}


sub removePlayerListener {
    my ($self, $playerListener) = @_;
        $self->{player}->removePlayerListener($playerListener);
}


sub close {
    my ($self) = @_;
        $self->{player}->close();
}


sub deallocate {
    my ($self) = @_;
        $self->{player}->deallocate();
}


sub getContentType {
    my ($self) = @_;
        return $self->{player}->getContentType();
}


sub getDuration {
    my ($self) = @_;
        return $self->{player}->getDuration();
}


sub getMediaTime {
    my ($self) = @_;
        return $self->{player}->getMediaTime();
}


sub getTimeBase {
    my ($self) = @_;
        return ($self->{player})->getTimeBase();
}


# throws MediaException
sub setTimeBase {
    my ($self, $timeBase) = @_;
        ($self->{player})->setTimeBase($timeBase);
}


sub prefetch {
    my ($self) = @_;
        try {
            $self->{player}->prefetch();
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "prefetch", $e);
            } else { die $jexception; }}
}


sub realize {
    my ($self) = @_;
        try {
            $self->{player}->realize();
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "realize", $e);
            } else { die $jexception; }}
}


sub getState {
    my ($self) = @_;
        return $self->{player}->getState();
}


sub setLoopCount {
    my ($self, $count) = @_;
        $self->{player}->setLoopCount($count);
}


sub setMediaTime {
    my ($self, $now) = @_;
        try {
            return $self->{player}->setMediaTime($now);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "setMediaTime", $e);
            return -1;
            } else { die $jexception; }}
}


sub start {
    my ($self) = @_;
        try {
            if ($self->{timeElapsedHelper}->isTime($self->{gameTickTimeDelayHelper}->{startTime})) {
                $self->{player}->start();
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{START_METHOD_NAME}, $e);
            } else { die $jexception; }}
}


sub stop {
    my ($self) = @_;
        try {
            $self->{player}->stop();
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "stop", $e);
            } else { die $jexception; }}
}


sub getControl {
    my ($self, $controlType) = @_;
        return $self->{player}->getControl($controlType);
}


sub getControls {
    my ($self) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub setVolume {
    my ($self, $leftVolume, $rightVolume) = @_;
        my $controllable2 = ($self->{player});
        $controllable2->setVolume($leftVolume, $rightVolume);
}


sub getPlayerP {
    my ($self) = @_;
        return $self->{player};
}

use java::lang::Object ();
# lazy: use javax::microedition::media::Control ();
use javax::microedition::media::Controllable ();
# lazy: use javax::microedition::media::MediaException ();
use javax::microedition::media::Player ();
# lazy: use javax::microedition::media::PlayerListener ();
# lazy: use javax::microedition::media::TimeBase ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::time::GameTickTimeDelayHelper ();
# lazy: use org::allbinary::time::GameTickTimeDelayHelperFactory ();
# lazy: use org::allbinary::time::TimeDelayHelper ();

1;

