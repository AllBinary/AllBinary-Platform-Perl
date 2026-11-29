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

package org::allbinary::input::media::image::capture::SaveCapturedImageWorker;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::util::event::handler::BasicEventHandler','org::allbinary::input::media::image::capture::CapturedImageWorkerResultsListener';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = 'org::allbinary::logic::communication::log::LogUtil'->getInstance();
    $self->{commonStrings} = 'org::allbinary::string::CommonStrings'->getInstance();
    $self->{running} = 0 unless exists $self->{running};
    $self->{capturedImageWorkerResultsEventVector} = 'org::allbinary::util::BasicArrayListD'->new();
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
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


sub onCaptureEvent {
    my ($self, $capturedImageEvent) = @_;
    return $self->SUPER::onCaptureEvent(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::onCaptureEvent');
        $self->{capturedImageWorkerResultsEventVector}->add($capturedImageEvent);
        $self->run();
}


sub onEvent {
    my ($self, $allBinaryEventObject) = @_;
    return $self->SUPER::onEvent(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::util::event::AllBinaryEventObject'))) && __PACKAGE__->can('SUPER::onEvent');
        $self->onCaptureEvent($allBinaryEventObject);
}


sub run {
    my ($self) = @_;
    return $self->SUPER::run(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::run');
        try {
            $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, $self->{commonStrings}->{RUN});
            $self->setRunning(1);
            my $timeHelper = 'org::allbinary::time::TimeDelayHelper'->new(1000);
            $timeHelper->setStartTimeTNT();
            my $capturedImageWorkerResultsEvent = ($self->{capturedImageWorkerResultsEventVector}->get(0));
            my $screenBufferedImage = $capturedImageWorkerResultsEvent->getBufferedImage();
            'org::allbinary::input::media::image::capture::CapturedImageInputOutput'->new()->save($screenBufferedImage, $capturedImageWorkerResultsEvent->getFrame());
            $self->{capturedImageWorkerResultsEventVector}->remove($capturedImageWorkerResultsEvent);
            $self->{logUtil}->putF('org::allbinary::string::CommonLabels'->getInstance()->{ELAPSED} + $timeHelper->getElapsedTNT(), $self, $self->{commonStrings}->{RUN});
            $self->setRunning(0);
            $self->{logUtil}->putF($self->{commonStrings}->{END}, $self, $self->{commonStrings}->{RUN});
        } catch ($e) {
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{RUN}, $e);
        }
}

use java::lang::Object ();
# use java::awt::image::BufferedImage ();
use org::allbinary::util::BasicArrayList ();
use org::allbinary::util::BasicArrayListD ();
use org::allbinary::logic::StdUtil ();
use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::logic::util::event::AllBinaryEventObject ();
use org::allbinary::logic::util::event::handler::BasicEventHandler ();
use org::allbinary::string::CommonLabels ();
use org::allbinary::string::CommonStrings ();
use org::allbinary::time::TimeDelayHelper ();
use org::allbinary::input::media::image::capture::CapturedImageWorkerResultsListener ();
use org::allbinary::input::media::image::capture::CapturedImageInputOutput ();

1;

