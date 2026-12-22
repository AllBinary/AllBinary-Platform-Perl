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

package org::allbinary::input::automation::module::generic::GenericInputAutomationWorker;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::input::automation::module::AbstractInputAutomationWorker';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{PROCESS_DATA_WORKER_RESULTS} = "processDataWorkerResults";
    $self->{lastFrame} = -1;
    $self->{frame} = undef unless exists $self->{frame};
    $self->{genericProfile} = undef unless exists $self->{genericProfile};
}


sub new {
    my ($class, $inputAutomationActionInterface, $genericProfile, $motionRectangleConstraintsInterface, $imageComparatorConstraintsInterface) = @_;
    my $self = $class->SUPER::new($inputAutomationActionInterface);
    _init_fields($self);
        # super(...) made $self above
        $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, $self->{commonStrings}->{CONSTRUCTOR});
        $self->setCaptureWorker(($java::lang::Object::jloaded{'org::allbinary::input::automation::module::generic::GenericProfileCaptureWorkerFactory'} // java::lang::Object::jload('org::allbinary::input::automation::module::generic::GenericProfileCaptureWorkerFactory'))->getInstance($genericProfile));
        $self->setInputAutomationActionInterface($inputAutomationActionInterface);
        $self->setImageComparisonWorker(($java::lang::Object::jloaded{'org::allbinary::media::image::comparison::ImageComparisonWorker'} // java::lang::Object::jload('org::allbinary::media::image::comparison::ImageComparisonWorker'))->new($imageComparatorConstraintsInterface));
        $self->setMotionRectanglesWorker(($java::lang::Object::jloaded{'org::allbinary::media::image::comparison::motion::MotionRectanglesWorker'} // java::lang::Object::jload('org::allbinary::media::image::comparison::motion::MotionRectanglesWorker'))->new($motionRectangleConstraintsInterface));
        $self->setGenericProfile($genericProfile);
        my $vector = $self->getGenericProfile()->getGenericProfileDataWorkerTypeVector();
        my $size = $vector->size();
        for (my $index = 0; $index < $size; $index++) {
            my $genericProfileDataWorkerType = $vector->get($index);
            $self->{logUtil}->putF("Adding Listener: " . ($genericProfileDataWorkerType // 'null'), $self, $self->{commonStrings}->{CONSTRUCTOR});
            if (java::lang::Object::jsame($genericProfileDataWorkerType, ($org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType::COMPARISON // java::lang::Object::jstatic('org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType', 'COMPARISON')))
            ) {
                $self->getCaptureWorker()->addListenerInterface($self->getImageComparisonWorker());
            } elsif (java::lang::Object::jsame($genericProfileDataWorkerType, ($org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType::MOTION // java::lang::Object::jstatic('org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType', 'MOTION')))
            ) {
                $self->getImageComparisonWorker()->addListenerInterface($self->getMotionRectanglesWorker());
            }
        }
    return $self;
}


# throws Exception
sub processDataWorkerResults {
    my ($self) = @_;
    return $self->SUPER::processDataWorkerResults(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::processDataWorkerResults');
        $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, $self->{PROCESS_DATA_WORKER_RESULTS});
        $self->waitForDataWorkers();
        my $cacheInterface = ($java::lang::Object::jloaded{'org::allbinary::input::media::image::capture::CapturedBufferedImagesCacheSingleton'} // java::lang::Object::jload('org::allbinary::input::media::image::capture::CapturedBufferedImagesCacheSingleton'))->getInstance();
        my $keyArray = $cacheInterface->keySet()->toArray();
        if (scalar(@{$keyArray}) > 0) {
            $self->{logUtil}->putF("Image Available", $self, $self->{PROCESS_DATA_WORKER_RESULTS});
            $self->setFrame($keyArray->[scalar(@{$keyArray}) - 1]);
            if ($self->getFrame() > $self->{lastFrame}) {
                $self->{logUtil}->putF("Processing new frame: " . ($self->getFrame() // 'null'), $self, $self->{PROCESS_DATA_WORKER_RESULTS});
                my $hashMap = $self->getGenericProfile()->getGenericProfileActions()->getHashMap();
                my $set = $hashMap->keySet();
                $self->{logUtil}->putF("Processing " . $set->size() . "Actions", $self, $self->{PROCESS_DATA_WORKER_RESULTS});
                my $actionNameArray = $set->toArray();
                my $size = scalar(@{$actionNameArray});
                for (my $index = 0; $index < $size; $index++) {
                    my $actionNameString = $actionNameArray->[$index];
                    $self->{logUtil}->putF("Processing Action: " . ($actionNameString // 'null'), $self, $self->{PROCESS_DATA_WORKER_RESULTS});
                    my $genericProfileAction = $hashMap->get($actionNameString);
                    my $genericProfileActionScript = $genericProfileAction->getGenericProfileActionScript();
                    my $vector = $genericProfileActionScript->getProfileActionConditionInterfaceVector();
                    ($java::lang::Object::jloaded{'org::allbinary::input::automation::module::generic::CaptureWorkerUtil'} // java::lang::Object::jload('org::allbinary::input::automation::module::generic::CaptureWorkerUtil'))->processProfileActionConditions($vector, $self->getFrame());
                }
                $self->{lastFrame} = $self->getFrame();
            }
        } else {
            $self->{logUtil}->putF("Image Not Available", $self, $self->{PROCESS_DATA_WORKER_RESULTS});
        }
}


# throws Exception
sub process {
    my ($self) = @_;
    return $self->SUPER::process(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::process');
        $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, $self->{commonStrings}->{PROCESS});
        $self->startDataWorkers();
        $self->processDataWorkerResults();
}


sub getGenericProfile {
    my ($self) = @_;
    return $self->SUPER::getGenericProfile(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getGenericProfile');
        return $self->{genericProfile};
}


sub setGenericProfile {
    my ($self, $genericProfile) = @_;
    return $self->SUPER::setGenericProfile(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::input::automation::module::generic::configuration::profile::GenericProfile'))) && __PACKAGE__->can('SUPER::setGenericProfile');
        $self->{genericProfile} = $genericProfile;
}


sub getFrame {
    my ($self) = @_;
    return $self->SUPER::getFrame(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getFrame');
        return $self->{frame};
}


sub setFrame {
    my ($self, $frame) = @_;
    return $self->SUPER::setFrame(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setFrame');
        $self->{frame} = $frame;
}

use java::lang::Object ();
use java::util::HashMap ();
use java::util::Set ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
use org::allbinary::input::automation::module::AbstractInputAutomationWorker ();
# lazy: use org::allbinary::input::automation::module::InputAutomationActionInterface ();
# lazy: use org::allbinary::input::automation::module::generic::configuration::profile::GenericProfile ();
use org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType ();
# lazy: use org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileAction ();
# lazy: use org::allbinary::input::automation::module::generic::configuration::profile::actions::script::GenericProfileActionScript ();
# lazy: use org::allbinary::input::media::image::capture::CapturedBufferedImagesCacheSingleton ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::util::cache::J2SECacheInterface ();
# lazy: use org::allbinary::media::image::comparison::ImageComparatorConstraintsInterface ();
# lazy: use org::allbinary::media::image::comparison::ImageComparisonWorker ();
# lazy: use org::allbinary::media::image::comparison::motion::MotionRectangleConstraintsInterface ();
# lazy: use org::allbinary::media::image::comparison::motion::MotionRectanglesWorker ();
# lazy: use org::allbinary::input::automation::module::generic::GenericProfileCaptureWorkerFactory ();
# lazy: use org::allbinary::input::automation::module::generic::CaptureWorkerUtil ();

1;

