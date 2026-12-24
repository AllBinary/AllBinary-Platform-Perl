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

package org::allbinary::media::image::comparison::motion::SaveMotionRectanglesResultsWorker;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::media::image::comparison::motion::MotionRectanglesResultsListener';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{running} = 0 unless exists $self->{running};
    $self->{motionRectanglesVector} = undef unless exists $self->{motionRectanglesVector};
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{motionRectanglesVector} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    return $self;
}


sub getMotionRectanglesVector {
    my ($self) = @_;
        return $self->{motionRectanglesVector};
}


sub onMotionRectanglesImageComparisonResultsEvent {
    my ($self, $motionRectanglesResultsEvent) = @_;
        $self->getMotionRectanglesVector()->add($motionRectanglesResultsEvent);
        $self->run();
}


sub onEvent {
    my ($self, $allBinaryEventObject) = @_;
        $self->onMotionRectanglesImageComparisonResultsEvent($allBinaryEventObject);
}


sub isRunning {
    my ($self) = @_;
        return $self->{running};
}


sub setRunning {
    my ($self, $running) = @_;
        $self->{running} = $running;
}


sub run {
    my ($self) = @_;
        try {
            $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, $self->{commonStrings}->{RUN});
            $self->setRunning(1);
            my $timeHelper = ($java::lang::Object::jloaded{'org::allbinary::time::TimeDelayHelper'} // java::lang::Object::jload('org::allbinary::time::TimeDelayHelper'))->new(1000);
            $timeHelper->setStartTimeTNT();
            my $motionRectanglesResultsEvent = $self->getMotionRectanglesVector()->get(0);
            my $motionRectangles = $motionRectanglesResultsEvent->getMotionRectangles();
            ($java::lang::Object::jloaded{'org::allbinary::media::image::comparison::motion::MotionRectanglesImageInputOutput'} // java::lang::Object::jload('org::allbinary::media::image::comparison::motion::MotionRectanglesImageInputOutput'))->new()->save($motionRectangles, $motionRectanglesResultsEvent->getFrame());
            $self->getMotionRectanglesVector()->remove($motionRectangles);
            $self->{logUtil}->putF((($java::lang::Object::jloaded{'org::allbinary::string::CommonLabels'} // java::lang::Object::jload('org::allbinary::string::CommonLabels'))->getInstance()->{ELAPSED} // 'null') . $timeHelper->getElapsedTNT(), $self, $self->{commonStrings}->{RUN});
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
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::util::event::AllBinaryEventObject ();
# lazy: use org::allbinary::string::CommonLabels ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::time::TimeDelayHelper ();
use org::allbinary::media::image::comparison::motion::MotionRectanglesResultsListener ();
# lazy: use org::allbinary::media::image::comparison::motion::MotionRectanglesImageInputOutput ();

1;

