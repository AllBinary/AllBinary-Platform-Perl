# Generated Code Do Not Modify

package org::allbinary::graphics::opengles::BaseAdaptiveQuality;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{QUALITY} = " quality=";
    $self->{CACHED} = " cached=";
    $self->{START_METHOD} = "start";
    $self->{MEASURED} = " measured=";
    $self->{SCENE} = " scene=";
    $self->{DEMO} = "demo";
    $self->{AVERAGE_MS} = " averageMs=";
    $self->{TARGET_MS} = " targetMs=";
    $self->{LATE_PERCENT} = " latePercent=";
    $self->{STABLE} = " stable=";
    $self->{NEXT_LAUNCH} = " nextLaunch=";
    $self->{MEASURE_METHOD} = "measure";
    $self->{sampler} = 'org::allbinary::graphics::opengles::FrameQuality'->new();
    $self->{source} = undef unless exists $self->{source};
    $self->{tag} = undef unless exists $self->{tag};
    $self->{saved} = 0 unless exists $self->{saved};
    $self->{qualityLevel} = 0 unless exists $self->{qualityLevel};
    $self->{reportedStable} = 0 unless exists $self->{reportedStable};
    $self->{lastScene} = 0 unless exists $self->{lastScene};
    $self->{pendingLegacy} = 0 unless exists $self->{pendingLegacy};
}


sub new {
    my ($class, $source, $tag) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
        $self->{source} = $source;
        $self->{tag} = $tag;
    return $self;
}


sub restore {
    my ($self, $saved) = @_;
        $self->{saved} = $saved;
        $self->{qualityLevel} = ($saved >= ($org::allbinary::graphics::opengles::FrameQuality::LEGACY // java::lang::Object::jstatic('org::allbinary::graphics::opengles::FrameQuality', 'LEGACY')) && $saved <= ($org::allbinary::graphics::opengles::FrameQuality::ULTRA // java::lang::Object::jstatic('org::allbinary::graphics::opengles::FrameQuality', 'ULTRA')) ? $saved : ($org::allbinary::graphics::opengles::FrameQuality::ULTRA // java::lang::Object::jstatic('org::allbinary::graphics::opengles::FrameQuality', 'ULTRA')));
}


sub save {
    my ($self, $level) = @_;
}


sub qualityLevel {
    my ($self) = @_;
        return $self->{qualityLevel};
}


sub legacy {
    my ($self) = @_;
        return $self->{qualityLevel} == ($org::allbinary::graphics::opengles::FrameQuality::LEGACY // java::lang::Object::jstatic('org::allbinary::graphics::opengles::FrameQuality', 'LEGACY'));
}


sub start {
    my ($self, $maximum) = @_;
        $self->{qualityLevel} = List::Util::min($maximum, $self->{qualityLevel});
        $self->{sampler}->reset();
        $self->{lastScene} = ($org::allbinary::graphics::opengles::FrameQuality::NONE // java::lang::Object::jstatic('org::allbinary::graphics::opengles::FrameQuality', 'NONE'));
        $self->{reportedStable} = 0;
        ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance()->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($self->{tag})->append($self->{QUALITY})->append('org::allbinary::graphics::opengles::FrameQuality'->name($self->{qualityLevel}))->append($self->{CACHED})->appendboolean($self->{saved} == $self->{qualityLevel})), $self, $self->{START_METHOD});
}


sub samplingDemo {
    my ($self) = @_;
        if ($self->{source}->scene() == ($org::allbinary::graphics::opengles::FrameQuality::DEMO // java::lang::Object::jstatic('org::allbinary::graphics::opengles::FrameQuality', 'DEMO'))) {
            return 1;
        }
        if ($self->{lastScene} != ($org::allbinary::graphics::opengles::FrameQuality::NONE // java::lang::Object::jstatic('org::allbinary::graphics::opengles::FrameQuality', 'NONE'))) {
            $self->{lastScene} = ($org::allbinary::graphics::opengles::FrameQuality::NONE // java::lang::Object::jstatic('org::allbinary::graphics::opengles::FrameQuality', 'NONE'));
            $self->{sampler}->reset();
            $self->{reportedStable} = 0;
        }
        return 0;
}


sub measure {
    my ($self, $now, $drewScene, $canRestartDemo) = @_;
        if ($self->legacy() || $self->{pendingLegacy}) {
            return 0;
        }
        my $scene = ($drewScene ? $self->{source}->scene() : ($org::allbinary::graphics::opengles::FrameQuality::NONE // java::lang::Object::jstatic('org::allbinary::graphics::opengles::FrameQuality', 'NONE')));
        if ($scene != $self->{lastScene}) {
            $self->{lastScene} = $scene;
            $self->{reportedStable} = 0;
            $self->{sampler}->reset();
        }
        if ($scene != ($org::allbinary::graphics::opengles::FrameQuality::DEMO // java::lang::Object::jstatic('org::allbinary::graphics::opengles::FrameQuality', 'DEMO'))) {
            return 0;
        }
        my $target = $self->{source}->targetMs();
        my $result = $self->{sampler}->sample($now, $scene, $target, $self->{qualityLevel});
        if ($result < 0) {
            return 0;
        }
        my $stable = $result == $self->{qualityLevel};
        if ($stable && $self->{reportedStable}) {
            return 0;
        }
        $self->{reportedStable} = $stable;
        $self->{pendingLegacy} = $result == ($org::allbinary::graphics::opengles::FrameQuality::LEGACY // java::lang::Object::jstatic('org::allbinary::graphics::opengles::FrameQuality', 'LEGACY')) && !($canRestartDemo);
        ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance()->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($self->{tag})->append($self->{MEASURED})->append('org::allbinary::graphics::opengles::FrameQuality'->name($self->{qualityLevel}))->append($self->{SCENE})->append($self->{DEMO})->append($self->{AVERAGE_MS})->appendint($self->{sampler}->averageMs())->append($self->{TARGET_MS})->appendint($target)->append($self->{LATE_PERCENT})->appendint($self->{sampler}->latePercent())->append($self->{QUALITY})->append('org::allbinary::graphics::opengles::FrameQuality'->name($result))->append($self->{STABLE})->appendboolean($stable)->append($self->{NEXT_LAUNCH})->appendboolean($self->{pendingLegacy})), $self, $self->{MEASURE_METHOD});
        if ($result != $self->{saved}) {
            $self->save($result);
            $self->{saved} = $result;
        }
        if ($stable || $self->{pendingLegacy}) {
            return 0;
        }
        $self->{qualityLevel} = $result;
        return 1;
}


sub scaledSize {
    my ($class, $size, $level) = @_;
        if ($level == ($org::allbinary::graphics::opengles::FrameQuality::LOW // java::lang::Object::jstatic('org::allbinary::graphics::opengles::FrameQuality', 'LOW')) || $level == ($org::allbinary::graphics::opengles::FrameQuality::MEDIUM // java::lang::Object::jstatic('org::allbinary::graphics::opengles::FrameQuality', 'MEDIUM'))) {
            return ((((List::Util::max(1, int((((($size * (($level == ($org::allbinary::graphics::opengles::FrameQuality::MEDIUM // java::lang::Object::jstatic('org::allbinary::graphics::opengles::FrameQuality', 'MEDIUM')) ? 3 : 2))) & 4294967295) ^ 2147483648) - 2147483648) / 4))) & 4294967295) ^ 2147483648) - 2147483648);
        }
        return $size;
}

use java::lang::Object ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::graphics::opengles::FrameQuality ();

1;

