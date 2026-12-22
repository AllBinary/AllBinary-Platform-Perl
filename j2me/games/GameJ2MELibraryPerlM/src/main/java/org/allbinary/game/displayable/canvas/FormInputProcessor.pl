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

package org::allbinary::game::displayable::canvas::FormInputProcessor;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::input::InputProcessor';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{gameKeyEventFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::input::event::GameKeyEventFactory'} // java::lang::Object::jload('org::allbinary::game::input::event::GameKeyEventFactory'))->getInstance();
    $self->{downKeyEventHandler} = ($java::lang::Object::jloaded{'org::allbinary::game::input::event::DownKeyEventHandler'} // java::lang::Object::jload('org::allbinary::game::input::event::DownKeyEventHandler'))->getInstance();
    $self->{upGameKeyEventHandler} = ($java::lang::Object::jloaded{'org::allbinary::game::input::event::UpGameKeyEventHandler'} // java::lang::Object::jload('org::allbinary::game::input::event::UpGameKeyEventHandler'))->getInstance();
    $self->{inputFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::input::InputFactory'} // java::lang::Object::jload('org::allbinary::game::input::InputFactory'))->getInstance();
    $self->{platformKeyFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PlatformKeyFactory'} // java::lang::Object::jload('org::allbinary::game::input::PlatformKeyFactory'))->getInstance();
    $self->{allBinaryGameCanvas} = undef unless exists $self->{allBinaryGameCanvas};
}


sub new {
    my ($class, $allBinaryGameCanvas) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{allBinaryGameCanvas} = $allBinaryGameCanvas;
    return $self;
}


sub keyPressedByDevice {
    my ($self, $keyCode, $deviceId) = @_;
    return $self->SUPER::keyPressedByDevice(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::keyPressedByDevice');
        try {
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($self->{inputFactory}->{KEY_CODE_LABEL})->appendint($keyCode)->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{SPACE})->append($self->{inputFactory}->{DEVICE_ID_LABEL})->appendint($deviceId)), $self, $self->{gameInputStrings}->{KEY_PRESSED});
            my $input = $self->{inputFactory}->getInstanceById($keyCode);
            my $gameKeyEvent = $self->{gameKeyEventFactory}->getInstanceForInput($self->{allBinaryGameCanvas}, $input);
            $self->{downKeyEventHandler}->fireEventForGameKeyEvent($gameKeyEvent);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{gameInputStrings}->{ADD_KEY_EVENT}, $e);
            } else { die $jexception; }}
}


sub keyReleasedByDevice {
    my ($self, $canvas, $keyCode, $deviceId) = @_;
    return $self->SUPER::keyReleasedByDevice(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::keyReleasedByDevice');
        try {
            my $input = $self->{inputFactory}->getInstanceById($keyCode);
            if ($self->{platformKeyFactory}->isEnter($input)) {
                ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($self->{inputFactory}->{KEY_CODE_LABEL})->appendint($keyCode)->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{SPACE})->append($self->{inputFactory}->{DEVICE_ID_LABEL})->appendint($deviceId)), $self, $self->{gameInputStrings}->{KEY_RELEASED});
                my $gameKey = ($java::lang::Object::jloaded{'org::allbinary::game::input::GameKeyFactory'} // java::lang::Object::jload('org::allbinary::game::input::GameKeyFactory'))->getInstance()->{KEY_NUM0};
                my $gameKeyEventSourceInterface = $canvas;
                my $gameKeyEvent = $self->{gameKeyEventFactory}->getInstanceForInput($gameKeyEventSourceInterface, $gameKey);
                $self->{upGameKeyEventHandler}->fireEvent($gameKeyEvent);
                $self->{upGameKeyEventHandler}->getInstanceForDevice($deviceId)->fireEvent($gameKeyEvent);
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{gameInputStrings}->{ADD_KEY_EVENT}, $e);
            } else { die $jexception; }}
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Canvas ();
# lazy: use org::allbinary::game::input::GameKey ();
# lazy: use org::allbinary::game::input::GameKeyEventSourceInterface ();
# lazy: use org::allbinary::game::input::GameKeyFactory ();
# lazy: use org::allbinary::game::input::Input ();
# lazy: use org::allbinary::game::input::InputFactory ();
use org::allbinary::game::input::InputProcessor ();
# lazy: use org::allbinary::game::input::PlatformKeyFactory ();
# lazy: use org::allbinary::game::input::event::DownKeyEventHandler ();
# lazy: use org::allbinary::game::input::event::GameKeyEvent ();
# lazy: use org::allbinary::game::input::event::GameKeyEventFactory ();
# lazy: use org::allbinary::game::input::event::UpGameKeyEventHandler ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::communication::log::PreLogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::string::CommonStrings ();

1;

