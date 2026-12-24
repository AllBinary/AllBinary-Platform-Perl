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

package org::allbinary::game::input::GameKeyFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT} };

sub _init_fields {
    my ($self) = @_;
    $self->{NONE} = ($java::lang::Object::jloaded{'org::allbinary::game::input::GameKey'} // java::lang::Object::jload('org::allbinary::game::input::GameKey'))->new(((((($java::lang::Object::jloaded{'org::allbinary::game::input::InputFactory'} // java::lang::Object::jload('org::allbinary::game::input::InputFactory'))->getInstance()->{MAX} - 1) & 4294967295) ^ 2147483648) - 2147483648), "None");
    $self->{UP} = ($java::lang::Object::jloaded{'org::allbinary::game::input::GameKey'} // java::lang::Object::jload('org::allbinary::game::input::GameKey'))->new(($javax::microedition::lcdui::Canvas::UP // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'UP')), ($java::lang::Object::jloaded{'org::allbinary::string::CommonPhoneStrings'} // java::lang::Object::jload('org::allbinary::string::CommonPhoneStrings'))->getInstance()->{UP});
    $self->{DOWN} = ($java::lang::Object::jloaded{'org::allbinary::game::input::GameKey'} // java::lang::Object::jload('org::allbinary::game::input::GameKey'))->new(($javax::microedition::lcdui::Canvas::DOWN // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'DOWN')), ($java::lang::Object::jloaded{'org::allbinary::string::CommonPhoneStrings'} // java::lang::Object::jload('org::allbinary::string::CommonPhoneStrings'))->getInstance()->{DOWN});
    $self->{LEFT} = ($java::lang::Object::jloaded{'org::allbinary::game::input::GameKey'} // java::lang::Object::jload('org::allbinary::game::input::GameKey'))->new(($javax::microedition::lcdui::Canvas::LEFT // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'LEFT')), ($java::lang::Object::jloaded{'org::allbinary::string::CommonPhoneStrings'} // java::lang::Object::jload('org::allbinary::string::CommonPhoneStrings'))->getInstance()->{LEFT});
    $self->{RIGHT} = ($java::lang::Object::jloaded{'org::allbinary::game::input::GameKey'} // java::lang::Object::jload('org::allbinary::game::input::GameKey'))->new(($javax::microedition::lcdui::Canvas::RIGHT // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'RIGHT')), ($java::lang::Object::jloaded{'org::allbinary::string::CommonPhoneStrings'} // java::lang::Object::jload('org::allbinary::string::CommonPhoneStrings'))->getInstance()->{RIGHT});
    $self->{KEY_POUND} = ($java::lang::Object::jloaded{'org::allbinary::game::input::GameKey'} // java::lang::Object::jload('org::allbinary::game::input::GameKey'))->new(($javax::microedition::lcdui::Canvas::KEY_POUND // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'KEY_POUND')), "POUND");
    $self->{KEY_STAR} = ($java::lang::Object::jloaded{'org::allbinary::game::input::GameKey'} // java::lang::Object::jload('org::allbinary::game::input::GameKey'))->new(($javax::microedition::lcdui::Canvas::KEY_STAR // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'KEY_STAR')), "STAR");
    $self->{KEY_NUM0} = ($java::lang::Object::jloaded{'org::allbinary::game::input::GameKey'} // java::lang::Object::jload('org::allbinary::game::input::GameKey'))->new(($javax::microedition::lcdui::Canvas::KEY_NUM0 // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'KEY_NUM0')), ($java::lang::Object::jloaded{'org::allbinary::string::CommonPhoneStrings'} // java::lang::Object::jload('org::allbinary::string::CommonPhoneStrings'))->getInstance()->{ZERO});
    $self->{KEY_NUM1} = ($java::lang::Object::jloaded{'org::allbinary::game::input::GameKey'} // java::lang::Object::jload('org::allbinary::game::input::GameKey'))->new(($javax::microedition::lcdui::Canvas::KEY_NUM1 // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'KEY_NUM1')), ($java::lang::Object::jloaded{'org::allbinary::string::CommonPhoneStrings'} // java::lang::Object::jload('org::allbinary::string::CommonPhoneStrings'))->getInstance()->{ONE});
    $self->{KEY_NUM2} = ($java::lang::Object::jloaded{'org::allbinary::game::input::GameKey'} // java::lang::Object::jload('org::allbinary::game::input::GameKey'))->new(($javax::microedition::lcdui::Canvas::KEY_NUM2 // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'KEY_NUM2')), ($java::lang::Object::jloaded{'org::allbinary::string::CommonPhoneStrings'} // java::lang::Object::jload('org::allbinary::string::CommonPhoneStrings'))->getInstance()->{TWO});
    $self->{KEY_NUM3} = ($java::lang::Object::jloaded{'org::allbinary::game::input::GameKey'} // java::lang::Object::jload('org::allbinary::game::input::GameKey'))->new(($javax::microedition::lcdui::Canvas::KEY_NUM3 // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'KEY_NUM3')), ($java::lang::Object::jloaded{'org::allbinary::string::CommonPhoneStrings'} // java::lang::Object::jload('org::allbinary::string::CommonPhoneStrings'))->getInstance()->{THREE});
    $self->{KEY_NUM4} = ($java::lang::Object::jloaded{'org::allbinary::game::input::GameKey'} // java::lang::Object::jload('org::allbinary::game::input::GameKey'))->new(($javax::microedition::lcdui::Canvas::KEY_NUM4 // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'KEY_NUM4')), ($java::lang::Object::jloaded{'org::allbinary::string::CommonPhoneStrings'} // java::lang::Object::jload('org::allbinary::string::CommonPhoneStrings'))->getInstance()->{FOUR});
    $self->{KEY_NUM5} = ($java::lang::Object::jloaded{'org::allbinary::game::input::GameKey'} // java::lang::Object::jload('org::allbinary::game::input::GameKey'))->new(($javax::microedition::lcdui::Canvas::KEY_NUM5 // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'KEY_NUM5')), ($java::lang::Object::jloaded{'org::allbinary::string::CommonPhoneStrings'} // java::lang::Object::jload('org::allbinary::string::CommonPhoneStrings'))->getInstance()->{FIVE});
    $self->{KEY_NUM6} = ($java::lang::Object::jloaded{'org::allbinary::game::input::GameKey'} // java::lang::Object::jload('org::allbinary::game::input::GameKey'))->new(($javax::microedition::lcdui::Canvas::KEY_NUM6 // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'KEY_NUM6')), ($java::lang::Object::jloaded{'org::allbinary::string::CommonPhoneStrings'} // java::lang::Object::jload('org::allbinary::string::CommonPhoneStrings'))->getInstance()->{SIX});
    $self->{KEY_NUM7} = ($java::lang::Object::jloaded{'org::allbinary::game::input::GameKey'} // java::lang::Object::jload('org::allbinary::game::input::GameKey'))->new(($javax::microedition::lcdui::Canvas::KEY_NUM7 // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'KEY_NUM7')), ($java::lang::Object::jloaded{'org::allbinary::string::CommonPhoneStrings'} // java::lang::Object::jload('org::allbinary::string::CommonPhoneStrings'))->getInstance()->{SEVEN});
    $self->{KEY_NUM8} = ($java::lang::Object::jloaded{'org::allbinary::game::input::GameKey'} // java::lang::Object::jload('org::allbinary::game::input::GameKey'))->new(($javax::microedition::lcdui::Canvas::KEY_NUM8 // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'KEY_NUM8')), ($java::lang::Object::jloaded{'org::allbinary::string::CommonPhoneStrings'} // java::lang::Object::jload('org::allbinary::string::CommonPhoneStrings'))->getInstance()->{EIGHT});
    $self->{KEY_NUM9} = ($java::lang::Object::jloaded{'org::allbinary::game::input::GameKey'} // java::lang::Object::jload('org::allbinary::game::input::GameKey'))->new(($javax::microedition::lcdui::Canvas::KEY_NUM9 // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'KEY_NUM9')), ($java::lang::Object::jloaded{'org::allbinary::string::CommonPhoneStrings'} // java::lang::Object::jload('org::allbinary::string::CommonPhoneStrings'))->getInstance()->{NINE});
    $self->{GAME_A} = ($java::lang::Object::jloaded{'org::allbinary::game::input::GameKey'} // java::lang::Object::jload('org::allbinary::game::input::GameKey'))->new(($javax::microedition::lcdui::Canvas::GAME_A // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'GAME_A')), "Game A");
    $self->{GAME_B} = ($java::lang::Object::jloaded{'org::allbinary::game::input::GameKey'} // java::lang::Object::jload('org::allbinary::game::input::GameKey'))->new(($javax::microedition::lcdui::Canvas::GAME_B // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'GAME_B')), "Game B");
    $self->{GAME_C} = ($java::lang::Object::jloaded{'org::allbinary::game::input::GameKey'} // java::lang::Object::jload('org::allbinary::game::input::GameKey'))->new(($javax::microedition::lcdui::Canvas::GAME_C // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'GAME_C')), "Game C");
    $self->{GAME_D} = ($java::lang::Object::jloaded{'org::allbinary::game::input::GameKey'} // java::lang::Object::jload('org::allbinary::game::input::GameKey'))->new(($javax::microedition::lcdui::Canvas::GAME_D // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'GAME_D')), "Game D");
    $self->{FIRE} = ($java::lang::Object::jloaded{'org::allbinary::game::input::GameKey'} // java::lang::Object::jload('org::allbinary::game::input::GameKey'))->new(($javax::microedition::lcdui::Canvas::FIRE // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'FIRE')), ($java::lang::Object::jloaded{'org::allbinary::string::CommonPhoneStrings'} // java::lang::Object::jload('org::allbinary::string::CommonPhoneStrings'))->getInstance()->{FIRE});
    $self->{LEVEL_DOWN} = ($java::lang::Object::jloaded{'org::allbinary::game::input::GameKey'} // java::lang::Object::jload('org::allbinary::game::input::GameKey'))->new(((((($javax::microedition::lcdui::Canvas::KEY_NUM9 // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'KEY_NUM9')) + 1) & 4294967295) ^ 2147483648) - 2147483648), "Cheat Level Up");
    $self->{LEVEL_UP} = ($java::lang::Object::jloaded{'org::allbinary::game::input::GameKey'} // java::lang::Object::jload('org::allbinary::game::input::GameKey'))->new(((((($javax::microedition::lcdui::Canvas::KEY_NUM9 // java::lang::Object::jstatic('javax::microedition::lcdui::Canvas', 'KEY_NUM9')) + 2) & 4294967295) ^ 2147483648) - 2147483648), "Cheat Level Down");
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        if (java::lang::Object::jsame(do { my $jc = $org::allbinary::game::input::GameKeyFactory::instance; $jc }, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT})
            ) {
            $org::allbinary::game::input::GameKeyFactory::instance = 'org::allbinary::game::input::GameKeyFactory'->new();
        }
        return $org::allbinary::game::input::GameKeyFactory::instance;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use javax::microedition::lcdui::Canvas ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::string::CommonPhoneStrings ();
# lazy: use org::allbinary::game::input::GameKey ();
# lazy: use org::allbinary::game::input::InputFactory ();

1;

