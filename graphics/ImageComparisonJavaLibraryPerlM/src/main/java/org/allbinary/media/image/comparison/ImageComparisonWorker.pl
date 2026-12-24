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

package org::allbinary::media::image::comparison::ImageComparisonWorker;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::util::event::handler::BasicEventHandler','org::allbinary::input::media::image::capture::CapturedImageWorkerResultsListener';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{bufferedImageVector} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    $self->{imageComparatorConstraintsInterface} = undef unless exists $self->{imageComparatorConstraintsInterface};
    $self->{imageComparator} = undef unless exists $self->{imageComparator};
    $self->{running} = 0 unless exists $self->{running};
    $self->{index2} = 0 unless exists $self->{index2};
}


sub new {
    my ($class, $imageComparatorConstraintsInterface) = @_;
    @{$java::lang::Object::jpre{$class}}{'running', 'index2'} = (0, 0); my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{imageComparatorConstraintsInterface} = $imageComparatorConstraintsInterface;
        $self->{imageComparator} = ($java::lang::Object::jloaded{'org::allbinary::media::image::comparison::ImageComparator'} // java::lang::Object::jload('org::allbinary::media::image::comparison::ImageComparator'))->new($imageComparatorConstraintsInterface);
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
    my ($self, $capturedImageWorkerResultsEvent) = @_;
    return $self->SUPER::onCaptureEvent(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::input::media::image::capture::CapturedImageWorkerResultsEvent'))) && __PACKAGE__->can('SUPER::onCaptureEvent');
        $self->{bufferedImageVector}->add($capturedImageWorkerResultsEvent);
        if ($self->{bufferedImageVector}->size() > 1) {
            $self->run();
        }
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
            my $timeHelper = ($java::lang::Object::jloaded{'org::allbinary::time::TimeDelayHelper'} // java::lang::Object::jload('org::allbinary::time::TimeDelayHelper'))->new(1000);
            $timeHelper->setStartTimeTNT();
            if ($self->{imageComparatorConstraintsInterface}->isFrameAllowed($self->{index2})) {
                my $capturedImageWorkerResultsEvent = [(undef) x (2)];
                $capturedImageWorkerResultsEvent->[0] = $self->{bufferedImageVector}->get(0);
                $capturedImageWorkerResultsEvent->[1] = $self->{bufferedImageVector}->get(1);
                if ($self->{imageComparatorConstraintsInterface}->isImageValid($capturedImageWorkerResultsEvent->[0]->getBufferedImage()) && $self->{imageComparatorConstraintsInterface}->isImageValid($capturedImageWorkerResultsEvent->[1]->getBufferedImage())) {
                    my $imageComparisonResult = $self->{imageComparator}->compare($capturedImageWorkerResultsEvent->[0]->getBufferedImage(), $capturedImageWorkerResultsEvent->[1]->getBufferedImage(), $capturedImageWorkerResultsEvent->[0]->getFrame(), $capturedImageWorkerResultsEvent->[1]->getFrame(), 0);
                    my $frame = $capturedImageWorkerResultsEvent->[1]->getFrame();
                    my $imageComparisonResultFrameCacheable = ($java::lang::Object::jloaded{'org::allbinary::media::image::comparison::ImageComparisonResultFrameCacheable'} // java::lang::Object::jload('org::allbinary::media::image::comparison::ImageComparisonResultFrameCacheable'))->new($imageComparisonResult, $frame);
                    ($java::lang::Object::jloaded{'org::allbinary::media::image::comparison::ImageComparisonResultCacheSingleton'} // java::lang::Object::jload('org::allbinary::media::image::comparison::ImageComparisonResultCacheSingleton'))->getInstance()->add($imageComparisonResultFrameCacheable);
                    $self->fireEvent(($java::lang::Object::jloaded{'org::allbinary::media::image::comparison::ImageComparisonResultsEvent'} // java::lang::Object::jload('org::allbinary::media::image::comparison::ImageComparisonResultsEvent'))->new($self, $imageComparisonResult));
                    $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append("Image Comparison Result: ")->append(java::lang::Object::jstring($imageComparisonResult))->append(" for frame: ")->appendlong($frame)), $self, $self->{commonStrings}->{RUN});
                } else {
                    $self->{logUtil}->putF("An Image Was Not Valid: Image Worker Event Processing terminated", $self, $self->{commonStrings}->{RUN});
                }
            }
            $self->{bufferedImageVector}->remove(0);
            (++$self->{index2} > 2147483647 && ($self->{index2} = -2147483648));
            my $message = java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append("Frame: ")->appendint($self->{index2})->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonLabels'} // java::lang::Object::jload('org::allbinary::string::CommonLabels'))->getInstance()->{ELAPSED})->appendlong($timeHelper->getElapsedTNT()));
            $self->{logUtil}->putF($message, $self, $self->{commonStrings}->{RUN});
            $self->setRunning(0);
            $self->{logUtil}->putF($self->{commonStrings}->{END}, $self, $self->{commonStrings}->{RUN});
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{RUN}, $e);
            } else { die $jexception; }}
}

use java::lang::Object ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::input::media::image::capture::CapturedImageWorkerResultsEvent ();
use org::allbinary::input::media::image::capture::CapturedImageWorkerResultsListener ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::util::event::AllBinaryEventObject ();
use org::allbinary::logic::util::event::handler::BasicEventHandler ();
# lazy: use org::allbinary::string::CommonLabels ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::time::TimeDelayHelper ();
# lazy: use org::allbinary::media::image::comparison::ImageComparator ();
# lazy: use org::allbinary::media::image::comparison::ImageComparisonResultFrameCacheable ();
# lazy: use org::allbinary::media::image::comparison::ImageComparisonResultCacheSingleton ();
# lazy: use org::allbinary::media::image::comparison::ImageComparisonResultsEvent ();

1;

