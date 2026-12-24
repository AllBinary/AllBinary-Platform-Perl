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

package org::allbinary::media::image::search::ImageComparisonSearchWorker;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::util::event::handler::BasicEventHandler','org::allbinary::media::image::comparison::ImageComparisonResultsListener';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{imageComparisonInfoVector} = undef unless exists $self->{imageComparisonInfoVector};
    $self->{index} = 0 unless exists $self->{index};
    $self->{running} = 0 unless exists $self->{running};
    $self->{imageSearchConstraintsInterface} = undef unless exists $self->{imageSearchConstraintsInterface};
}


sub new {
    my ($class, $imageSearchConstraintsInterface) = @_;
    @{$java::lang::Object::jpre{$class}}{'index', 'running'} = (0, 0); my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{imageComparisonInfoVector} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        $self->{imageSearchConstraintsInterface} = $imageSearchConstraintsInterface;
    return $self;
}


sub onImageComparisonResultsEvent {
    my ($self, $imageComparisonResultsEvent) = @_;
    return $self->SUPER::onImageComparisonResultsEvent(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::media::image::comparison::ImageComparisonResultsEvent'))) && __PACKAGE__->can('SUPER::onImageComparisonResultsEvent');
        $self->{imageComparisonInfoVector}->add($imageComparisonResultsEvent->getImageComparisonResult());
        $self->run();
}


sub onEvent {
    my ($self, $allBinaryEventObject) = @_;
    return $self->SUPER::onEvent(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::util::event::AllBinaryEventObject'))) && __PACKAGE__->can('SUPER::onEvent');
        $self->onImageComparisonResultsEvent($allBinaryEventObject);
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


sub run {
    my ($self) = @_;
    return $self->SUPER::run(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::run');
        try {
            $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, $self->{commonStrings}->{RUN});
            $self->setRunning(1);
            my $timeHelper = ($java::lang::Object::jloaded{'org::allbinary::time::TimeDelayHelper'} // java::lang::Object::jload('org::allbinary::time::TimeDelayHelper'))->new(1000);
            $timeHelper->setStartTimeTNT();
            my $imageComparisonInfo = $self->{imageComparisonInfoVector}->get(0);
            $self->{logUtil}->putF(java::lang::Object::jstring($imageComparisonInfo), $self, $self->{commonStrings}->{RUN});
            my $latestBufferedImage = $imageComparisonInfo->getBufferedImages()->[1];
            $self->{imageComparisonInfoVector}->remove($imageComparisonInfo);
            $self->{index} = do { use integer; $self->{index} + 1 };
            $self->{logUtil}->putF((($java::lang::Object::jloaded{'org::allbinary::string::CommonLabels'} // java::lang::Object::jload('org::allbinary::string::CommonLabels'))->getInstance()->{ELAPSED} // 'null') . $timeHelper->getElapsedTNT(), $self, $self->{commonStrings}->{RUN});
            $self->setRunning(0);
            $self->{logUtil}->putF($self->{commonStrings}->{END}, $self, $self->{commonStrings}->{RUN});
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{RUN}, $e);
            } else { die $jexception; }}
}

use java::lang::Object ();
# use java::awt::image::BufferedImage ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::util::event::AllBinaryEventObject ();
use org::allbinary::logic::util::event::handler::BasicEventHandler ();
# lazy: use org::allbinary::media::image::comparison::ImageComparisonResult ();
# lazy: use org::allbinary::media::image::comparison::ImageComparisonResultsEvent ();
use org::allbinary::media::image::comparison::ImageComparisonResultsListener ();
# lazy: use org::allbinary::string::CommonLabels ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::time::TimeDelayHelper ();

1;

