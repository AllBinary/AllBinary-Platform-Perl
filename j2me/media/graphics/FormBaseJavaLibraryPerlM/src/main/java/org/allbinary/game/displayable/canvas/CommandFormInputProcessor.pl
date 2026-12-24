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

#In general allow scrolling of the menu and selection the center item
package org::allbinary::game::displayable::canvas::CommandFormInputProcessor;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::displayable::canvas::BasicMenuInputProcessor';


sub _init_fields {
    my ($self) = @_;
    $self->{MOTION_GESTURE_SOURCE_ID} = ($java::lang::Object::jloaded{'org::allbinary::game::input::event::GameKeyEventFactory'} // java::lang::Object::jload('org::allbinary::game::input::event::GameKeyEventFactory'))->getInstance()->{MOTION_GESTURE_SOURCE_ID};
    $self->{CLICK_DELAY} = 150;
    $self->{clickTimeHelper} = ($java::lang::Object::jloaded{'org::allbinary::time::TimeDelayHelper'} // java::lang::Object::jload('org::allbinary::time::TimeDelayHelper'))->new($self->{CLICK_DELAY});
    $self->{DOUBLE_CLICK_DELAY} = 1200;
    $self->{doubleClickTimeHelper} = ($java::lang::Object::jloaded{'org::allbinary::time::TimeDelayHelper'} // java::lang::Object::jload('org::allbinary::time::TimeDelayHelper'))->new($self->{DOUBLE_CLICK_DELAY});
    $self->{isSingleKeyProcessing} = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::InputFeatureFactory'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::InputFeatureFactory'))->getInstance()->isSingleKeyProcessing();
    $self->{form} = undef unless exists $self->{form};
    $self->{hasPressed} = 0;
    $self->{PROCESS_COMMAND} = "processCommand";
    $self->{NAME_LABEL} = " ScrollSelectionForm: ";
}


sub new {
    my ($class, $gameKeyEventList, $playerInputId, $gameCanvas, $form) = @_;
    @{$java::lang::Object::jpre{$class}}{'MOTION_GESTURE_SOURCE_ID', 'CLICK_DELAY', 'DOUBLE_CLICK_DELAY', 'isSingleKeyProcessing', 'hasPressed'} = (0, 0, 0, 0, 0); my $self = $class->SUPER::new($gameKeyEventList, $playerInputId, $gameCanvas);
    _init_fields($self);
        # super(...) made $self above
        $self->{form} = $form;
    return $self;
}


# throws Exception
sub processInput {
    my ($self, $key) = @_;
    return $self->SUPER::processInput(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::processInput');
        if ($key == ($javax::microedition::lcdui::Canvas::LEFT // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'LEFT')) || $key == ($javax::microedition::lcdui::Canvas::RIGHT // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'RIGHT')) || $key == ($javax::microedition::lcdui::Canvas::UP // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'UP')) || $key == ($javax::microedition::lcdui::Canvas::DOWN // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'DOWN'))) {
            ($java::lang::Object::jloaded{'org::allbinary::media::audio::PrimaryPlayerQueueFactory'} // java::lang::Object::jload('org::allbinary::media::audio::PrimaryPlayerQueueFactory'))->getInstance()->add(($java::lang::Object::jloaded{'org::allbinary::media::audio::SelectSound'} // java::lang::Object::jload('org::allbinary::media::audio::SelectSound'))->getInstance());
            $self->{form}->processInputKey($key);
            return 1;
        } elsif ($key == ($javax::microedition::lcdui::Canvas::FIRE // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'FIRE'))) {
            ($java::lang::Object::jloaded{'org::allbinary::media::audio::PrimaryPlayerQueueFactory'} // java::lang::Object::jload('org::allbinary::media::audio::PrimaryPlayerQueueFactory'))->getInstance()->add(($java::lang::Object::jloaded{'org::allbinary::media::audio::SelectSound'} // java::lang::Object::jload('org::allbinary::media::audio::SelectSound'))->getInstance());
            return $self->processCommand();
        }
        return 0;
}


sub processCommand {
    my ($self) = @_;
    return $self->SUPER::processCommand(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::processCommand');
        my $commandCurrentSelectionForm = $self->{form};
        my $command = $commandCurrentSelectionForm->getSelectedCommand();
        $self->{logUtil}->putF(java::lang::Object::jstring($command), $self, $self->{PROCESS_COMMAND});
        my $features = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::Features'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::Features'))->getInstance();
        my $openGLFeatureFactory = ($java::lang::Object::jloaded{'org::allbinary::graphics::opengles::OpenGLFeatureFactory'} // java::lang::Object::jload('org::allbinary::graphics::opengles::OpenGLFeatureFactory'))->getInstance();
        if (($org::allbinary::game::layer::SWTUtil::isSWT // java::lang::Object::jstatic('org::allbinary::game::layer::SWTUtil', 'isSWT')) && $features->isFeature($openGLFeatureFactory->{OPENGL}) && !java::lang::Object::jsame($command, ($java::lang::Object::jloaded{'org::allbinary::game::commands::GameCommandsFactory'} // java::lang::Object::jload('org::allbinary::game::commands::GameCommandsFactory'))->getInstance()->{EXIT_COMMAND})
            ) {
            ($java::lang::Object::jloaded{'org::allbinary::game::displayable::canvas::CommandRunnable'} // java::lang::Object::jload('org::allbinary::game::displayable::canvas::CommandRunnable'))->new($self, $command)->run();
        } else {
            ($java::lang::Object::jloaded{'org::allbinary::thread::PrimaryThreadPool'} // java::lang::Object::jload('org::allbinary::thread::PrimaryThreadPool'))->getInstance()->runTask(($java::lang::Object::jloaded{'org::allbinary::game::displayable::canvas::CommandRunnable'} // java::lang::Object::jload('org::allbinary::game::displayable::canvas::CommandRunnable'))->new($self, $command));
        }
        if (java::lang::Object::jsame($command, ($java::lang::Object::jloaded{'org::allbinary::game::commands::GameCommandsFactory'} // java::lang::Object::jload('org::allbinary::game::commands::GameCommandsFactory'))->getInstance()->{QUIT_COMMAND})
            ) {
            return -1;
        } else {
            return 1;
        }
}


# throws Exception
sub processInputList {
    my ($self) = @_;
    return $self->SUPER::processInputList(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::processInputList');
        try {
            my $motionInputsIndex = $self->processMotionInputs();
            my $list = $self->getGameKeyEventList();
            my $size = $list->size();
            my $key = 0;
            my $gameKeyEvent = undef;
            for (my $index = 0; $index < $size; $index++) {
                $gameKeyEvent = $list->{objectArray}->[$index];
                $key = $gameKeyEvent->getKey();
                if ($gameKeyEvent->getSourceId() != $self->{MOTION_GESTURE_SOURCE_ID}) {
                    if ($self->processInput($key) == 1) {
                        last;
                    }
                }
            }
            $self->clear();
            if ($size > 0 || $motionInputsIndex >= 0) {
                return 1;
            } else {
                return -1;
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{gameInputStrings}->{PROCESS_INPUT}, $e);
            return -1;
            } else { die $jexception; }}
}


# throws Exception
sub processMotionInputs {
    my ($self) = @_;
    return $self->SUPER::processMotionInputs(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::processMotionInputs');
        my $lastIndex = (((($self->{motionGestureEventList}->size() - 1) & 4294967295) ^ 2147483648) - 2147483648);
        if ($lastIndex >= 0) {
            my $motionGestureEvent = $self->{motionGestureEventList}->{objectArray}->[$lastIndex];
            $self->processMotionInput($motionGestureEvent);
        }
        $self->{motionGestureEventList}->clear();
        return $lastIndex;
}


# throws Exception
sub processMotionInput {
    my ($self, $motionGestureEvent) = @_;
    return $self->SUPER::processMotionInput(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent'))) && __PACKAGE__->can('SUPER::processMotionInput');
        my $touchMotionGestureFactory = ($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::TouchMotionGestureFactory'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::TouchMotionGestureFactory'))->getInstance();
        my $motionGestureInput = $motionGestureEvent->getMotionGesture();
        if (java::lang::Object::jsame($motionGestureInput, $touchMotionGestureFactory->{RELEASED})
            ) {
            my $point = $motionGestureEvent->getCurrentPoint();
            if ($self->{form}->isInForm($point)) {
                my $index = $self->{form}->getSelectedIndexForPoint($point);
                if ($index != -1) {
                    ($java::lang::Object::jloaded{'org::allbinary::media::audio::PrimaryPlayerQueueFactory'} // java::lang::Object::jload('org::allbinary::media::audio::PrimaryPlayerQueueFactory'))->getInstance()->add(($java::lang::Object::jloaded{'org::allbinary::media::audio::SelectSound'} // java::lang::Object::jload('org::allbinary::media::audio::SelectSound'))->getInstance());
                    if ($index == $self->{form}->getSelectedIndex()) {
                        if ($self->{clickTimeHelper}->isTimeTNT()) {
                            $self->processCommand();
                        }
                    } else {
                        $self->{form}->setSelectedIndex($index);
                    }
                } else {
                }
            }
            if ($self->{hasPressed}) {
                if (!($self->{doubleClickTimeHelper}->isTimeTNT())) {
                    $self->{logUtil}->putF("Double Press", $self, $self->{gameInputStrings}->{PROCESS_MOTION_INPUT});
                    $self->processCommand();
                }
                $self->{doubleClickTimeHelper}->{delay} = $self->{DOUBLE_CLICK_DELAY};
                $self->{doubleClickTimeHelper}->setStartTimeTNT();
            }
            $self->{hasPressed} = 0;
        } elsif (java::lang::Object::jsame($motionGestureInput, $touchMotionGestureFactory->{PRESSED})
            ) {
            $self->{doubleClickTimeHelper}->{delay} = 0;
            $self->{hasPressed} = 1;
        }
}


sub toString {
    my ($self) = @_;
    return $self->SUPER::toString(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toString');
        return java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($self->SUPER::toString())->append($self->{NAME_LABEL})->append(java::lang::Object::jstring($self->{form})));
}

use java::lang::Object ();
use javax::microedition::lcdui::Canvas ();
# lazy: use javax::microedition::lcdui::Command ();
# lazy: use org::allbinary::game::commands::GameCommandsFactory ();
# lazy: use org::allbinary::game::configuration::feature::Features ();
# lazy: use org::allbinary::game::configuration::feature::InputFeatureFactory ();
# lazy: use org::allbinary::game::input::event::GameKeyEvent ();
# lazy: use org::allbinary::game::input::event::GameKeyEventFactory ();
use org::allbinary::game::layer::SWTUtil ();
# lazy: use org::allbinary::graphics::GPoint ();
# lazy: use org::allbinary::graphics::displayable::MyCanvas ();
# lazy: use org::allbinary::graphics::form::CommandCurrentSelectionForm ();
# lazy: use org::allbinary::graphics::form::ScrollSelectionForm ();
# lazy: use org::allbinary::graphics::opengles::OpenGLFeatureFactory ();
# lazy: use org::allbinary::input::motion::gesture::MotionGestureInput ();
# lazy: use org::allbinary::input::motion::gesture::TouchMotionGestureFactory ();
# lazy: use org::allbinary::input::motion::gesture::observer::MotionGestureEvent ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::media::audio::PrimaryPlayerQueueFactory ();
# lazy: use org::allbinary::media::audio::SelectSound ();
# lazy: use org::allbinary::thread::PrimaryThreadPool ();
# lazy: use org::allbinary::time::TimeDelayHelper ();
# lazy: use org::allbinary::util::BasicArrayList ();
use org::allbinary::game::displayable::canvas::BasicMenuInputProcessor ();
# lazy: use org::allbinary::game::displayable::canvas::CommandRunnable ();

1;

