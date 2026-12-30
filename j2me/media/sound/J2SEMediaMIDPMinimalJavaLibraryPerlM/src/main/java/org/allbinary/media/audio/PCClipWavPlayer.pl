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
use parent -norequire,'org::allbinary::media::audio::BasicPlayer','javax::microedition::media::control::RateControl';

our $NORMAL_RATE = 100000;

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{clip} = ($java::lang::Object::jloaded{'org::allbinary::media::audio::NullClip'} // java::lang::Object::jload('org::allbinary::media::audio::NullClip'))->new();
    $self->{sourceFormat} = ($org::allbinary::media::audio::NullAudioFormat::NULL_AUDIO_FORMAT // java::lang::Object::jstatic('org::allbinary::media::audio::NullAudioFormat', 'NULL_AUDIO_FORMAT'));
    $self->{samples} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_BYTE_ARRAY};
    $self->{rate} = $org::allbinary::media::audio::PCClipWavPlayer::NORMAL_RATE;
    $self->{nextStartMicros} = 0 unless exists $self->{nextStartMicros};
    $self->{request} = 0 unless exists $self->{request};
}


sub getMediaTime {
    my ($self) = @_;
    return $self->SUPER::getMediaTime(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getMediaTime');
        {; # synchronized ($self->{lockObject})
            my $position = $self->{clip}->getMicrosecondPosition();
            my $duration = $self->{clip}->getMicrosecondLength();
            my $offset = ($self->getLoopCount() < 0 && $duration > 0 ? do { use integer; $position % $duration } : $position);
            return java::lang::Object::jround_long($offset * $self->{rate} / $org::allbinary::media::audio::PCClipWavPlayer::NORMAL_RATE);
        }
}


# throws MediaException
sub setMediaTime {
    my ($self, $micros) = @_;
    return $self->SUPER::setMediaTime(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setMediaTime');
        {; # synchronized ($self->{lockObject})
            my $position = List::Util::max(0, List::Util::min(java::lang::Object::jround_long(do { my $jl = $micros * $org::allbinary::media::audio::PCClipWavPlayer::NORMAL_RATE; my $jr = $self->{rate}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }), $self->{clip}->getMicrosecondLength()));
            $self->{clip}->setMicrosecondPosition($position);
            if (!($self->{clip}->isRunning())) {
                $self->{nextStartMicros} = $position;
            }
            return $self->getMediaTime();
        }
}


sub new {
    my ($class, $inputStream) = @_;
    @{$java::lang::Object::jpre{$class}}{'rate', 'nextStartMicros', 'request'} = (0, 0, 0); my $self = $class->SUPER::new();
    _init_fields($self);
        try {
        my $audio = 'javax::sound::sampled::AudioSystem'->getAudioInputStream($inputStream); try {
            $self->{sourceFormat} = $audio->getFormat();
            my $bytes = 'java::io::ByteArrayOutputStream'->new();
            my $buffer = [(0) x (8192)];
            my $count = 0;
            while ((($count = $audio->read($buffer))) != -1) {
                $bytes->write($buffer, 0, $count);
            }
            $self->{samples} = $bytes->toByteArray();
            $self->{clip} = $self->open($org::allbinary::media::audio::PCClipWavPlayer::NORMAL_RATE);
        } catch ($jresource_error) { die $jresource_error; } finally { $audio->close() if defined $audio; }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $failure = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{CONSTRUCTOR}, $failure);
            } else { die $jexception; }}
    return $self;
}


# throws Exception
sub open {
    my ($self, $newRate) = @_;
    return $self->SUPER::open(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::open');
        my $frequency = $self->{sourceFormat}->getSampleRate() * $newRate / $org::allbinary::media::audio::PCClipWavPlayer::NORMAL_RATE;
        my $playback = 'javax::sound::sampled::AudioFormat'->new($self->{sourceFormat}->getEncoding(), $frequency, $self->{sourceFormat}->getSampleSizeInBits(), $self->{sourceFormat}->getChannels(), $self->{sourceFormat}->getFrameSize(), $frequency, $self->{sourceFormat}->isBigEndian());
        my $raw = 'javax::sound::sampled::AudioInputStream'->new('java::io::ByteArrayInputStream'->new($self->{samples}), $playback, scalar(@{$self->{samples}}) / $playback->getFrameSize());
        my $output = ($self->{sourceFormat}->getChannels() == 1 && $self->{sourceFormat}->getSampleSizeInBits() == 16 ? 'javax::sound::sampled::AudioFormat'->new($self->{sourceFormat}->getEncoding(), $self->{sourceFormat}->getSampleRate(), 16, 2, 4, $self->{sourceFormat}->getFrameRate(), $self->{sourceFormat}->isBigEndian()) : $self->{sourceFormat});
        my $opened = 'javax::sound::sampled::AudioSystem'->getClip();
        try {
        my $stream = ($newRate == $org::allbinary::media::audio::PCClipWavPlayer::NORMAL_RATE && java::lang::Object::jsame($output, $self->{sourceFormat})
             ? $raw : 'javax::sound::sampled::AudioSystem'->getAudioInputStream($output, $raw)); try {
            $opened->open($stream);
            if ((lc(java::lang::System->getProperty("allbinary.test.mute", '')) eq 'true' ? 1 : 0)) {
                if (!($opened->isControlSupported(($javax::sound::sampled::BooleanControl::Type // java::lang::Object::jstatic('javax::sound::sampled::BooleanControl', 'Type'))->{MUTE}))) {
                    die java::lang::Throwable::jnew('java::lang::IllegalStateException', "The test requires a mute-capable mixer");
                }
                ($opened->getControl(($javax::sound::sampled::BooleanControl::Type // java::lang::Object::jstatic('javax::sound::sampled::BooleanControl', 'Type'))->{MUTE}))->setValue(1);
            }
            $opened->addLineListener($self);
            return $opened;
        } catch ($jresource_error) { die $jresource_error; } finally { $stream->close() if defined $stream; }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $failure = $jexception;
            $opened->close();
            die $failure;
            } else { die $jexception; }}
}


sub getRate {
    my ($self) = @_;
    return $self->SUPER::getRate(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getRate');
        {; # synchronized ($self->{lockObject})
            return $self->{rate};
        }
}


sub getMinRate {
    my ($self) = @_;
    return $self->SUPER::getMinRate(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getMinRate');
        return (((($org::allbinary::media::audio::PCClipWavPlayer::NORMAL_RATE / 2) & 4294967295) ^ 2147483648) - 2147483648);
}


sub getMaxRate {
    my ($self) = @_;
    return $self->SUPER::getMaxRate(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getMaxRate');
        return (((($org::allbinary::media::audio::PCClipWavPlayer::NORMAL_RATE * 4) & 4294967295) ^ 2147483648) - 2147483648);
}


sub setRate {
    my ($self, $requested) = @_;
    return $self->SUPER::setRate(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setRate');
        {; # synchronized ($self->{lockObject})
            my $next = List::Util::min($self->getMaxRate(), List::Util::max($self->getMinRate(), $requested));
            if ($next == $self->{rate} || !($self->{clip}->isOpen())) {
                return $self->{rate};
            }
            try {
                my $replacement = $self->open($next);
                my $previous = $self->{clip};
                my $volume = $self->getVolume();
                my $active = $previous->isRunning();
                my $position = $self->getMediaTime();
                $previous->removeLineListener($self);
                $previous->stop();
                $self->{clip} = $replacement;
                $self->{rate} = $next;
                $previous->close();
                $self->setVolumeF(java::lang::Object::jfmin(1, $volume));
                $self->setMediaTime($position);
                if ($active) {
                    $self->{nextStartMicros} = 0;
                    $replacement->loop($self->clipRepeatCount());
                    $replacement->start();
                }
            } catch ($jexception) {
                $jexception = java::lang::Throwable::jwrap($jexception);
                if ($jexception->isa('java::lang::Exception')) { my $failure = $jexception;
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{PROCESS}, $failure);
                } else { die $jexception; }
        }
            return $self->{rate};
        }
}


sub close {
    my ($self) = @_;
    return $self->SUPER::close(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::close');
        {; # synchronized ($self->{lockObject})
            $self->{request} = do { use integer; $self->{request} + 1 };
            $self->{clip}->removeLineListener($self);
            $self->{clip}->stop();
            $self->{clip}->close();
            $self->{samples} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_BYTE_ARRAY};
            $self->setState(($javax::microedition::media::Player::CLOSED // java::lang::Object::jstatic('javax::microedition::media::Player', 'CLOSED')));
        }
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
        {; # synchronized ($self->{lockObject})
            $self->setState(($javax::microedition::media::Player::STARTED // java::lang::Object::jstatic('javax::microedition::media::Player', 'STARTED')));
            my $token = ($self->{request} = do { use integer; $self->{request} + 1 });
            ($java::lang::Object::jloaded{'org::allbinary::thread::MusicThreadPool'} // java::lang::Object::jload('org::allbinary::thread::MusicThreadPool'))->getInstance()->runTask(do {
                package org::allbinary::media::audio::PCClipWavPlayer::AnonymousN70545 { our @ISA = ('org::allbinary::thread::ARunnable', 'java::lang::Object');
                

                sub run {
                    my ($self) = @_;
                    try {
                        $self->{jouter}->start2($self->{jcaptures}->{token});
                    } catch ($jexception) {
                        $jexception = java::lang::Throwable::jwrap($jexception);
                        if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
                        ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->putOE($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{PROCESS}, $e);
                        } else { die $jexception; }
            }
                }
                }
                my $anonymous = 'org::allbinary::media::audio::PCClipWavPlayer::AnonymousN70545'->can('new') ? 'org::allbinary::media::audio::PCClipWavPlayer::AnonymousN70545'->new() : bless({}, 'org::allbinary::media::audio::PCClipWavPlayer::AnonymousN70545'); $anonymous->{jouter} = $self; $anonymous->{jcaptures}->{token} = $token; $anonymous
            });
        }
}


sub clipRepeatCount {
    my ($self) = @_;
    return $self->SUPER::clipRepeatCount(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::clipRepeatCount');
        my $count = $self->getLoopCount();
        return ((((($count < 0 ? ($javax::sound::sampled::Clip::LOOP_CONTINUOUSLY // java::lang::Object::jstatic('javax::sound::sampled::Clip', 'LOOP_CONTINUOUSLY')) : List::Util::max(0, (((($count - 1) & 4294967295) ^ 2147483648) - 2147483648)))) & 4294967295) ^ 2147483648) - 2147483648);
}


# throws Exception
sub start2 {
    my ($self, $token) = @_;
    return $self->SUPER::start2(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::start2');
        {; # synchronized ($self->{lockObject})
            if ($token != $self->{request} || $self->getState() == ($javax::microedition::media::Player::CLOSED // java::lang::Object::jstatic('javax::microedition::media::Player', 'CLOSED'))) {
                return;
            }
            $self->{clip}->setMicrosecondPosition($self->{nextStartMicros});
            $self->{nextStartMicros} = 0;
            $self->{clip}->loop($self->clipRepeatCount());
            $self->{clip}->start();
            $self->SUPER::start();
        }
}


# throws MediaException
sub stop {
    my ($self) = @_;
    return $self->SUPER::stop(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::stop');
        {; # synchronized ($self->{lockObject})
            $self->{request} = do { use integer; $self->{request} + 1 };
            $self->{clip}->stop();
            $self->SUPER::stop();
        }
}


sub getControl {
    my ($self, $controlType) = @_;
    return $self->SUPER::getControl(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getControl');
        if (("RateControl" eq ($controlType // "\x{110000}")) || ("javax.microedition.media.control.RateControl" eq ($controlType // "\x{110000}"))) {
            return $self;
        }
        return ($java::lang::Object::jloaded{'org::allbinary::media::audio::NullControl'} // java::lang::Object::jload('org::allbinary::media::audio::NullControl'))->new();
}


sub getControls {
    my ($self) = @_;
    return $self->SUPER::getControls(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getControls');
        return [$self];
}


sub setVolume {
    my ($self, $leftVolume, $rightVolume) = @_;
    return $self->SUPER::setVolume(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::setVolume');
        my $louder = List::Util::max($leftVolume, $rightVolume);
        $self->setVolumeF($louder / 100.0);
        if ($self->{clip}->isControlSupported(($javax::sound::sampled::FloatControl::Type // java::lang::Object::jstatic('javax::sound::sampled::FloatControl', 'Type'))->{BALANCE})) {
            my $balance = $self->{clip}->getControl(($javax::sound::sampled::FloatControl::Type // java::lang::Object::jstatic('javax::sound::sampled::FloatControl', 'Type'))->{BALANCE});
            $balance->setValue(($louder == 0 ? 0 : do { my $jl = ((((($rightVolume - $leftVolume) & 4294967295) ^ 2147483648) - 2147483648)); my $jr = $louder; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }));
        }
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
        my $gain = ($volume == 0.0 ? $masterGainFloatControl->getMinimum() : 20 * POSIX::log10($volume));
        $masterGainFloatControl->setValue(List::Util::max($masterGainFloatControl->getMinimum(), List::Util::min($gain, $masterGainFloatControl->getMaximum())));
}


sub getDuration {
    my ($self) = @_;
    return $self->SUPER::getDuration(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getDuration');
        return $self->{clip}->getMicrosecondLength() / 1000;
}


sub update {
    my ($self, $event) = @_;
    return $self->SUPER::update(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::update');
        {; # synchronized ($self->{lockObject})
            if (!java::lang::Object::jsame($event->getLine(), $self->{clip})
             || $self->getState() == ($javax::microedition::media::Player::CLOSED // java::lang::Object::jstatic('javax::microedition::media::Player', 'CLOSED'))) {
                return;
            }
            if (java::lang::Object::jequals($event->getType(), ($javax::sound::sampled::LineEvent::Type // java::lang::Object::jstatic('javax::sound::sampled::LineEvent', 'Type'))->{STOP})) {
                if ($self->{clip}->isRunning() || $self->{clip}->getFramePosition() < $self->{clip}->getFrameLength()) {
                    return;
                }
                $self->setState(($javax::microedition::media::Player::PREFETCHED // java::lang::Object::jstatic('javax::microedition::media::Player', 'PREFETCHED')));
                my $size = $self->{listenersList}->size();
                for (my $index = 0; $index < $size; $index++) {
                    my $listener = $self->{listenersList}->get($index);
                    $listener->playerUpdate($self, ($javax::microedition::media::PlayerListener::END_OF_MEDIA // java::lang::Object::jstatic('javax::microedition::media::PlayerListener', 'END_OF_MEDIA')), undef);
                }
            }
        }
}

use java::lang::Object ();
use org::allbinary::thread::ARunnable ();
use java::io::ByteArrayInputStream ();
use java::io::ByteArrayOutputStream ();
use java::io::InputStream ();
use javax::sound::sampled::AudioFormat ();
use javax::microedition::media::control::RateControl ();
# lazy: use javax::microedition::media::Control ();
# lazy: use javax::microedition::media::MediaException ();
use javax::microedition::media::Player ();
use javax::microedition::media::PlayerListener ();
use javax::sound::sampled::AudioInputStream ();
use javax::sound::sampled::AudioSystem ();
use javax::sound::sampled::Clip ();
# use javax::sound::sampled::BooleanControl ();
use javax::sound::sampled::FloatControl ();
use javax::sound::sampled::LineEvent ();
# use javax::sound::sampled::LineListener ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::communication::log::PreLogUtil ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::thread::MusicThreadPool ();
use org::allbinary::media::audio::BasicPlayer ();
# lazy: use org::allbinary::media::audio::NullClip ();
use org::allbinary::media::audio::NullAudioFormat ();
# lazy: use org::allbinary::media::audio::NullControl ();

1;

