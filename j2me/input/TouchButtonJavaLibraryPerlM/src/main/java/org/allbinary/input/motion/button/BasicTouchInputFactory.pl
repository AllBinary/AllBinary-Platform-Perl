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

package org::allbinary::input::motion::button::BasicTouchInputFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT} };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{SPECIAL_BUTTON_SEVEN_TESTING_ONLY} = undef unless exists $self->{SPECIAL_BUTTON_SEVEN_TESTING_ONLY};
    $self->{SPECIAL_BUTTON_EIGHT_TESTING_ONLY} = undef unless exists $self->{SPECIAL_BUTTON_EIGHT_TESTING_ONLY};
    $self->{SPECIAL_BUTTON_SIX} = undef unless exists $self->{SPECIAL_BUTTON_SIX};
    $self->{SPECIAL_BUTTON_FIVE} = undef unless exists $self->{SPECIAL_BUTTON_FIVE};
    $self->{SPECIAL_BUTTON_FOUR} = undef unless exists $self->{SPECIAL_BUTTON_FOUR};
    $self->{SPECIAL_BUTTON_THREE} = undef unless exists $self->{SPECIAL_BUTTON_THREE};
    $self->{SPECIAL_BUTTON_TWO} = undef unless exists $self->{SPECIAL_BUTTON_TWO};
    $self->{SPECIAL_BUTTON_ONE} = undef unless exists $self->{SPECIAL_BUTTON_ONE};
    $self->{UP} = undef unless exists $self->{UP};
    $self->{LEFT} = undef unless exists $self->{LEFT};
    $self->{RIGHT} = undef unless exists $self->{RIGHT};
    $self->{DOWN} = undef unless exists $self->{DOWN};
    $self->{NONE} = undef unless exists $self->{NONE};
    $self->{initialized} = 0;
    $self->{list} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
}


sub getInstance {
    my ($class) = @_;
        if (java::lang::Object::jsame(do { my $jc = $org::allbinary::input::motion::button::BasicTouchInputFactory::instance; $jc }, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT})
            ) {
            $org::allbinary::input::motion::button::BasicTouchInputFactory::instance = 'org::allbinary::input::motion::button::BasicTouchInputFactory'->new();
        }
        return $org::allbinary::input::motion::button::BasicTouchInputFactory::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        my $MAX = ($java::lang::Object::jloaded{'org::allbinary::game::input::InputFactory'} // java::lang::Object::jload('org::allbinary::game::input::InputFactory'))->getInstance()->{MAX};
        $self->{SPECIAL_BUTTON_SEVEN_TESTING_ONLY} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButtonInput'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButtonInput'))->new((((($MAX - 41) & 4294967295) ^ 2147483648) - 2147483648), "Button 7 - Testing Only May Cross Over Key Values");
        $self->{SPECIAL_BUTTON_EIGHT_TESTING_ONLY} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButtonInput'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButtonInput'))->new((((($MAX - 42) & 4294967295) ^ 2147483648) - 2147483648), "Button 8 - Testing Only May Cross Over Key Values");
        $self->{SPECIAL_BUTTON_SIX} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButtonInput'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButtonInput'))->new((((($MAX - 30) & 4294967295) ^ 2147483648) - 2147483648), "Button 6");
        $self->{SPECIAL_BUTTON_FIVE} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButtonInput'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButtonInput'))->new((((($MAX - 31) & 4294967295) ^ 2147483648) - 2147483648), "Button 5");
        $self->{SPECIAL_BUTTON_FOUR} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButtonInput'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButtonInput'))->new((((($MAX - 32) & 4294967295) ^ 2147483648) - 2147483648), "Button 4");
        $self->{SPECIAL_BUTTON_THREE} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButtonInput'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButtonInput'))->new((((($MAX - 33) & 4294967295) ^ 2147483648) - 2147483648), "Button 3");
        $self->{SPECIAL_BUTTON_TWO} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButtonInput'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButtonInput'))->new((((($MAX - 34) & 4294967295) ^ 2147483648) - 2147483648), "Button 2");
        $self->{SPECIAL_BUTTON_ONE} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButtonInput'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButtonInput'))->new((((($MAX - 35) & 4294967295) ^ 2147483648) - 2147483648), "Button 1");
        $self->{UP} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButtonInput'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButtonInput'))->new((((($MAX - 36) & 4294967295) ^ 2147483648) - 2147483648), "Up Button");
        $self->{LEFT} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButtonInput'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButtonInput'))->new((((($MAX - 37) & 4294967295) ^ 2147483648) - 2147483648), "Left Button");
        $self->{RIGHT} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButtonInput'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButtonInput'))->new((((($MAX - 38) & 4294967295) ^ 2147483648) - 2147483648), "Right Button");
        $self->{DOWN} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButtonInput'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButtonInput'))->new((((($MAX - 39) & 4294967295) ^ 2147483648) - 2147483648), "Down Button");
        $self->{NONE} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButtonInput'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButtonInput'))->new((((($MAX - 40) & 4294967295) ^ 2147483648) - 2147483648), "No Button");
    return $self;
}


sub init {
    my ($self, $inputToGameKeyMapping) = @_;
        if (!($self->{initialized})) {
            $self->{initialized} = 1;
            $self->{list}->add($self->{UP});
            $self->{list}->add($self->{LEFT});
            $self->{list}->add($self->{RIGHT});
            $self->{list}->add($self->{DOWN});
            $self->{list}->add($self->{SPECIAL_BUTTON_TWO});
            $self->{list}->add($self->{SPECIAL_BUTTON_FOUR});
            $self->{list}->add($self->{SPECIAL_BUTTON_THREE});
            $self->{list}->add($self->{SPECIAL_BUTTON_ONE});
            $self->{list}->add($self->{SPECIAL_BUTTON_FIVE});
            $self->{list}->add($self->{SPECIAL_BUTTON_SIX});
            $self->{list}->add($self->{SPECIAL_BUTTON_SIX});
            $self->{list}->add($self->{SPECIAL_BUTTON_SEVEN_TESTING_ONLY});
            $self->{list}->add($self->{SPECIAL_BUTTON_EIGHT_TESTING_ONLY});
            $self->updateAllFromList($self->{list}, $inputToGameKeyMapping);
        }
}


sub updateAll {
    my ($self, $inputToGameKeyMapping) = @_;
        $self->updateAllFromList($self->{list}, $inputToGameKeyMapping);
}


sub updateAllFromList {
    my ($self, $list, $inputToGameKeyMapping) = @_;
        $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonLabels'} // java::lang::Object::jload('org::allbinary::string::CommonLabels'))->getInstance()->{START_LABEL})->appendint($list->size())), $self, "updateAll");
        my $touchButtonInput = undef;
        for (my $index = (((($list->size() - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
            $touchButtonInput = $list->{objectArray}->[$index];
            $touchButtonInput->update($inputToGameKeyMapping);
        }
}


sub getList {
    my ($self) = @_;
        return $self->{list};
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::game::input::InputFactory ();
# lazy: use org::allbinary::game::input::mapping::InputToGameKeyMapping ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::string::CommonLabels ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::input::motion::button::TouchButtonInput ();

1;

