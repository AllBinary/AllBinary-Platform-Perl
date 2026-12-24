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

package org::allbinary::media::image::comparison::motion::TestInputForMotionRectanglesResultsWorker;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use Time::HiRes ();
use parent -norequire,'java::lang::Object','org::allbinary::media::image::comparison::motion::MotionRectanglesResultsListener';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{index} = 0 unless exists $self->{index};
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
    my ($self, $motionRectanglesImageComparisonResultsEvent) = @_;
        $self->getMotionRectanglesVector()->add($motionRectanglesImageComparisonResultsEvent->getMotionRectangles());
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
            my $motionRectangles = $self->getMotionRectanglesVector()->get(0);
            my $motionRectangleVector = $motionRectangles->getVector();
            if ($motionRectangleVector->size() > 0) {
                my $rectangle = $motionRectangleVector->get(0);
                my $robotHashtable = ($java::lang::Object::jloaded{'org::allbinary::input::automation::robot::InputRobotFactory'} // java::lang::Object::jload('org::allbinary::input::automation::robot::InputRobotFactory'))->getInstance()->get();
                my $inputTypeNameArray = $robotHashtable->keySet()->toArray();
                my $size = scalar(@{$inputTypeNameArray});
                for (my $index = 0; $index < $size; $index++) {
                    my $inputTypeNameString = $inputTypeNameArray->[$index];
                    my $inputRobotInterface = $robotHashtable->get($inputTypeNameString);
                    $inputRobotInterface->mouseMoveToTarget($rectangle);
                    if (($inputRobotInterface->getName() cmp ($org::allbinary::input::automation::robot::TempInputRobotNames::DX_NAME // java::lang::Object::jstatic('org::allbinary::input::automation::robot::TempInputRobotNames', 'DX_NAME'))) == 0) {
                        $inputRobotInterface->mousePress(($java::awt::event::InputEvent::BUTTON1_MASK // java::lang::Object::jstatic('java::awt::event::InputEvent', 'BUTTON1_MASK')));
                        'java::lang::Thread'->sleep(300);
                        $inputRobotInterface->mouseRelease(($java::awt::event::InputEvent::BUTTON1_MASK // java::lang::Object::jstatic('java::awt::event::InputEvent', 'BUTTON1_MASK')));
                        $inputRobotInterface->mousePress(($java::awt::event::InputEvent::BUTTON2_MASK // java::lang::Object::jstatic('java::awt::event::InputEvent', 'BUTTON2_MASK')));
                        'java::lang::Thread'->sleep(300);
                        $inputRobotInterface->mouseRelease(($java::awt::event::InputEvent::BUTTON2_MASK // java::lang::Object::jstatic('java::awt::event::InputEvent', 'BUTTON2_MASK')));
                        $inputRobotInterface->mousePress(($java::awt::event::InputEvent::BUTTON3_MASK // java::lang::Object::jstatic('java::awt::event::InputEvent', 'BUTTON3_MASK')));
                        'java::lang::Thread'->sleep(300);
                        $inputRobotInterface->mouseRelease(($java::awt::event::InputEvent::BUTTON3_MASK // java::lang::Object::jstatic('java::awt::event::InputEvent', 'BUTTON3_MASK')));
                        $inputRobotInterface->keyPress(($java::awt::event::KeyEvent::VK_1 // java::lang::Object::jstatic('java::awt::event::KeyEvent', 'VK_1')));
                        'java::lang::Thread'->sleep(300);
                        $inputRobotInterface->keyRelease(($java::awt::event::KeyEvent::VK_1 // java::lang::Object::jstatic('java::awt::event::KeyEvent', 'VK_1')));
                        $inputRobotInterface->keyPress(($java::awt::event::KeyEvent::VK_2 // java::lang::Object::jstatic('java::awt::event::KeyEvent', 'VK_2')));
                        'java::lang::Thread'->sleep(300);
                        $inputRobotInterface->keyRelease(($java::awt::event::KeyEvent::VK_2 // java::lang::Object::jstatic('java::awt::event::KeyEvent', 'VK_2')));
                        $inputRobotInterface->keyPress(($java::awt::event::KeyEvent::VK_3 // java::lang::Object::jstatic('java::awt::event::KeyEvent', 'VK_3')));
                        'java::lang::Thread'->sleep(300);
                        $inputRobotInterface->keyRelease(($java::awt::event::KeyEvent::VK_3 // java::lang::Object::jstatic('java::awt::event::KeyEvent', 'VK_3')));
                        $inputRobotInterface->keyPress(($java::awt::event::KeyEvent::VK_4 // java::lang::Object::jstatic('java::awt::event::KeyEvent', 'VK_4')));
                        'java::lang::Thread'->sleep(300);
                        $inputRobotInterface->keyRelease(($java::awt::event::KeyEvent::VK_4 // java::lang::Object::jstatic('java::awt::event::KeyEvent', 'VK_4')));
                        $inputRobotInterface->keyPress(($java::awt::event::KeyEvent::VK_F1 // java::lang::Object::jstatic('java::awt::event::KeyEvent', 'VK_F1')));
                        'java::lang::Thread'->sleep(300);
                        $inputRobotInterface->keyRelease(($java::awt::event::KeyEvent::VK_F1 // java::lang::Object::jstatic('java::awt::event::KeyEvent', 'VK_F1')));
                    }
                }
            }
            $self->{index} = do { use integer; $self->{index} + 1 };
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
# use java::awt::Rectangle ();
# use java::awt::event::InputEvent ();
# use java::awt::event::KeyEvent ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::input::automation::robot::InputRobotFactory ();
# lazy: use org::allbinary::input::automation::robot::InputRobotInterface ();
use org::allbinary::input::automation::robot::TempInputRobotNames ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::util::event::AllBinaryEventObject ();
# lazy: use org::allbinary::string::CommonLabels ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::time::TimeDelayHelper ();
# lazy: use org::allbinary::util::ABHashtable ();
use org::allbinary::media::image::comparison::motion::MotionRectanglesResultsListener ();
use java::lang::Thread ();

1;

