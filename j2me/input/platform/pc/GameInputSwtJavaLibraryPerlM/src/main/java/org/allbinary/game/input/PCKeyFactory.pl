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

package org::allbinary::game::input::PCKeyFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $SINGLETON, 'java::lang::LazyStatic', sub { 'org::allbinary::game::input::PCKeyFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{UNKNOWN} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PCGameKey'} // java::lang::Object::jload('org::allbinary::game::input::PCGameKey'))->new(254, "UNKNOWN");
    $self->{ENTER} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PCGameKey'} // java::lang::Object::jload('org::allbinary::game::input::PCGameKey'))->new(13, "Enter");
    $self->{_A} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PCGameKey'} // java::lang::Object::jload('org::allbinary::game::input::PCGameKey'))->new(65, "A");
    $self->{_B} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PCGameKey'} // java::lang::Object::jload('org::allbinary::game::input::PCGameKey'))->new(66, "B");
    $self->{_C} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PCGameKey'} // java::lang::Object::jload('org::allbinary::game::input::PCGameKey'))->new(67, "C");
    $self->{_D} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PCGameKey'} // java::lang::Object::jload('org::allbinary::game::input::PCGameKey'))->new(68, "D");
    $self->{_E} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PCGameKey'} // java::lang::Object::jload('org::allbinary::game::input::PCGameKey'))->new(69, "E");
    $self->{_F} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PCGameKey'} // java::lang::Object::jload('org::allbinary::game::input::PCGameKey'))->new(70, "F");
    $self->{_G} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PCGameKey'} // java::lang::Object::jload('org::allbinary::game::input::PCGameKey'))->new(71, "G");
    $self->{_H} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PCGameKey'} // java::lang::Object::jload('org::allbinary::game::input::PCGameKey'))->new(72, "H");
    $self->{_I} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PCGameKey'} // java::lang::Object::jload('org::allbinary::game::input::PCGameKey'))->new(73, "I");
    $self->{_J} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PCGameKey'} // java::lang::Object::jload('org::allbinary::game::input::PCGameKey'))->new(74, "J");
    $self->{_K} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PCGameKey'} // java::lang::Object::jload('org::allbinary::game::input::PCGameKey'))->new(75, "K");
    $self->{_L} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PCGameKey'} // java::lang::Object::jload('org::allbinary::game::input::PCGameKey'))->new(76, "L");
    $self->{_M} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PCGameKey'} // java::lang::Object::jload('org::allbinary::game::input::PCGameKey'))->new(77, "M");
    $self->{_N} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PCGameKey'} // java::lang::Object::jload('org::allbinary::game::input::PCGameKey'))->new(78, "N");
    $self->{_O} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PCGameKey'} // java::lang::Object::jload('org::allbinary::game::input::PCGameKey'))->new(79, "O");
    $self->{_P} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PCGameKey'} // java::lang::Object::jload('org::allbinary::game::input::PCGameKey'))->new(80, "P");
    $self->{_Q} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PCGameKey'} // java::lang::Object::jload('org::allbinary::game::input::PCGameKey'))->new(81, "Q");
    $self->{_R} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PCGameKey'} // java::lang::Object::jload('org::allbinary::game::input::PCGameKey'))->new(82, "R");
    $self->{_S} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PCGameKey'} // java::lang::Object::jload('org::allbinary::game::input::PCGameKey'))->new(83, "S");
    $self->{_T} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PCGameKey'} // java::lang::Object::jload('org::allbinary::game::input::PCGameKey'))->new(84, "T");
    $self->{_U} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PCGameKey'} // java::lang::Object::jload('org::allbinary::game::input::PCGameKey'))->new(85, "U");
    $self->{_V} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PCGameKey'} // java::lang::Object::jload('org::allbinary::game::input::PCGameKey'))->new(86, "V");
    $self->{_W} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PCGameKey'} // java::lang::Object::jload('org::allbinary::game::input::PCGameKey'))->new(87, "W");
    $self->{_X} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PCGameKey'} // java::lang::Object::jload('org::allbinary::game::input::PCGameKey'))->new(88, "X");
    $self->{_Y} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PCGameKey'} // java::lang::Object::jload('org::allbinary::game::input::PCGameKey'))->new(89, "Y");
    $self->{_Z} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PCGameKey'} // java::lang::Object::jload('org::allbinary::game::input::PCGameKey'))->new(90, "Z");
    $self->{a} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PCGameKey'} // java::lang::Object::jload('org::allbinary::game::input::PCGameKey'))->new(97, "a");
    $self->{b} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PCGameKey'} // java::lang::Object::jload('org::allbinary::game::input::PCGameKey'))->new(98, "b");
    $self->{c} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PCGameKey'} // java::lang::Object::jload('org::allbinary::game::input::PCGameKey'))->new(99, "c");
    $self->{d} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PCGameKey'} // java::lang::Object::jload('org::allbinary::game::input::PCGameKey'))->new(100, "d");
    $self->{e} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PCGameKey'} // java::lang::Object::jload('org::allbinary::game::input::PCGameKey'))->new(101, "e");
    $self->{f} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PCGameKey'} // java::lang::Object::jload('org::allbinary::game::input::PCGameKey'))->new(102, "f");
    $self->{g} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PCGameKey'} // java::lang::Object::jload('org::allbinary::game::input::PCGameKey'))->new(103, "g");
    $self->{h} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PCGameKey'} // java::lang::Object::jload('org::allbinary::game::input::PCGameKey'))->new(104, "h");
    $self->{i} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PCGameKey'} // java::lang::Object::jload('org::allbinary::game::input::PCGameKey'))->new(105, "i");
    $self->{j} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PCGameKey'} // java::lang::Object::jload('org::allbinary::game::input::PCGameKey'))->new(106, "j");
    $self->{k} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PCGameKey'} // java::lang::Object::jload('org::allbinary::game::input::PCGameKey'))->new(107, "k");
    $self->{l} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PCGameKey'} // java::lang::Object::jload('org::allbinary::game::input::PCGameKey'))->new(108, "l");
    $self->{m} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PCGameKey'} // java::lang::Object::jload('org::allbinary::game::input::PCGameKey'))->new(109, "m");
    $self->{n} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PCGameKey'} // java::lang::Object::jload('org::allbinary::game::input::PCGameKey'))->new(110, "n");
    $self->{o} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PCGameKey'} // java::lang::Object::jload('org::allbinary::game::input::PCGameKey'))->new(111, "o");
    $self->{p} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PCGameKey'} // java::lang::Object::jload('org::allbinary::game::input::PCGameKey'))->new(112, "p");
    $self->{q} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PCGameKey'} // java::lang::Object::jload('org::allbinary::game::input::PCGameKey'))->new(113, "q");
    $self->{r} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PCGameKey'} // java::lang::Object::jload('org::allbinary::game::input::PCGameKey'))->new(114, "r");
    $self->{s} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PCGameKey'} // java::lang::Object::jload('org::allbinary::game::input::PCGameKey'))->new(115, "s");
    $self->{t} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PCGameKey'} // java::lang::Object::jload('org::allbinary::game::input::PCGameKey'))->new(116, "t");
    $self->{u} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PCGameKey'} // java::lang::Object::jload('org::allbinary::game::input::PCGameKey'))->new(117, "u");
    $self->{v} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PCGameKey'} // java::lang::Object::jload('org::allbinary::game::input::PCGameKey'))->new(118, "v");
    $self->{w} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PCGameKey'} // java::lang::Object::jload('org::allbinary::game::input::PCGameKey'))->new(119, "w");
    $self->{x} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PCGameKey'} // java::lang::Object::jload('org::allbinary::game::input::PCGameKey'))->new(120, ($java::lang::Object::jloaded{'org::allbinary::math::PositionStrings'} // java::lang::Object::jload('org::allbinary::math::PositionStrings'))->getInstance()->{X});
    $self->{y} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PCGameKey'} // java::lang::Object::jload('org::allbinary::game::input::PCGameKey'))->new(121, ($java::lang::Object::jloaded{'org::allbinary::math::PositionStrings'} // java::lang::Object::jload('org::allbinary::math::PositionStrings'))->getInstance()->{Y});
    $self->{z} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PCGameKey'} // java::lang::Object::jload('org::allbinary::game::input::PCGameKey'))->new(122, "z");
    $self->{ZERO} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PCGameKey'} // java::lang::Object::jload('org::allbinary::game::input::PCGameKey'))->new(48, ($java::lang::Object::jloaded{'org::allbinary::string::CommonPhoneStrings'} // java::lang::Object::jload('org::allbinary::string::CommonPhoneStrings'))->getInstance()->{ZERO});
    $self->{ONE} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PCGameKey'} // java::lang::Object::jload('org::allbinary::game::input::PCGameKey'))->new(49, ($java::lang::Object::jloaded{'org::allbinary::string::CommonPhoneStrings'} // java::lang::Object::jload('org::allbinary::string::CommonPhoneStrings'))->getInstance()->{ONE});
    $self->{TWO} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PCGameKey'} // java::lang::Object::jload('org::allbinary::game::input::PCGameKey'))->new(50, ($java::lang::Object::jloaded{'org::allbinary::string::CommonPhoneStrings'} // java::lang::Object::jload('org::allbinary::string::CommonPhoneStrings'))->getInstance()->{TWO});
    $self->{THREE} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PCGameKey'} // java::lang::Object::jload('org::allbinary::game::input::PCGameKey'))->new(51, ($java::lang::Object::jloaded{'org::allbinary::string::CommonPhoneStrings'} // java::lang::Object::jload('org::allbinary::string::CommonPhoneStrings'))->getInstance()->{THREE});
    $self->{FOUR} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PCGameKey'} // java::lang::Object::jload('org::allbinary::game::input::PCGameKey'))->new(52, ($java::lang::Object::jloaded{'org::allbinary::string::CommonPhoneStrings'} // java::lang::Object::jload('org::allbinary::string::CommonPhoneStrings'))->getInstance()->{FOUR});
    $self->{FIVE} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PCGameKey'} // java::lang::Object::jload('org::allbinary::game::input::PCGameKey'))->new(53, ($java::lang::Object::jloaded{'org::allbinary::string::CommonPhoneStrings'} // java::lang::Object::jload('org::allbinary::string::CommonPhoneStrings'))->getInstance()->{FIVE});
    $self->{SIX} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PCGameKey'} // java::lang::Object::jload('org::allbinary::game::input::PCGameKey'))->new(54, ($java::lang::Object::jloaded{'org::allbinary::string::CommonPhoneStrings'} // java::lang::Object::jload('org::allbinary::string::CommonPhoneStrings'))->getInstance()->{SIX});
    $self->{SEVEN} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PCGameKey'} // java::lang::Object::jload('org::allbinary::game::input::PCGameKey'))->new(55, ($java::lang::Object::jloaded{'org::allbinary::string::CommonPhoneStrings'} // java::lang::Object::jload('org::allbinary::string::CommonPhoneStrings'))->getInstance()->{SEVEN});
    $self->{EIGHT} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PCGameKey'} // java::lang::Object::jload('org::allbinary::game::input::PCGameKey'))->new(56, ($java::lang::Object::jloaded{'org::allbinary::string::CommonPhoneStrings'} // java::lang::Object::jload('org::allbinary::string::CommonPhoneStrings'))->getInstance()->{EIGHT});
    $self->{NINE} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PCGameKey'} // java::lang::Object::jload('org::allbinary::game::input::PCGameKey'))->new(57, ($java::lang::Object::jloaded{'org::allbinary::string::CommonPhoneStrings'} // java::lang::Object::jload('org::allbinary::string::CommonPhoneStrings'))->getInstance()->{NINE});
    $self->{DPAD_UP} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PCGameKey'} // java::lang::Object::jload('org::allbinary::game::input::PCGameKey'))->new(38, ($java::lang::Object::jloaded{'org::allbinary::string::CommonPhoneStrings'} // java::lang::Object::jload('org::allbinary::string::CommonPhoneStrings'))->getInstance()->{UP});
    $self->{DPAD_DOWN} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PCGameKey'} // java::lang::Object::jload('org::allbinary::game::input::PCGameKey'))->new(40, ($java::lang::Object::jloaded{'org::allbinary::string::CommonPhoneStrings'} // java::lang::Object::jload('org::allbinary::string::CommonPhoneStrings'))->getInstance()->{DOWN});
    $self->{DPAD_LEFT} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PCGameKey'} // java::lang::Object::jload('org::allbinary::game::input::PCGameKey'))->new(37, ($java::lang::Object::jloaded{'org::allbinary::string::CommonPhoneStrings'} // java::lang::Object::jload('org::allbinary::string::CommonPhoneStrings'))->getInstance()->{LEFT});
    $self->{DPAD_RIGHT} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PCGameKey'} // java::lang::Object::jload('org::allbinary::game::input::PCGameKey'))->new(39, ($java::lang::Object::jloaded{'org::allbinary::string::CommonPhoneStrings'} // java::lang::Object::jload('org::allbinary::string::CommonPhoneStrings'))->getInstance()->{RIGHT});
    $self->{DPAD_UP2} = $self->{DPAD_UP};
    $self->{DPAD_DOWN2} = $self->{DPAD_DOWN};
    $self->{DPAD_LEFT2} = $self->{DPAD_LEFT};
    $self->{DPAD_RIGHT2} = $self->{DPAD_RIGHT};
    $self->{COMMA} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PCGameKey'} // java::lang::Object::jload('org::allbinary::game::input::PCGameKey'))->new(44, "COMMA");
    $self->{SPACE} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PCGameKey'} // java::lang::Object::jload('org::allbinary::game::input::PCGameKey'))->new(32, "SPACE");
    $self->{DEL} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PCGameKey'} // java::lang::Object::jload('org::allbinary::game::input::PCGameKey'))->new(46, "DEL");
    $self->{STAR} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PCGameKey'} // java::lang::Object::jload('org::allbinary::game::input::PCGameKey'))->new(42, ($java::lang::Object::jloaded{'org::allbinary::string::CommonPhoneStrings'} // java::lang::Object::jload('org::allbinary::string::CommonPhoneStrings'))->getInstance()->{STAR});
    $self->{QUESTION} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PCGameKey'} // java::lang::Object::jload('org::allbinary::game::input::PCGameKey'))->new(47, "?");
    $self->{PERIOD} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PCGameKey'} // java::lang::Object::jload('org::allbinary::game::input::PCGameKey'))->new(46, ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{PERIOD});
    $self->{ESCAPE} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PCGameKey'} // java::lang::Object::jload('org::allbinary::game::input::PCGameKey'))->new(27, "Esc");
    $self->{BACK_SPACE} = ($java::lang::Object::jloaded{'org::allbinary::game::input::PCGameKey'} // java::lang::Object::jload('org::allbinary::game::input::PCGameKey'))->new(8, "Backspace");
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::input::PCKeyFactory::SINGLETON;
}


sub isSubmission {
    my ($self, $input) = @_;
        if (java::lang::Object::jsame($input, $self->{ENTER})
            ) {
            return 1;
        }
        return 0;
}


sub isDelete {
    my ($self, $input) = @_;
        if (java::lang::Object::jsame($input, $self->{DEL})
            ) {
            return 1;
        }
        return 0;
}


sub isBackSpace {
    my ($self, $input) = @_;
        if (java::lang::Object::jsame($input, $self->{BACK_SPACE})
            ) {
            return 1;
        }
        return 0;
}


sub isUp {
    my ($self, $input) = @_;
        if (java::lang::Object::jsame($input, $self->{DPAD_UP})
             || java::lang::Object::jsame($input, $self->{DPAD_UP2})
            ) {
            return 1;
        }
        return 0;
}


sub isDown {
    my ($self, $input) = @_;
        if (java::lang::Object::jsame($input, $self->{DPAD_DOWN})
             || java::lang::Object::jsame($input, $self->{DPAD_DOWN2})
            ) {
            return 1;
        }
        return 0;
}


sub isLeft {
    my ($self, $input) = @_;
        if (java::lang::Object::jsame($input, $self->{DPAD_LEFT})
             || java::lang::Object::jsame($input, $self->{DPAD_LEFT2})
            ) {
            return 1;
        }
        return 0;
}


sub isRight {
    my ($self, $input) = @_;
        if (java::lang::Object::jsame($input, $self->{DPAD_RIGHT})
             || java::lang::Object::jsame($input, $self->{DPAD_RIGHT2})
            ) {
            return 1;
        }
        return 0;
}


sub isEnter {
    my ($self, $input) = @_;
        if (java::lang::Object::jsame($input, $self->{ENTER})
            ) {
            return 1;
        }
        return 0;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::math::PositionStrings ();
# lazy: use org::allbinary::string::CommonPhoneStrings ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::game::input::PCGameKey ();

1;

