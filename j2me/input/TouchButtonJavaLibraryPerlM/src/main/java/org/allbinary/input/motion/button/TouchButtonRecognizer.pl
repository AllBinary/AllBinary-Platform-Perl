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

package org::allbinary::input::motion::button::TouchButtonRecognizer;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{rectangleCollisionUtil} = ($java::lang::Object::jloaded{'org::allbinary::math::RectangleCollisionUtil'} // java::lang::Object::jload('org::allbinary::math::RectangleCollisionUtil'))->getInstance();
    $self->{upGameKeyEventHandler} = ($java::lang::Object::jloaded{'org::allbinary::game::input::event::UpGameKeyEventHandler'} // java::lang::Object::jload('org::allbinary::game::input::event::UpGameKeyEventHandler'))->getInstance();
    $self->{downGameKeyEventHandler} = ($java::lang::Object::jloaded{'org::allbinary::game::input::event::DownGameKeyEventHandler'} // java::lang::Object::jload('org::allbinary::game::input::event::DownGameKeyEventHandler'))->getInstance();
    $self->{lastPressedTouchButtonInput} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::BasicTouchInputFactory'} // java::lang::Object::jload('org::allbinary::input::motion::button::BasicTouchInputFactory'))->getInstance()->{NONE};
    $self->{currentlyPressedTouchButtonSingleton} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::CurrentlyPressedTouchButtonSingleton'} // java::lang::Object::jload('org::allbinary::input::motion::button::CurrentlyPressedTouchButtonSingleton'))->getInstance();
    $self->{releaseHelper} = undef unless exists $self->{releaseHelper};
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        if (($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchScreenFactory'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchScreenFactory'))->getInstance()->isMultiTouch()) {
            $self->{releaseHelper} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::MultitouchReleaseHelper'} // java::lang::Object::jload('org::allbinary::input::motion::button::MultitouchReleaseHelper'))->new($self);
        } else {
            $self->{releaseHelper} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::ReleaseHelper'} // java::lang::Object::jload('org::allbinary::input::motion::button::ReleaseHelper'))->new($self);
        }
    return $self;
}


# throws Exception
sub processRelease {
    my ($self, $touchButtonInput, $deviceId) = @_;
        $self->{releaseHelper}->release($touchButtonInput, $deviceId);
        my $gameKeyEvent = $touchButtonInput->getGameKeyEvent();
        $self->{upGameKeyEventHandler}->fireEvent($gameKeyEvent);
        $self->{upGameKeyEventHandler}->getInstanceForDevice($deviceId)->fireEvent($gameKeyEvent);
        $self->{currentlyPressedTouchButtonSingleton}->remove($touchButtonInput);
}


# throws Exception
sub releaseTouchButtonInput {
    my ($self, $x, $y, $deviceId) = @_;
        my $touchButtonInput = $self->{lastPressedTouchButtonInput};
        if ($self->{currentlyPressedTouchButtonSingleton}->contains($touchButtonInput)) {
            $self->{lastPressedTouchButtonInput} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::BasicTouchInputFactory'} // java::lang::Object::jload('org::allbinary::input::motion::button::BasicTouchInputFactory'))->getInstance()->{NONE};
            $self->processRelease($touchButtonInput, $deviceId);
            return 1;
        } else {
            my $list = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButtonFactory'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButtonFactory'))->getInstance()->getList();
            my $rectangle = undef;
            my $point = undef;
            my $touchButton = undef;
            for (my $index = (((($list->size() - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
                $touchButton = $list->{objectArray}->[$index];
                $rectangle = $touchButton->getRectangle();
                $point = $rectangle->getPoint();
                if ($self->{rectangleCollisionUtil}->isInside($point->getX(), $point->getY(), $rectangle->getMaxX(), $rectangle->getMaxY(), $x, $y)) {
                    $touchButtonInput = $touchButton->getTouchButtonInput();
                    $self->processRelease($touchButtonInput, $deviceId);
                    return 1;
                }
            }
        }
        return 0;
}


# throws Exception
sub pressTouchButtonInput {
    my ($self, $x, $y, $deviceId) = @_;
        my $list = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButtonFactory'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButtonFactory'))->getInstance()->getList();
        my $rectangle = undef;
        my $point = undef;
        my $touchButton = undef;
        my $touchButtonInput = undef;
        my $gameKeyEvent = undef;
        for (my $index = (((($list->size() - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
            $touchButton = $list->{objectArray}->[$index];
            $rectangle = $touchButton->getRectangle();
            $point = $rectangle->getPoint();
            if ($self->{rectangleCollisionUtil}->isInside($point->getX(), $point->getY(), $rectangle->getMaxX(), $rectangle->getMaxY(), $x, $y)) {
                $touchButtonInput = $touchButton->getTouchButtonInput();
                if (!($self->{currentlyPressedTouchButtonSingleton}->contains($touchButtonInput))) {
                    $self->{releaseHelper}->release($touchButtonInput, $deviceId);
                    $self->{lastPressedTouchButtonInput} = $touchButtonInput;
                    $self->{currentlyPressedTouchButtonSingleton}->add($touchButtonInput);
                    $gameKeyEvent = $touchButtonInput->getGameKeyEvent();
                    $self->{downGameKeyEventHandler}->fireEvent($gameKeyEvent);
                    $self->{downGameKeyEventHandler}->getInstanceForDevice($deviceId)->fireEvent($gameKeyEvent);
                }
                return 1;
            }
        }
        return 0;
}

use java::lang::Object ();
# lazy: use org::allbinary::game::input::event::DownGameKeyEventHandler ();
# lazy: use org::allbinary::game::input::event::GameKeyEvent ();
# lazy: use org::allbinary::game::input::event::UpGameKeyEventHandler ();
# lazy: use org::allbinary::graphics::GPoint ();
# lazy: use org::allbinary::graphics::Rectangle ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::math::RectangleCollisionUtil ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::input::motion::button::BasicTouchInputFactory ();
# lazy: use org::allbinary::input::motion::button::CurrentlyPressedTouchButtonSingleton ();
# lazy: use org::allbinary::input::motion::button::TouchScreenFactory ();
# lazy: use org::allbinary::input::motion::button::ReleaseHelper ();
# lazy: use org::allbinary::input::motion::button::MultitouchReleaseHelper ();
# lazy: use org::allbinary::input::motion::button::TouchButtonFactory ();

1;

