# Generated Code Do Not Modify

package org::allbinary::configuration::ApplicationConfiguration;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT} };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{fullscreen} = 1;
    $self->{showTitleBar} = 0;
    $self->{progressBarView} = 0;
}


sub getInstance {
    my ($class) = @_;
        if (java::lang::Object::jsame(do { my $jc = $org::allbinary::configuration::ApplicationConfiguration::instance; $jc }, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT})
            ) {
            $org::allbinary::configuration::ApplicationConfiguration::instance = 'org::allbinary::configuration::ApplicationConfiguration'->new();
        }
        return $org::allbinary::configuration::ApplicationConfiguration::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        try {
            $self->read();
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            $self->{logUtil}->put($commonStrings->{EXCEPTION}, $self, $commonStrings->{CONSTRUCTOR}, $e);
            } else { die $jexception; }}
    return $self;
}


# throws Exception
sub read {
    my ($self) = @_;
        $self->setFullscreen(1);
        $self->setProgressBarView(0);
        $self->setShowTitleBar(0);
        $self->{logUtil}->putF("Read Configuration: " . (java::lang::Object::jstring($self) // 'null'), $self, "read");
}


# throws Exception
sub write {
    my ($self) = @_;
}


# throws Exception
sub update {
    my ($self, $gameFeature) = @_;
        if (java::lang::Object::jsame($gameFeature, ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::MainFeatureFactory'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::MainFeatureFactory'))->getInstance()->{FULL_SCREEN})
            ) {
            my $features = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::Features'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::Features'))->getInstance();
            if ($features->isFeature($gameFeature)) {
                if (!($self->isFullscreen())) {
                    $self->setFullscreen(1);
                    $self->write();
                }
            } else {
                if ($self->isFullscreen()) {
                    $self->setFullscreen(0);
                    $self->write();
                }
            }
        }
}


sub setFullscreen {
    my ($self, $fullscreen) = @_;
        $self->{fullscreen} = $fullscreen;
}


sub isFullscreen {
    my ($self) = @_;
        return $self->{fullscreen};
}


sub setShowTitleBar {
    my ($self, $showTitleBar) = @_;
        $self->{showTitleBar} = $showTitleBar;
}


sub isShowTitleBar {
    my ($self) = @_;
        return $self->{showTitleBar};
}


sub setProgressBarView {
    my ($self, $progressBarView) = @_;
        $self->{progressBarView} = $progressBarView;
}


sub isProgressBarView {
    my ($self) = @_;
        return $self->{progressBarView};
}


sub toString {
    my ($self) = @_;
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append("isFullscreen: ");
        $stringBuffer->appendboolean($self->isFullscreen());
        $stringBuffer->append(" isProgressBarView: ");
        $stringBuffer->appendboolean($self->isProgressBarView());
        $stringBuffer->append(" isShowTitleBar: ");
        $stringBuffer->appendboolean($self->isShowTitleBar());
        return java::lang::Object::jstring($stringBuffer);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::game::configuration::feature::Feature ();
# lazy: use org::allbinary::game::configuration::feature::Features ();
# lazy: use org::allbinary::game::configuration::feature::MainFeatureFactory ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::string::CommonStrings ();

1;

