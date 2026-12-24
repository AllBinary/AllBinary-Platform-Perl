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

package org::allbinary::game::displayable::canvas::PopupMenuInputProcessor;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::displayable::canvas::BasicMenuInputProcessor';


sub _init_fields {
    my ($self) = @_;
    $self->{rectangleCollisionUtil} = ($java::lang::Object::jloaded{'org::allbinary::math::RectangleCollisionUtil'} // java::lang::Object::jload('org::allbinary::math::RectangleCollisionUtil'))->getInstance();
    $self->{CLICK_DELAY} = 120;
    $self->{clickTimeHelper} = ($java::lang::Object::jloaded{'org::allbinary::time::TimeDelayHelper'} // java::lang::Object::jload('org::allbinary::time::TimeDelayHelper'))->new($self->{CLICK_DELAY});
    $self->{rectangle} = undef unless exists $self->{rectangle};
}


sub new {
    my ($class, $gameKeyEventList, $playerInputId, $gameCanvas, $rectangle) = @_;
    @{$java::lang::Object::jpre{$class}}{'CLICK_DELAY'} = (0); my $self = $class->SUPER::new($gameKeyEventList, $playerInputId, $gameCanvas);
    _init_fields($self);
        # super(...) made $self above
        $self->{rectangle} = $rectangle;
    return $self;
}


sub init {
    my ($self, $rectangle) = @_;
    return $self->SUPER::init(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::graphics::Rectangle'))) && __PACKAGE__->can('SUPER::init');
        $self->{rectangle} = $rectangle;
}


# throws Exception
sub processInput {
    my ($self, $key) = @_;
    return $self->SUPER::processInput(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::processInput');
        if ($key == ($javax::microedition::lcdui::Canvas::KEY_STAR // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'KEY_STAR'))) {
            my $gameCanvas = $self->getCanvas();
            $gameCanvas->toggleMenu();
            return 1;
        }
        return 0;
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
                if (defined($gameKeyEvent)) {
                    $key = $gameKeyEvent->getKey();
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
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, ($java::lang::Object::jloaded{'org::allbinary::game::input::GameInputStrings'} // java::lang::Object::jload('org::allbinary::game::input::GameInputStrings'))->getInstance()->{PROCESS_INPUT}, $e);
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
        if (!defined($motionGestureEvent)) {
            $self->{logUtil}->putF("Exception: Bug", $self, $self->{gameInputStrings}->{PROCESS_MOTION_INPUT});
            return;
        }
        my $touchMotionGestureFactory = ($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::TouchMotionGestureFactory'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::TouchMotionGestureFactory'))->getInstance();
        my $motionGestureInput = $motionGestureEvent->getMotionGesture();
        if (java::lang::Object::jsame($motionGestureInput, $touchMotionGestureFactory->{RELEASED})
            ) {
            my $point = $motionGestureEvent->getCurrentPoint();
            my $rectPoint = $self->{rectangle}->getPoint();
            if ($self->{rectangleCollisionUtil}->isInside($rectPoint->getX(), $rectPoint->getY(), (((($self->{rectangle}->getMaxX() + 20) & 4294967295) ^ 2147483648) - 2147483648), $self->{rectangle}->getMaxY(), $point->getX(), $point->getY())) {
                if ($self->{clickTimeHelper}->isTimeTNT()) {
                    my $gameCanvas = $self->getCanvas();
                    $gameCanvas->toggleMenu();
                }
            }
        }
}

use java::lang::Object ();
use javax::microedition::lcdui::Canvas ();
# lazy: use org::allbinary::game::input::GameInputStrings ();
# lazy: use org::allbinary::game::input::event::GameKeyEvent ();
# lazy: use org::allbinary::graphics::GPoint ();
# lazy: use org::allbinary::graphics::Rectangle ();
# lazy: use org::allbinary::graphics::displayable::MyCanvas ();
# lazy: use org::allbinary::input::motion::gesture::MotionGestureInput ();
# lazy: use org::allbinary::input::motion::gesture::TouchMotionGestureFactory ();
# lazy: use org::allbinary::input::motion::gesture::observer::MotionGestureEvent ();
# lazy: use org::allbinary::logic::communication::log::PreLogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::math::RectangleCollisionUtil ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::time::TimeDelayHelper ();
# lazy: use org::allbinary::util::BasicArrayList ();
use org::allbinary::game::displayable::canvas::BasicMenuInputProcessor ();

1;

