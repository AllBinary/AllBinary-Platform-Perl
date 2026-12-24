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

package org::allbinary::media::audio::AndroidMediaPlayerWrapper;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::media::audio::BasicPlayer';

tie our $NULL_ANDROID_MEDIA_PLAYER_WRAPPER, 'java::lang::LazyStatic', sub { 'org::allbinary::media::audio::AndroidMediaPlayerWrapper'->createPlayerWrapper() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{mediaPlayer} = ($org::allbinary::android::NullAndroidCanvas::NULL_MEDIA_PLAYER // java::lang::Object::jstatic('org::allbinary::android::NullAndroidCanvas', 'NULL_MEDIA_PLAYER'));
}


sub createPlayerWrapper {
    my ($class) = @_;
        try {
            return 'org::allbinary::media::audio::AndroidMediaPlayerWrapper'->new(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING});
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            die java::lang::Throwable::jnew('java::lang::RuntimeException');
            } else { die $jexception; }}
}


sub new {
    my ($class, $resource) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        try {
            if (($resource // "\x{110000}") eq (($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING} // "\x{110000}")) {
            } else {
                my $resourceUtil = ($java::lang::Object::jloaded{'org::allbinary::data::resource::ResourceUtil'} // java::lang::Object::jload('org::allbinary::data::resource::ResourceUtil'))->getInstance();
                my $mediaPlayer = 'android::media::MediaPlayer'->create($resourceUtil->getContext(), int($resourceUtil->getResourceId($resource) // java::lang::Object::jnpe()));
                if (!defined($mediaPlayer)) {
                    die java::lang::Throwable::jnew('java::lang::Exception', java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append("Failed to create media player for: ")->append($resource)->append(" with id: ")->append(java::lang::Object::jstring($resourceUtil->getResourceId($resource)))));
                }
                $self->setMediaPlayer($mediaPlayer);
                $self->{mediaPlayer}->setLooping(0);
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put(($self->{commonStrings}->{EXCEPTION_LABEL} // 'null') . ($resource // 'null'), $self, $self->{commonStrings}->{CONSTRUCTOR}, $e);
            die $e;
            } else { die $jexception; }}
    return $self;
}


sub setLoopCount {
    my ($self, $count) = @_;
    return $self->SUPER::setLoopCount(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setLoopCount');
        $self->SUPER::setLoopCount($count);
        if (!java::lang::Object::jsame($self->{mediaPlayer}, ($org::allbinary::android::NullAndroidCanvas::NULL_MEDIA_PLAYER // java::lang::Object::jstatic('org::allbinary::android::NullAndroidCanvas', 'NULL_MEDIA_PLAYER')))
             && defined($self->{mediaPlayer})) {
            if ($count == 0) {
                $self->{mediaPlayer}->setLooping(0);
            } else {
            }
        }
}


sub addPlayerListener {
    my ($self, $playerListener) = @_;
    return $self->SUPER::addPlayerListener(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::addPlayerListener');
        $self->SUPER::addPlayerListener($playerListener);
}


sub removePlayerListener {
    my ($self, $playerListener) = @_;
    return $self->SUPER::removePlayerListener(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::removePlayerListener');
        $self->SUPER::removePlayerListener($playerListener);
}


sub getState {
    my ($self) = @_;
    return $self->SUPER::getState(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getState');
        if ($self->{mediaPlayer}->isPlaying()) {
            return ($javax::microedition::media::Player::STARTED // java::lang::Object::jstatic('javax::microedition::media::Player', 'STARTED'));
        } else {
            return ($javax::microedition::media::Player::PREFETCHED // java::lang::Object::jstatic('javax::microedition::media::Player', 'PREFETCHED'));
        }
}


sub close {
    my ($self) = @_;
    return $self->SUPER::close(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::close');
        try {
            $self->{mediaPlayer}->release();
            $self->{mediaPlayer} = ($org::allbinary::android::NullAndroidCanvas::NULL_MEDIA_PLAYER // java::lang::Object::jstatic('org::allbinary::android::NullAndroidCanvas', 'NULL_MEDIA_PLAYER'));
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{CLOSE}, $e);
            } else { die $jexception; }}
}


# throws MediaException
sub start {
    my ($self) = @_;
    return $self->SUPER::start(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::start');
        try {
            if ($self->{mediaPlayer}->isPlaying()) {
                $self->{mediaPlayer}->pause();
                $self->{mediaPlayer}->seekTo(0);
            }
            $self->{mediaPlayer}->start();
            $self->SUPER::start();
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{START_METHOD_NAME}, $e);
            } else { die $jexception; }}
}


# throws MediaException
sub stop {
    my ($self) = @_;
    return $self->SUPER::stop(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::stop');
        try {
            $self->{mediaPlayer}->stop();
            $self->{mediaPlayer}->prepare();
            $self->SUPER::stop();
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "stop", $e);
            } else { die $jexception; }}
}


sub update {
    my ($self, $event) = @_;
    return $self->SUPER::update(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::update');
        $self->{logUtil}->putF("LineEvent: " . ($event // 'null'), $self, $self->{commonStrings}->{UPDATE});
        my $size = $self->{listenersList}->size();
        for (my $index = 0; $index < $size; $index++) {
            my $listener = $self->{listenersList}->{objectArray}->[$index];
            $listener->playerUpdate($self, $event, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT});
        }
}


sub setVolume {
    my ($self, $leftVolume, $rightVolume) = @_;
    return $self->SUPER::setVolume(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::setVolume');
        $self->{mediaPlayer}->setVolume(($leftVolume) / 100.0, ($rightVolume) / 100.0);
}


sub getDuration {
    my ($self) = @_;
    return $self->SUPER::getDuration(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getDuration');
        return int($self->{mediaPlayer}->getDuration());
}


sub setMediaPlayer {
    my ($self, $mediaPlayer) = @_;
    return $self->SUPER::setMediaPlayer(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setMediaPlayer');
        $self->{mediaPlayer} = $mediaPlayer;
}


sub getMediaPlayer {
    my ($self) = @_;
    return $self->SUPER::getMediaPlayer(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getMediaPlayer');
        return $self->{mediaPlayer};
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::media::MediaException ();
use javax::microedition::media::Player ();
# lazy: use javax::microedition::media::PlayerListener ();
# use android::media::MediaPlayer ();
use org::allbinary::android::NullAndroidCanvas ();
# lazy: use org::allbinary::data::resource::ResourceUtil ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
use org::allbinary::media::audio::BasicPlayer ();

1;

