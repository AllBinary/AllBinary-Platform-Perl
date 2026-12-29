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

package org::allbinary::game::ag::layer::hud::basic::PlayerGameNotificationHud;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use parent -norequire,'org::allbinary::game::ag::layer::hud::basic::notification::GameNotificationHud','org::allbinary::graphics::font::UpdateMyFontInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{gameTickTimeDelayHelper} = ($java::lang::Object::jloaded{'org::allbinary::time::GameTickTimeDelayHelperFactory'} // java::lang::Object::jload('org::allbinary::time::GameTickTimeDelayHelperFactory'))->getInstance();
    $self->{EMPTY_STRING} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
    $self->{displayInfo_pPlayerGameNotificationHud} = ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::DisplayInfoSingleton'} // java::lang::Object::jload('org::allbinary::graphics::displayable::DisplayInfoSingleton'))->getInstance();
    $self->{timeDelayHelper} = ($java::lang::Object::jloaded{'org::allbinary::time::TimeDelayHelper'} // java::lang::Object::jload('org::allbinary::time::TimeDelayHelper'))->new(0);
    $self->{circularIndexUtil} = undef unless exists $self->{circularIndexUtil};
    $self->{gameNotification} = ($java::lang::Object::jloaded{'org::allbinary::game::ag::layer::hud::basic::notification::GameNotification'} // java::lang::Object::jload('org::allbinary::game::ag::layer::hud::basic::notification::GameNotification'))->new();
    $self->{permanentGameNotification} = ($java::lang::Object::jloaded{'org::allbinary::game::ag::layer::hud::basic::notification::GameNotification'} // java::lang::Object::jload('org::allbinary::game::ag::layer::hud::basic::notification::GameNotification'))->new();
    $self->{setAndRemoveProcessor} = ($java::lang::Object::jloaded{'org::allbinary::game::ag::layer::hud::basic::SetAndRemoveProcessor'} // java::lang::Object::jload('org::allbinary::game::ag::layer::hud::basic::SetAndRemoveProcessor'))->new($self);
    $self->{nextUnremoveableProcessor} = ($java::lang::Object::jloaded{'org::allbinary::game::ag::layer::hud::basic::NextUnremoveableProcessor'} // java::lang::Object::jload('org::allbinary::game::ag::layer::hud::basic::NextUnremoveableProcessor'))->new($self);
    $self->{processor} = ($java::lang::Object::jloaded{'org::allbinary::canvas::Processor'} // java::lang::Object::jload('org::allbinary::canvas::Processor'))->getInstance();
    $self->{PERMANENT_GAME_NOTIFICATION} = "Permanent Game Notification: ";
    $self->{lastString} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
    $self->{string} = $self->{EMPTY_STRING};
    $self->{point} = ($org::allbinary::graphics::CustomGPoint::NULL_CUSTOM_POINT // java::lang::Object::jstatic('org::allbinary::graphics::CustomGPoint', 'NULL_CUSTOM_POINT'));
    $self->{width} = 0 unless exists $self->{width};
}


sub new {
    my ($class, $location, $direction, $bufferZone, $basicColor) = @_;
    @{$java::lang::Object::jpre{$class}}{'width'} = (0); my $self = $class->SUPER::new($location, $direction, $bufferZone, $basicColor);
    _init_fields($self);
        # super(...) made $self above
        $self->{circularIndexUtil} = ($java::lang::Object::jloaded{'org::allbinary::util::CircularIndexUtil'} // java::lang::Object::jload('org::allbinary::util::CircularIndexUtil'))->createInstance(0);
        my $gameNotificationEventHandler = ($java::lang::Object::jloaded{'org::allbinary::game::layer::hud::event::GameNotificationEventHandler'} // java::lang::Object::jload('org::allbinary::game::layer::hud::event::GameNotificationEventHandler'))->getInstance();
        $gameNotificationEventHandler->removeAllListeners();
        $gameNotificationEventHandler->addListenerInterface($self);
    return $self;
}


sub updateMeasurement {
    my ($self, $graphics) = @_;
    return $self->SUPER::updateMeasurement(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::updateMeasurement');
        try {
            $self->SUPER::updateMeasurement($graphics);
            my $font = $graphics->getFont();
            $self->{width} = $font->stringWidth($self->{string});
            $self->{processor}->process();
            $self->{processor} = ($java::lang::Object::jloaded{'org::allbinary::canvas::Processor'} // java::lang::Object::jload('org::allbinary::canvas::Processor'))->getInstance();
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $logUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            $logUtil->put($commonStrings->{EXCEPTION}, $self, $commonStrings->{UPDATE}, $e);
            } else { die $jexception; }}
}


sub getPoint {
    my ($self, $x, $y) = @_;
    return $self->SUPER::getPoint(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::getPoint');
        $self->{point} = 'org::allbinary::graphics::CustomGPoint'->getInstance3(0, 0);
        $self->{point}->setX($x);
        $self->{point}->setY($y);
        return $self->{point};
}


sub add {
    my ($self, $string, $seconds, $basicColor, $permanent) = @_;
    return $self->SUPER::add(@_[1..$#_]) if (@_ != 5 || (defined($_[3]) && !UNIVERSAL::isa($_[3], 'org::allbinary::graphics::color::BasicColor'))) && __PACKAGE__->can('SUPER::add');
        if (($permanent // java::lang::Object::jnpe())) {
            if (($self->{lastString} // "\x{110000}") ne ($string // "\x{110000}")) {
                $self->{lastString} = $string;
                $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($self->{PERMANENT_GAME_NOTIFICATION})->append($string)), $self, $self->{commonStrings}->{ADD});
            }
            $self->{permanentGameNotification}->add($string, $seconds, $basicColor);
            $self->{circularIndexUtil}->setSize($self->{permanentGameNotification}->getSize());
        } else {
            $self->{gameNotification}->add($string, $seconds, $basicColor);
        }
}


# throws Exception
sub processTick {
    my ($self) = @_;
    return $self->SUPER::processTick(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::processTick');
        if ($self->{timeDelayHelper}->isTime($self->{gameTickTimeDelayHelper}->{startTime})) {
            my $gameAdState = ($java::lang::Object::jloaded{'org::allbinary::business::advertisement::GameAdStateFactory'} // java::lang::Object::jload('org::allbinary::business::advertisement::GameAdStateFactory'))->getInstance()->getCurrentInstance();
            if ($gameAdState->isShowingAtLocation($self->getLocation())) {
                $self->{offsetY} = -54;
            } else {
                $self->{offsetY} = 0;
            }
            if ($self->{gameNotification}->getSize() > 0) {
                $self->setAndRemove();
            } elsif ($self->{permanentGameNotification}->getSize() > 0) {
                $self->setNextUnremoveable();
            } else {
                $self->{string} = $self->{EMPTY_STRING};
            }
        }
}


# throws Exception
sub setAndRemove {
    my ($self) = @_;
    return $self->SUPER::setAndRemove(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::setAndRemove');
        $self->{string} = $self->{gameNotification}->{stringList}->removeAt(0);
        $self->{processor} = $self->{setAndRemoveProcessor};
        $self->{myFontProcessor} = $self->{updateMyFontProcessor};
}


# throws Exception
sub setAndRemoveProcess {
    my ($self) = @_;
    return $self->SUPER::setAndRemoveProcess(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::setAndRemoveProcess');
        $self->setX(do { use integer; ((((($self->{displayInfo_pPlayerGameNotificationHud}->getLastWidth() - $self->{width}) & 4294967295) ^ 2147483648) - 2147483648)) >> 1 });
        $self->{point}->setX($self->getX());
        $self->{point}->setY($self->getY());
        my $time = $self->{gameNotification}->{timeList}->removeAt(0);
        my $iTime = ((((int($time // java::lang::Object::jnpe()) * 1000) & 4294967295) ^ 2147483648) - 2147483648);
        if ($iTime == 0) {
            $iTime = 500;
        }
        $self->{timeDelayHelper}->{delay} = $iTime;
        $self->setBasicColorP($self->{gameNotification}->{colorList}->removeAt(0));
}


# throws Exception
sub setNextUnremoveable {
    my ($self) = @_;
    return $self->SUPER::setNextUnremoveable(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::setNextUnremoveable');
        my $index = $self->{circularIndexUtil}->getIndex();
        $self->{string} = $self->{permanentGameNotification}->{stringList}->{objectArray}->[$index];
        $self->{processor} = $self->{nextUnremoveableProcessor};
        $self->{myFontProcessor} = $self->{updateMyFontProcessor};
}


# throws Exception
sub setNextUnremoveableProcess {
    my ($self) = @_;
    return $self->SUPER::setNextUnremoveableProcess(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::setNextUnremoveableProcess');
        my $index = $self->{circularIndexUtil}->getIndex();
        $self->setX(do { use integer; ((((($self->{displayInfo_pPlayerGameNotificationHud}->getLastWidth() - $self->{width}) & 4294967295) ^ 2147483648) - 2147483648)) >> 1 });
        $self->{point}->setX($self->getX());
        $self->{point}->setY($self->getY());
        my $time = $self->{permanentGameNotification}->{timeList}->{objectArray}->[$index];
        do { my $jo = $self->{timeDelayHelper}; $jo->{delay} = ((((int($time // java::lang::Object::jnpe()) * 1000) & 4294967295) ^ 2147483648) - 2147483648) };
        $self->setBasicColorP($self->{permanentGameNotification}->{colorList}->{objectArray}->[$index]);
        $self->{circularIndexUtil}->next();
}


sub clear {
    my ($self) = @_;
    return $self->SUPER::clear(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::clear');
        $self->{gameNotification}->clear();
        $self->{permanentGameNotification}->clear();
}


sub paint {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
        $self->{myFontProcessor}->process($graphics);
        $self->SUPER::paintString($graphics, $self->{string});
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Font ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::business::advertisement::GameAdStateFactory ();
# lazy: use org::allbinary::canvas::Processor ();
# lazy: use org::allbinary::game::GameAdState ();
# lazy: use org::allbinary::game::ag::layer::hud::basic::notification::GameNotification ();
use org::allbinary::game::ag::layer::hud::basic::notification::GameNotificationHud ();
# lazy: use org::allbinary::game::layer::hud::event::GameNotificationEventHandler ();
use org::allbinary::graphics::CustomGPoint ();
# lazy: use org::allbinary::graphics::GPoint ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::graphics::displayable::DisplayInfoSingleton ();
use org::allbinary::graphics::font::UpdateMyFontInterface ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::time::GameTickTimeDelayHelper ();
# lazy: use org::allbinary::time::GameTickTimeDelayHelperFactory ();
# lazy: use org::allbinary::time::TimeDelayHelper ();
# lazy: use org::allbinary::util::CircularIndexUtil ();
# lazy: use org::allbinary::game::ag::layer::hud::basic::SetAndRemoveProcessor ();
# lazy: use org::allbinary::game::ag::layer::hud::basic::NextUnremoveableProcessor ();

1;

