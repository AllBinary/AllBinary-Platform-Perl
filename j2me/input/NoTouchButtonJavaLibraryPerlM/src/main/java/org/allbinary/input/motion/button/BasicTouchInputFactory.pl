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
    $self->{SPECIAL_BUTTON_SIX} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButtonInput'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButtonInput'))->new(((((($java::lang::Object::jloaded{'org::allbinary::game::input::InputFactory'} // java::lang::Object::jload('org::allbinary::game::input::InputFactory'))->getInstance()->{MAX} - 30) & 4294967295) ^ 2147483648) - 2147483648), "Button 6");
    $self->{SPECIAL_BUTTON_FIVE} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButtonInput'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButtonInput'))->new(((((($java::lang::Object::jloaded{'org::allbinary::game::input::InputFactory'} // java::lang::Object::jload('org::allbinary::game::input::InputFactory'))->getInstance()->{MAX} - 31) & 4294967295) ^ 2147483648) - 2147483648), "Button 5");
    $self->{SPECIAL_BUTTON_FOUR} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButtonInput'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButtonInput'))->new(((((($java::lang::Object::jloaded{'org::allbinary::game::input::InputFactory'} // java::lang::Object::jload('org::allbinary::game::input::InputFactory'))->getInstance()->{MAX} - 32) & 4294967295) ^ 2147483648) - 2147483648), "Button 4");
    $self->{SPECIAL_BUTTON_THREE} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButtonInput'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButtonInput'))->new(((((($java::lang::Object::jloaded{'org::allbinary::game::input::InputFactory'} // java::lang::Object::jload('org::allbinary::game::input::InputFactory'))->getInstance()->{MAX} - 33) & 4294967295) ^ 2147483648) - 2147483648), "Button 3");
    $self->{SPECIAL_BUTTON_TWO} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButtonInput'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButtonInput'))->new(((((($java::lang::Object::jloaded{'org::allbinary::game::input::InputFactory'} // java::lang::Object::jload('org::allbinary::game::input::InputFactory'))->getInstance()->{MAX} - 34) & 4294967295) ^ 2147483648) - 2147483648), "Button 2");
    $self->{SPECIAL_BUTTON_ONE} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButtonInput'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButtonInput'))->new(((((($java::lang::Object::jloaded{'org::allbinary::game::input::InputFactory'} // java::lang::Object::jload('org::allbinary::game::input::InputFactory'))->getInstance()->{MAX} - 35) & 4294967295) ^ 2147483648) - 2147483648), "Button 1");
    $self->{UP} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButtonInput'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButtonInput'))->new(((((($java::lang::Object::jloaded{'org::allbinary::game::input::InputFactory'} // java::lang::Object::jload('org::allbinary::game::input::InputFactory'))->getInstance()->{MAX} - 36) & 4294967295) ^ 2147483648) - 2147483648), "Up Button");
    $self->{LEFT} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButtonInput'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButtonInput'))->new(((((($java::lang::Object::jloaded{'org::allbinary::game::input::InputFactory'} // java::lang::Object::jload('org::allbinary::game::input::InputFactory'))->getInstance()->{MAX} - 37) & 4294967295) ^ 2147483648) - 2147483648), "Left Button");
    $self->{RIGHT} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButtonInput'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButtonInput'))->new(((((($java::lang::Object::jloaded{'org::allbinary::game::input::InputFactory'} // java::lang::Object::jload('org::allbinary::game::input::InputFactory'))->getInstance()->{MAX} - 38) & 4294967295) ^ 2147483648) - 2147483648), "Right Button");
    $self->{DOWN} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButtonInput'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButtonInput'))->new(((((($java::lang::Object::jloaded{'org::allbinary::game::input::InputFactory'} // java::lang::Object::jload('org::allbinary::game::input::InputFactory'))->getInstance()->{MAX} - 39) & 4294967295) ^ 2147483648) - 2147483648), "Down Button");
    $self->{NONE} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButtonInput'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButtonInput'))->new(((((($java::lang::Object::jloaded{'org::allbinary::game::input::InputFactory'} // java::lang::Object::jload('org::allbinary::game::input::InputFactory'))->getInstance()->{MAX} - 40) & 4294967295) ^ 2147483648) - 2147483648), "No Button");
    $self->{initialized} = 0;
    $self->{list} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        if (java::lang::Object::jsame(do { my $jc = $org::allbinary::input::motion::button::BasicTouchInputFactory::instance; $jc }, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT})
            ) {
            $org::allbinary::input::motion::button::BasicTouchInputFactory::instance = 'org::allbinary::input::motion::button::BasicTouchInputFactory'->new();
        }
        return $org::allbinary::input::motion::button::BasicTouchInputFactory::instance;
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
            $self->updateAllList($self->{list}, $inputToGameKeyMapping);
        }
}


sub updateAll {
    my ($self, $inputToGameKeyMapping) = @_;
        $self->updateAllList($self->getList(), $inputToGameKeyMapping);
}


sub updateAllList {
    my ($self, $list, $inputToGameKeyMapping) = @_;
        $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonLabels'} // java::lang::Object::jload('org::allbinary::string::CommonLabels'))->getInstance()->{START})->appendint($list->size())), $self, "updateAll");
        for (my $index = (((($list->size() - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
            my $touchButtonInput = $list->get($index);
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

