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

package org::allbinary::game::input::InputFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT} };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{KEY_CODE_LABEL} = "KeyCode: ";
    $self->{DEVICE_ID_LABEL} = "DeviceId: ";
    $self->{MAX} = ($java::lang::Object::jloaded{'org::allbinary::logic::math::SmallIntegerSingletonFactory'} // java::lang::Object::jload('org::allbinary::logic::math::SmallIntegerSingletonFactory'))->getInstance()->getMin();
    $self->{inputIntegerArray} = [(undef) x ($self->{MAX})];
    $self->{NO_INPUT} = ($java::lang::Object::jloaded{'org::allbinary::game::input::Input'} // java::lang::Object::jload('org::allbinary::game::input::Input'))->new(0, $self->{commonStrings}->{UNKNOWN});
}


sub getInstance {
    my ($class) = @_;
        if (java::lang::Object::jsame(do { my $jc = $org::allbinary::game::input::InputFactory::instance; $jc }, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT})
            ) {
            $org::allbinary::game::input::InputFactory::instance = 'org::allbinary::game::input::InputFactory'->new();
        }
        return $org::allbinary::game::input::InputFactory::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        my $size = scalar(@{$self->{inputIntegerArray}});
        for (my $index = 0; $index < $size; $index++) {
            $self->{inputIntegerArray}->[$index] = $self->{NO_INPUT};
        }
    return $self;
}


sub add {
    my ($self, $id, $input) = @_;
        $self->{inputIntegerArray}->[$id] = $input;
}


sub getInstanceById {
    my ($self, $id) = @_;
        if ($id < 0) {
            $id = ((((-($id)) & 4294967295) ^ 2147483648) - 2147483648);
        }
        if ($id > scalar(@{$self->{inputIntegerArray}})) {
            $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append("Warning id: ")->appendint($id)), $self, $self->{commonStrings}->{GET_INSTANCE});
            return $self->{NO_INPUT};
        }
        return $self->{inputIntegerArray}->[$id];
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::math::SmallIntegerSingletonFactory ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::game::input::Input ();

1;

