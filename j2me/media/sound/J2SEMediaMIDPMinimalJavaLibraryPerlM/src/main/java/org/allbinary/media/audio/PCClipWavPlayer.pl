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

package org::allbinary::media::audio::PCClipWavPlayer;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use parent -norequire,'org::allbinary::media::audio::BasicPlayer';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{audioInputStream} = undef unless exists $self->{audioInputStream};
    $self->{clip} = undef unless exists $self->{clip};
}


sub new {
    my ($class, $inputStream) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        my $audioInputStream = 'javax::sound::sampled::AudioInputStream'->new('java::io::ByteArrayInputStream'->new(($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_BYTE_ARRAY}), ($org::allbinary::media::audio::NullAudioFormat::NULL_AUDIO_FORMAT // java::lang::Object::jstatic('org::allbinary::media::audio::NullAudioFormat', 'NULL_AUDIO_FORMAT')), 0);
        my $clip = ($java::lang::Object::jloaded{'org::allbinary::media::audio::NullClip'} // java::lang::Object::jload('org::allbinary::media::audio::NullClip'))->new();
        try {
            $audioInputStream = 'javax::sound::sampled::AudioSystem'->getAudioInputStream($inputStream);
            $clip = $self->create($audioInputStream);
            if (!defined($clip)) {
                $self->{logUtil}->put("Clip was null", $self, $self->{commonStrings}->{CONSTRUCTOR}, java::lang::Throwable::jnew('java::lang::Exception'));
                die java::lang::Throwable::jnew('java::lang::RuntimeException');
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{CONSTRUCTOR}, $e);
            } else { die $jexception; }}
        $self->{audioInputStream} = $audioInputStream;
        $self->{clip} = $clip;
    return $self;
}


sub close {
    my ($self) = @_;
    return $self->SUPER::close(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::close');
        ($java::lang::Object::jloaded{'org::allbinary::thread::MusicThreadPool'} // java::lang::Object::jload('org::allbinary::thread::MusicThreadPool'))->getInstance()->runTask(do {
            package org::allbinary::media::audio::PCClipWavPlayer::AnonymousN66744 { our @ISA = ('org::allbinary::thread::ARunnable', 'java::lang::Object');
            

            sub run {
                my ($self) = @_;
                try {
                    $self->{jouter}->close2();
                } catch ($jexception) {
                    $jexception = java::lang::Throwable::jwrap($jexception);
                    if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
                    ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->putOE($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{PROCESS}, $e);
                    } else { die $jexception; }
        }
            }
            }
            my $anonymous = 'org::allbinary::media::audio::PCClipWavPlayer::AnonymousN66744'->can('new') ? 'org::allbinary::media::audio::PCClipWavPlayer::AnonymousN66744'->new() : bless({}, 'org::allbinary::media::audio::PCClipWavPlayer::AnonymousN66744'); $anonymous->{jouter} = $self; $anonymous
        });
}


# throws Exception
sub close2 {
    my ($self) = @_;
    return $self->SUPER::close2(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::close2');
        $self->{clip}->drain();
        $self->{clip}->flush();
        $self->{clip}->close();
}


sub getContentType {
    my ($self) = @_;
    return $self->SUPER::getContentType(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getContentType');
        return ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
}


# throws MediaException
sub start {
    my ($self) = @_;
    return $self->SUPER::start(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::start');
        ($java::lang::Object::jloaded{'org::allbinary::thread::MusicThreadPool'} // java::lang::Object::jload('org::allbinary::thread::MusicThreadPool'))->getInstance()->runTask(do {
            package org::allbinary::media::audio::PCClipWavPlayer::AnonymousN67156 { our @ISA = ('org::allbinary::thread::ARunnable', 'java::lang::Object');
            

            sub run {
                my ($self) = @_;
                try {
                    $self->{jouter}->start2();
                } catch ($jexception) {
                    $jexception = java::lang::Throwable::jwrap($jexception);
                    if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
                    ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->putOE($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{PROCESS}, $e);
                    } else { die $jexception; }
        }
            }
            }
            my $anonymous = 'org::allbinary::media::audio::PCClipWavPlayer::AnonymousN67156'->can('new') ? 'org::allbinary::media::audio::PCClipWavPlayer::AnonymousN67156'->new() : bless({}, 'org::allbinary::media::audio::PCClipWavPlayer::AnonymousN67156'); $anonymous->{jouter} = $self; $anonymous
        });
}


# throws Exception
sub start2 {
    my ($self) = @_;
    return $self->SUPER::start2(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::start2');
        $self->{clip}->setFramePosition(0);
        $self->{clip}->loop($self->getLoopCount());
        $self->{clip}->start();
        $self->SUPER::start();
}


# throws Exception
sub create {
    my ($self, $audioInputStream) = @_;
    return $self->SUPER::create(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::create');
        my $clip = 'javax::sound::sampled::AudioSystem'->getClip();
        $clip->addLineListener($self);
        $clip->open($audioInputStream);
        return $clip;
}


# throws MediaException
sub stop {
    my ($self) = @_;
    return $self->SUPER::stop(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::stop');
        ($java::lang::Object::jloaded{'org::allbinary::thread::MusicThreadPool'} // java::lang::Object::jload('org::allbinary::thread::MusicThreadPool'))->getInstance()->runTask(do {
            package org::allbinary::media::audio::PCClipWavPlayer::AnonymousN67738 { our @ISA = ('org::allbinary::thread::ARunnable', 'java::lang::Object');
            

            sub run {
                my ($self) = @_;
                try {
                    $self->{jouter}->stop2();
                } catch ($jexception) {
                    $jexception = java::lang::Throwable::jwrap($jexception);
                    if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
                    ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->putOE($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{PROCESS}, $e);
                    } else { die $jexception; }
        }
            }
            }
            my $anonymous = 'org::allbinary::media::audio::PCClipWavPlayer::AnonymousN67738'->can('new') ? 'org::allbinary::media::audio::PCClipWavPlayer::AnonymousN67738'->new() : bless({}, 'org::allbinary::media::audio::PCClipWavPlayer::AnonymousN67738'); $anonymous->{jouter} = $self; $anonymous
        });
}


# throws Exception
sub stop2 {
    my ($self) = @_;
    return $self->SUPER::stop2(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::stop2');
        $self->{clip}->stop();
        $self->SUPER::stop();
}


sub getControl {
    my ($self, $controlType) = @_;
    return $self->SUPER::getControl(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getControl');
        return ($java::lang::Object::jloaded{'org::allbinary::media::audio::NullControl'} // java::lang::Object::jload('org::allbinary::media::audio::NullControl'))->new();
}


sub getControls {
    my ($self) = @_;
    return $self->SUPER::getControls(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getControls');
        return [(undef) x (0)];
}


sub setVolume {
    my ($self, $leftVolume, $rightVolume) = @_;
    return $self->SUPER::setVolume(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::setVolume');
        $self->setVolumeF(($leftVolume) / 100.0);
}


sub getVolume {
    my ($self) = @_;
    return $self->SUPER::getVolume(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getVolume');
        my $masterGainFloatControl = $self->{clip}->getControl(($javax::sound::sampled::FloatControl::Type // java::lang::Object::jstatic('javax::sound::sampled::FloatControl', 'Type'))->{MASTER_GAIN});
        return ((10) ** ($masterGainFloatControl->getValue() / 20));
}


sub setVolumeF {
    my ($self, $volume) = @_;
    return $self->SUPER::setVolumeF(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setVolumeF');
        if ($volume < 0 || $volume > 1) {
            die java::lang::Throwable::jnew('java::lang::IllegalArgumentException', "Volume: " . java::lang::Object::jfloat_text($volume));
        }
        my $masterGainFloatControl = $self->{clip}->getControl(($javax::sound::sampled::FloatControl::Type // java::lang::Object::jstatic('javax::sound::sampled::FloatControl', 'Type'))->{MASTER_GAIN});
        $masterGainFloatControl->setValue(20 * 'Math'->log10($volume));
}


sub getDuration {
    my ($self) = @_;
    return $self->SUPER::getDuration(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getDuration');
        return $self->{clip}->getMicrosecondLength() / 1000;
}


sub update {
    my ($self, $event) = @_;
    return $self->SUPER::update(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::update');
        if (java::lang::Object::jequals($event->getType(), ($javax::sound::sampled::LineEvent::Type // java::lang::Object::jstatic('javax::sound::sampled::LineEvent', 'Type'))->{STOP})) {
            my $size = $self->{listenersList}->size();
            for (my $index = 0; $index < $size; $index++) {
                my $listener = $self->{listenersList}->get($size);
                $listener->playerUpdate($self, ($javax::microedition::media::PlayerListener::END_OF_MEDIA // java::lang::Object::jstatic('javax::microedition::media::PlayerListener', 'END_OF_MEDIA')), undef);
            }
        }
}

use java::lang::Object ();
use org::allbinary::thread::ARunnable ();
use java::io::ByteArrayInputStream ();
use java::io::InputStream ();
# lazy: use javax::microedition::media::Control ();
# lazy: use javax::microedition::media::MediaException ();
use javax::microedition::media::PlayerListener ();
use javax::sound::sampled::AudioInputStream ();
use javax::sound::sampled::AudioSystem ();
use javax::sound::sampled::Clip ();
use javax::sound::sampled::FloatControl ();
use javax::sound::sampled::LineEvent ();
# use javax::sound::sampled::LineListener ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::communication::log::PreLogUtil ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::thread::MusicThreadPool ();
use org::allbinary::media::audio::BasicPlayer ();
use org::allbinary::media::audio::NullAudioFormat ();
# lazy: use org::allbinary::media::audio::NullClip ();
# lazy: use org::allbinary::media::audio::NullControl ();

1;

