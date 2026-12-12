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

package org::allbinary::game::ag::layer::hud::basic::notification::GameNotificationHud;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::graphics::hud::BasicHud','org::allbinary::game::layer::hud::event::GameNotificationListenerInterface';

tie our $NULL_GAME_NOTIFICATION, 'java::lang::LazyStatic', sub { 'org::allbinary::game::ag::layer::hud::basic::notification::GameNotificationHud'->new(($java::lang::Object::jloaded{'org::allbinary::game::graphics::hud::BasicHudFactory'} // java::lang::Object::jload('org::allbinary::game::graphics::hud::BasicHudFactory'))->getInstance()->{TOPCENTER}, ($java::lang::Object::jloaded{'org::allbinary::game::graphics::hud::BasicHudFactory'} // java::lang::Object::jload('org::allbinary::game::graphics::hud::BasicHudFactory'))->getInstance()->{HORIZONTAL}, 0, ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{RED}) };

sub _init_fields {
    my ($self) = @_;
    $self->{METHOD_NAME} = "onGameNotificationEvent";
    $self->{lastGameNotificationEvent} = ($org::allbinary::game::ag::layer::hud::basic::notification::GameNotification::NULL_GAME_NOTIFICATION_EVENT // java::lang::Object::jstatic('org::allbinary::game::ag::layer::hud::basic::notification::GameNotification', 'NULL_GAME_NOTIFICATION_EVENT'));
}


sub new {
    my ($class, $location, $direction, $bufferZone, $basicColor) = @_;
    my $self = $class->SUPER::new($location, $direction, $bufferZone, $basicColor);
    _init_fields($self);
        # super(...) made $self above
    return $self;
}


sub onEvent {
    my ($self, $eventObject) = @_;
    return $self->SUPER::onEvent(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::util::event::AllBinaryEventObject'))) && __PACKAGE__->can('SUPER::onEvent');
        ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::ForcedLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::ForcedLogUtil'))->log(($java::lang::Object::jloaded{'org::allbinary::logic::util::event::EventStrings'} // java::lang::Object::jload('org::allbinary::logic::util::event::EventStrings'))->getInstance()->{PERFORMANCE_MESSAGE}, $self);
}


# throws Exception
sub onGameNotificationEvent {
    my ($self, $gameNotificationEvent) = @_;
    return $self->SUPER::onGameNotificationEvent(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::hud::event::GameNotificationEvent'))) && __PACKAGE__->can('SUPER::onGameNotificationEvent');
        if (!java::lang::Object::jsame($self->{lastGameNotificationEvent}, $gameNotificationEvent)
            ) {
            $self->{lastGameNotificationEvent} = $gameNotificationEvent;
            $self->{logUtil}->putF($gameNotificationEvent->getString(), $self, $self->{METHOD_NAME});
        }
        $self->add($gameNotificationEvent->getString(), $gameNotificationEvent->getSeconds(), $gameNotificationEvent->getBasicColorP(), $gameNotificationEvent->getPermanent());
}


sub add {
    my ($self, $string, $seconds, $basicColor, $permanent) = @_;
    return $self->SUPER::add(@_[1..$#_]) if (@_ != 5 || (defined($_[3]) && !UNIVERSAL::isa($_[3], 'org::allbinary::graphics::color::BasicColor'))) && __PACKAGE__->can('SUPER::add');
}


# throws Exception
sub processTick {
    my ($self) = @_;
    return $self->SUPER::processTick(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::processTick');
}


sub paint {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
}


sub clear {
    my ($self) = @_;
    return $self->SUPER::clear(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::clear');
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Graphics ();
use org::allbinary::game::graphics::hud::BasicHud ();
# lazy: use org::allbinary::game::graphics::hud::BasicHudFactory ();
# lazy: use org::allbinary::game::layer::hud::event::GameNotificationEvent ();
use org::allbinary::game::layer::hud::event::GameNotificationListenerInterface ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::graphics::color::BasicColorFactory ();
# lazy: use org::allbinary::logic::communication::log::ForcedLogUtil ();
# lazy: use org::allbinary::logic::util::event::AllBinaryEventObject ();
# lazy: use org::allbinary::logic::util::event::EventStrings ();
use org::allbinary::game::ag::layer::hud::basic::notification::GameNotification ();

1;

