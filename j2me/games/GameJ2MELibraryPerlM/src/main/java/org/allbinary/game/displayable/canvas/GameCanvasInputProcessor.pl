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

package org::allbinary::game::displayable::canvas::GameCanvasInputProcessor;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::input::InputProcessor';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{allBinaryGameCanvas} = undef unless exists $self->{allBinaryGameCanvas};
    $self->{downGameKeyEventHandler} = ($java::lang::Object::jloaded{'org::allbinary::game::input::event::DownGameKeyEventHandler'} // java::lang::Object::jload('org::allbinary::game::input::event::DownGameKeyEventHandler'))->getInstance();
    $self->{upGameKeyEventHandler} = ($java::lang::Object::jloaded{'org::allbinary::game::input::event::UpGameKeyEventHandler'} // java::lang::Object::jload('org::allbinary::game::input::event::UpGameKeyEventHandler'))->getInstance();
    $self->{downKeyEventHandler} = ($java::lang::Object::jloaded{'org::allbinary::game::input::event::DownKeyEventHandler'} // java::lang::Object::jload('org::allbinary::game::input::event::DownKeyEventHandler'))->getInstance();
    $self->{smallIntegerSingletonFactory} = ($java::lang::Object::jloaded{'org::allbinary::logic::math::SmallIntegerSingletonFactory'} // java::lang::Object::jload('org::allbinary::logic::math::SmallIntegerSingletonFactory'))->getInstance();
    $self->{inputToGameKeyMapping} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PlatformInputMappingFactory'} // java::lang::Object::jload('org::allbinary::game::input::PlatformInputMappingFactory'))->getInstance()->getPersistentInputMappingInstance()->getInputMapping();
    $self->{NONE} = ($java::lang::Object::jloaded{'org::allbinary::game::input::GameKeyFactory'} // java::lang::Object::jload('org::allbinary::game::input::GameKeyFactory'))->getInstance()->{NONE};
    $self->{gameKeyEventFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::input::event::GameKeyEventFactory'} // java::lang::Object::jload('org::allbinary::game::input::event::GameKeyEventFactory'))->getInstance();
}


sub new {
    my ($class, $allBinaryGameCanvas) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{allBinaryGameCanvas} = $allBinaryGameCanvas;
        $self->{inputToGameKeyMapping}->init($self->{allBinaryGameCanvas});
    return $self;
}


sub keyPressedByDevice {
    my ($self, $keyCode, $deviceId) = @_;
    return $self->SUPER::keyPressedByDevice(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::keyPressedByDevice');
        try {
            my $gameKey = $self->{inputToGameKeyMapping}->getInstanceForCanvas($self->{allBinaryGameCanvas}, $keyCode);
            if (!java::lang::Object::jsame($gameKey, $self->{NONE})
            ) {
                my $gameKeyEvent = $self->{gameKeyEventFactory}->getInstanceForInput($self->{allBinaryGameCanvas}, $gameKey);
                $self->{downGameKeyEventHandler}->fireEvent($gameKeyEvent);
                $self->{downGameKeyEventHandler}->getInstanceForDevice($deviceId)->fireEvent($gameKeyEvent);
            } else {
                $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($self->{gameInputStrings}->{NO_KEY})->appendint($keyCode)), $self, $self->{gameInputStrings}->{ADD_KEY_EVENT});
            }
            my $keyCodeAsInteger = $self->{smallIntegerSingletonFactory}->getAtNoThrow($keyCode);
            $self->{downKeyEventHandler}->fireEventI($keyCodeAsInteger);
            $self->{downKeyEventHandler}->getInstanceForDevice($deviceId)->fireEventI($keyCodeAsInteger);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put("Key Event Error", $self, $self->{gameInputStrings}->{ADD_KEY_EVENT}, $e);
            } else { die $jexception; }}
}


sub keyReleasedByDevice {
    my ($self, $canvas, $keyCode, $deviceId) = @_;
    return $self->SUPER::keyReleasedByDevice(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::keyReleasedByDevice');
        $self->removeGameKeyEvent($canvas, $keyCode, $deviceId, 0);
}


sub removeGameKeyEvent {
    my ($self, $canvas, $keyCode, $deviceId, $repeated) = @_;
    return $self->SUPER::removeGameKeyEvent(@_[1..$#_]) if (@_ != 5) && __PACKAGE__->can('SUPER::removeGameKeyEvent');
        try {
            my $gameKey = $self->{inputToGameKeyMapping}->getInstanceForCanvas($canvas, $keyCode);
            if (!java::lang::Object::jsame($gameKey, $self->{NONE})
            ) {
                my $gameKeyEventSourceInterface = $canvas;
                my $gameKeyEvent = $self->{gameKeyEventFactory}->getInstanceForInput($gameKeyEventSourceInterface, $gameKey);
                $self->{upGameKeyEventHandler}->fireEvent($gameKeyEvent);
                $self->{upGameKeyEventHandler}->getInstanceForDevice($deviceId)->fireEvent($gameKeyEvent);
            } else {
                $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($self->{gameInputStrings}->{NO_KEY})->appendint($keyCode)), $self, $self->{gameInputStrings}->{REMOVE_KEY_EVENT});
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put("Key Event Error", $self, $self->{gameInputStrings}->{REMOVE_KEY_EVENT}, $e);
            } else { die $jexception; }}
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Canvas ();
# lazy: use org::allbinary::game::input::GameKey ();
# lazy: use org::allbinary::game::input::GameKeyEventSourceInterface ();
# lazy: use org::allbinary::game::input::GameKeyFactory ();
use org::allbinary::game::input::InputProcessor ();
# lazy: use org::allbinary::game::input::PlatformInputMappingFactory ();
# lazy: use org::allbinary::game::input::event::DownGameKeyEventHandler ();
# lazy: use org::allbinary::game::input::event::DownKeyEventHandler ();
# lazy: use org::allbinary::game::input::event::GameKeyEvent ();
# lazy: use org::allbinary::game::input::event::GameKeyEventFactory ();
# lazy: use org::allbinary::game::input::event::UpGameKeyEventHandler ();
# lazy: use org::allbinary::game::input::mapping::InputToGameKeyMapping ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::math::SmallIntegerSingletonFactory ();
# lazy: use org::allbinary::logic::string::StringMaker ();

1;

