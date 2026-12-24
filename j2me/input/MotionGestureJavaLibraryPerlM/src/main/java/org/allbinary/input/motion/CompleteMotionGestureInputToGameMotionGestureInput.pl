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

package org::allbinary::input::motion::CompleteMotionGestureInputToGameMotionGestureInput;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::input::motion::CompleteMotionGestureInputToGameMotionGestureInput'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::input::motion::CompleteMotionGestureInputToGameMotionGestureInput::instance;
}


sub init {
    my ($self) = @_;
        my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
        try {
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put("Compound Motion Gestures", $self, $commonStrings->{INIT});
            my $motionGestureConfiguration = ($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::configuration::MotionGestureConfigurationFactory'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::configuration::MotionGestureConfigurationFactory'))->getInstance();
            my $touchMotionGestureFactory = ($java::lang::Object::jloaded{'org::allbinary::input::motion::gesture::TouchMotionGestureFactory'} // java::lang::Object::jload('org::allbinary::input::motion::gesture::TouchMotionGestureFactory'))->getInstance();
            my $list = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
            $list->add($touchMotionGestureFactory->{DIAGONAL_DOWN_LEFT});
            $motionGestureConfiguration->addMotionGestureAction($list, ($java::lang::Object::jloaded{'org::allbinary::input::motion::touch::action::DiagonalDownLeftTouchInputToGameKeyEventAction'} // java::lang::Object::jload('org::allbinary::input::motion::touch::action::DiagonalDownLeftTouchInputToGameKeyEventAction'))->getInstance());
            $list = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
            $list->add($touchMotionGestureFactory->{DIAGONAL_DOWN_RIGHT});
            $motionGestureConfiguration->addMotionGestureAction($list, ($java::lang::Object::jloaded{'org::allbinary::input::motion::touch::action::DiagonalDownRightTouchInputToGameKeyEventAction'} // java::lang::Object::jload('org::allbinary::input::motion::touch::action::DiagonalDownRightTouchInputToGameKeyEventAction'))->getInstance());
            $list = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
            $list->add($touchMotionGestureFactory->{DIAGONAL_UP_LEFT});
            $motionGestureConfiguration->addMotionGestureAction($list, ($java::lang::Object::jloaded{'org::allbinary::input::motion::touch::action::DiagonalUpLeftTouchInputToGameKeyEventAction'} // java::lang::Object::jload('org::allbinary::input::motion::touch::action::DiagonalUpLeftTouchInputToGameKeyEventAction'))->getInstance());
            $list = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
            $list->add($touchMotionGestureFactory->{DIAGONAL_UP_RIGHT});
            $motionGestureConfiguration->addMotionGestureAction($list, ($java::lang::Object::jloaded{'org::allbinary::input::motion::touch::action::DiagonalUpRightTouchInputToGameKeyEventAction'} // java::lang::Object::jload('org::allbinary::input::motion::touch::action::DiagonalUpRightTouchInputToGameKeyEventAction'))->getInstance());
            $list = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
            $list->add($touchMotionGestureFactory->{LEFT});
            $motionGestureConfiguration->addMotionGestureAction($list, ($java::lang::Object::jloaded{'org::allbinary::input::motion::touch::action::LeftTouchInputToGameKeyEventAction'} // java::lang::Object::jload('org::allbinary::input::motion::touch::action::LeftTouchInputToGameKeyEventAction'))->getInstance());
            $list = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
            $list->add($touchMotionGestureFactory->{RIGHT});
            $motionGestureConfiguration->addMotionGestureAction($list, ($java::lang::Object::jloaded{'org::allbinary::input::motion::touch::action::RightTouchInputToGameKeyEventAction'} // java::lang::Object::jload('org::allbinary::input::motion::touch::action::RightTouchInputToGameKeyEventAction'))->getInstance());
            $list = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
            $list->add($touchMotionGestureFactory->{DOWN});
            $motionGestureConfiguration->addMotionGestureAction($list, ($java::lang::Object::jloaded{'org::allbinary::input::motion::touch::action::DownTouchInputToGameKeyEventAction'} // java::lang::Object::jload('org::allbinary::input::motion::touch::action::DownTouchInputToGameKeyEventAction'))->getInstance());
            $list = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
            $list->add($touchMotionGestureFactory->{UP});
            $motionGestureConfiguration->addMotionGestureAction($list, ($java::lang::Object::jloaded{'org::allbinary::input::motion::touch::action::UpTouchInputToGameKeyEventAction'} // java::lang::Object::jload('org::allbinary::input::motion::touch::action::UpTouchInputToGameKeyEventAction'))->getInstance());
            $list = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
            $list->add($touchMotionGestureFactory->{RELEASED});
            $motionGestureConfiguration->addMotionGestureAction($list, ($java::lang::Object::jloaded{'org::allbinary::input::motion::touch::action::ReleaseTouchInputToGameKeyEventAction'} // java::lang::Object::jload('org::allbinary::input::motion::touch::action::ReleaseTouchInputToGameKeyEventAction'))->getInstance());
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($commonStrings->{EXCEPTION}, $self, $commonStrings->{INIT}, $e);
            } else { die $jexception; }}
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::input::motion::gesture::TouchMotionGestureFactory ();
# lazy: use org::allbinary::input::motion::gesture::configuration::MotionGestureConfiguration ();
# lazy: use org::allbinary::input::motion::gesture::configuration::MotionGestureConfigurationFactory ();
# lazy: use org::allbinary::input::motion::touch::action::DiagonalDownLeftTouchInputToGameKeyEventAction ();
# lazy: use org::allbinary::input::motion::touch::action::DiagonalDownRightTouchInputToGameKeyEventAction ();
# lazy: use org::allbinary::input::motion::touch::action::DiagonalUpLeftTouchInputToGameKeyEventAction ();
# lazy: use org::allbinary::input::motion::touch::action::DiagonalUpRightTouchInputToGameKeyEventAction ();
# lazy: use org::allbinary::input::motion::touch::action::DownTouchInputToGameKeyEventAction ();
# lazy: use org::allbinary::input::motion::touch::action::LeftTouchInputToGameKeyEventAction ();
# lazy: use org::allbinary::input::motion::touch::action::ReleaseTouchInputToGameKeyEventAction ();
# lazy: use org::allbinary::input::motion::touch::action::RightTouchInputToGameKeyEventAction ();
# lazy: use org::allbinary::input::motion::touch::action::UpTouchInputToGameKeyEventAction ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::communication::log::PreLogUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();

1;

