# Generated Code Do Not Modify

package org::allbinary::media::audio::AndroidMediaPlayerWrapperListener;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{androidMediaPlayerWrapper} = ($org::allbinary::media::audio::AndroidMediaPlayerWrapper::NULL_ANDROID_MEDIA_PLAYER_WRAPPER // java::lang::Object::jstatic('org::allbinary::media::audio::AndroidMediaPlayerWrapper', 'NULL_ANDROID_MEDIA_PLAYER_WRAPPER'));
    $self->{mOnBufferingUpdateListener} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::media::audio::AndroidMediaPlayerOnBufferingUpdateListener'->new($self) };
    $self->{mOnPreparedListener} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::media::audio::AndroidMediaPlayerOnPreparedListener'->new($self) };
    $self->{mOnErrorListener} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::media::audio::AndroidMediaPlayerOnErrorListener'->new($self) };
    $self->{mOnCompletionListener} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::media::audio::AndroidMediaPlayerOnCompletionListener'->new($self) };
}


sub new {
    my ($class, $androidMediaPlayerWrapper) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        try {
            $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, $self->{commonStrings}->{CONSTRUCTOR});
            $self->{androidMediaPlayerWrapper} = $androidMediaPlayerWrapper;
            my $mediaPlayer = $androidMediaPlayerWrapper->getMediaPlayer();
            $mediaPlayer->setOnCompletionListener($self->{mOnCompletionListener});
            $mediaPlayer->setOnBufferingUpdateListener($self->{mOnBufferingUpdateListener});
            $mediaPlayer->setOnPreparedListener($self->{mOnPreparedListener});
            $mediaPlayer->setOnErrorListener($self->{mOnErrorListener});
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{CONSTRUCTOR}, $e);
            } else { die $jexception; }}
    return $self;
}
{
    package org::allbinary::media::audio::MediaPlayerOnBufferingUpdateListener;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'java::lang::Object','MediaPlayer::OnBufferingUpdateListener';
    

    sub new {
        my ($class) = @_;
        my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
        $self->{jouter} = $java::lang::Object::jouter;
        return $self;
    }
    

    sub onBufferingUpdate {
        my ($self, $mediaPlayer, $i) = @_;
    }
    }

{
    package org::allbinary::media::audio::MediaPlayerOnPreparedListener;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'java::lang::Object','MediaPlayer::OnPreparedListener';
    

    sub new {
        my ($class) = @_;
        my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
        $self->{jouter} = $java::lang::Object::jouter;
        return $self;
    }
    

    sub onPrepared {
        my ($self, $mp) = @_;
    }
    }

{
    package org::allbinary::media::audio::MediaPlayerOnErrorListener;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'java::lang::Object','MediaPlayer::OnErrorListener';
    

    sub new {
        my ($class) = @_;
        my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
        $self->{jouter} = $java::lang::Object::jouter;
        return $self;
    }
    

    sub onError {
        my ($self, $mp, $what, $extra) = @_;
            return 0;
    }
    }

{
    package org::allbinary::media::audio::MediaPlayerOnCompletionListener;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'java::lang::Object','MediaPlayer::OnCompletionListener';
    

    sub new {
        my ($class) = @_;
        my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
        $self->{jouter} = $java::lang::Object::jouter;
        return $self;
    }
    

    sub onCompletion {
        my ($self, $mp) = @_;
    }
    }

{
    package org::allbinary::media::audio::AndroidMediaPlayerOnBufferingUpdateListener;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::media::audio::MediaPlayerOnBufferingUpdateListener';
    

    sub _init_fields {
        my ($self) = @_;
        $self->{ON_BUFFERING_UPDATE} = "onBufferingUpdate()";
        $self->{androidMediaPlayerWrapperListener} = undef unless exists $self->{androidMediaPlayerWrapperListener};
    }
    

    sub new {
        my ($class, $androidMediaPlayerWrapperListener) = @_;
        my $self = $class->SUPER::new();
        $self->{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            $self->{androidMediaPlayerWrapperListener} = $androidMediaPlayerWrapperListener;
        return $self;
    }
    

    sub onBufferingUpdate {
        my ($self, $mediaPlayer, $i) = @_;
        return $self->SUPER::onBufferingUpdate(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::onBufferingUpdate');
            my $logUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
            $logUtil->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append("Update buffer: ")->appendint($i)->append("%")), $self, $self->{ON_BUFFERING_UPDATE});
            $self->{androidMediaPlayerWrapperListener}->{androidMediaPlayerWrapper}->update(($javax::microedition::media::PlayerListener::DEVICE_UNAVAILABLE // java::lang::Object::jstatic('javax::microedition::media::PlayerListener', 'DEVICE_UNAVAILABLE')));
    }
    }

{
    package org::allbinary::media::audio::AndroidMediaPlayerOnPreparedListener;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::media::audio::MediaPlayerOnPreparedListener';
    

    sub _init_fields {
        my ($self) = @_;
        $self->{ON_PREPARE} = "onPrepare()";
        $self->{androidMediaPlayerWrapperListener} = undef unless exists $self->{androidMediaPlayerWrapperListener};
    }
    

    sub new {
        my ($class, $androidMediaPlayerWrapperListener) = @_;
        my $self = $class->SUPER::new();
        $self->{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            $self->{androidMediaPlayerWrapperListener} = $androidMediaPlayerWrapperListener;
        return $self;
    }
    

    sub onPrepared {
        my ($self, $mp) = @_;
        return $self->SUPER::onPrepared(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::onPrepared');
            my $logUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            $logUtil->putF($commonStrings->{START}, $self, $self->{ON_PREPARE});
            $self->{androidMediaPlayerWrapperListener}->{androidMediaPlayerWrapper}->update(($javax::microedition::media::PlayerListener::DEVICE_AVAILABLE // java::lang::Object::jstatic('javax::microedition::media::PlayerListener', 'DEVICE_AVAILABLE')));
    }
    }

{
    package org::allbinary::media::audio::AndroidMediaPlayerOnErrorListener;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::media::audio::MediaPlayerOnErrorListener';
    

    sub _init_fields {
        my ($self) = @_;
        $self->{ON_ERROR} = "onError()";
        $self->{androidMediaPlayerWrapperListener} = undef unless exists $self->{androidMediaPlayerWrapperListener};
    }
    

    sub new {
        my ($class, $androidMediaPlayerWrapperListener) = @_;
        my $self = $class->SUPER::new();
        $self->{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            $self->{androidMediaPlayerWrapperListener} = $androidMediaPlayerWrapperListener;
        return $self;
    }
    

    sub onError {
        my ($self, $mp, $what, $extra) = @_;
        return $self->SUPER::onError(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::onError');
            my $logUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
            $logUtil->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonLabels'} // java::lang::Object::jload('org::allbinary::string::CommonLabels'))->getInstance()->{START_LABEL})->append("What: ")->appendint($what)->append(" Extra: ")->appendint($extra)), $self, $self->{ON_ERROR});
            $self->{androidMediaPlayerWrapperListener}->{androidMediaPlayerWrapper}->update(($javax::microedition::media::PlayerListener::ERROR // java::lang::Object::jstatic('javax::microedition::media::PlayerListener', 'ERROR')));
            return 1;
    }
    }

{
    package org::allbinary::media::audio::AndroidMediaPlayerOnCompletionListener;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::media::audio::MediaPlayerOnCompletionListener';
    

    sub _init_fields {
        my ($self) = @_;
        $self->{ON_COMPLETE} = "onComplete()";
        $self->{androidMediaPlayerWrapperListener} = undef unless exists $self->{androidMediaPlayerWrapperListener};
    }
    

    sub new {
        my ($class, $androidMediaPlayerWrapperListener) = @_;
        my $self = $class->SUPER::new();
        $self->{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            $self->{androidMediaPlayerWrapperListener} = $androidMediaPlayerWrapperListener;
        return $self;
    }
    

    sub onCompletion {
        my ($self, $mp) = @_;
        return $self->SUPER::onCompletion(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::onCompletion');
            my $logUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            $logUtil->putF($commonStrings->{START}, $self, $self->{ON_COMPLETE});
            $self->{androidMediaPlayerWrapperListener}->{androidMediaPlayerWrapper}->update(($javax::microedition::media::PlayerListener::END_OF_MEDIA // java::lang::Object::jstatic('javax::microedition::media::PlayerListener', 'END_OF_MEDIA')));
    }
    }


use java::lang::Object ();
use javax::microedition::media::PlayerListener ();
# use android::media::MediaPlayer ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::string::CommonLabels ();
# lazy: use org::allbinary::string::CommonStrings ();
use org::allbinary::media::audio::AndroidMediaPlayerWrapper ();

1;

