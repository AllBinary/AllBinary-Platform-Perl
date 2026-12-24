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

package org::allbinary::input::media::image::capture::ScreenCaptureImagesWorker;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::util::event::handler::BasicEventHandler','org::allbinary::input::media::image::capture::CaptureWorkerInterface';

our $index = 0;

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{running} = 0 unless exists $self->{running};
    $self->{screenScavangerRobot} = undef unless exists $self->{screenScavangerRobot};
}


sub new {
    my ($class) = @_;
    @{$java::lang::Object::jpre{$class}}{'running'} = (0); my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{screenScavangerRobot} = ($java::lang::Object::jloaded{'org::allbinary::input::media::image::capture::ScreenScavangerRobot'} // java::lang::Object::jload('org::allbinary::input::media::image::capture::ScreenScavangerRobot'))->new();
        $org::allbinary::input::media::image::capture::ScreenCaptureImagesWorker::index = ($java::lang::Object::jloaded{'org::allbinary::input::media::image::capture::ProcessingFrameIndexFactory'} // java::lang::Object::jload('org::allbinary::input::media::image::capture::ProcessingFrameIndexFactory'))->next();
    return $self;
}


sub isRunning {
    my ($self) = @_;
    return $self->SUPER::isRunning(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isRunning');
        return $self->{running};
}


sub setRunning {
    my ($self, $running) = @_;
    return $self->SUPER::setRunning(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setRunning');
        $self->{running} = $running;
}


# throws Exception
sub setThread {
    my ($self, $thread) = @_;
    return $self->SUPER::setThread(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setThread');
}


sub run {
    my ($self) = @_;
    return $self->SUPER::run(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::run');
        try {
            $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, $self->{commonStrings}->{RUN});
            $self->setRunning(1);
            my $timeHelper = ($java::lang::Object::jloaded{'org::allbinary::time::TimeDelayHelper'} // java::lang::Object::jload('org::allbinary::time::TimeDelayHelper'))->new(1000);
            while ($self->isRunning()) {
                $timeHelper->setStartTimeTNT();
                my $bufferedImage = $self->{screenScavangerRobot}->getScreenAsBufferedImages()->[0];
                my $frame = $index;
                $org::allbinary::input::media::image::capture::ScreenCaptureImagesWorker::index++;
                ($java::lang::Object::jloaded{'org::allbinary::input::media::image::capture::CapturedBufferedImagesCacheSingleton'} // java::lang::Object::jload('org::allbinary::input::media::image::capture::CapturedBufferedImagesCacheSingleton'))->getInstance()->add(($java::lang::Object::jloaded{'org::allbinary::media::image::cache::BufferedImageFrameCacheable'} // java::lang::Object::jload('org::allbinary::media::image::cache::BufferedImageFrameCacheable'))->new($bufferedImage, $frame));
                my $capturedImageEvent = ($java::lang::Object::jloaded{'org::allbinary::input::media::image::capture::CapturedImageWorkerResultsEvent'} // java::lang::Object::jload('org::allbinary::input::media::image::capture::CapturedImageWorkerResultsEvent'))->new($self, $frame, $bufferedImage);
                $self->fireEvent($capturedImageEvent);
                $self->{logUtil}->putF((($java::lang::Object::jloaded{'org::allbinary::string::CommonLabels'} // java::lang::Object::jload('org::allbinary::string::CommonLabels'))->getInstance()->{ELAPSED} // 'null') . $timeHelper->getElapsedTNT(), $self, $self->{commonStrings}->{RUN});
                $self->setRunning(0);
            }
            $self->{logUtil}->putF($self->{commonStrings}->{END}, $self, $self->{commonStrings}->{RUN});
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{RUN}, $e);
            } else { die $jexception; }}
}

use java::lang::Object ();
# use java::awt::image::BufferedImage ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::logic::util::event::handler::BasicEventHandler ();
# lazy: use org::allbinary::media::image::cache::BufferedImageFrameCacheable ();
# lazy: use org::allbinary::string::CommonLabels ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::time::TimeDelayHelper ();
use org::allbinary::input::media::image::capture::CaptureWorkerInterface ();
# lazy: use org::allbinary::input::media::image::capture::ScreenScavangerRobot ();
# lazy: use org::allbinary::input::media::image::capture::ProcessingFrameIndexFactory ();
# lazy: use org::allbinary::input::media::image::capture::CapturedBufferedImagesCacheSingleton ();
# lazy: use org::allbinary::input::media::image::capture::CapturedImageWorkerResultsEvent ();

1;

