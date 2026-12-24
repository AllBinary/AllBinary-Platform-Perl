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

package org::allbinary::game::input::event::GameKeyEventFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT} };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{TOUCH_BUTTON_SOURCE_ID} = 2;
    $self->{MOTION_GESTURE_SOURCE_ID} = 3;
    $self->{MAX_SOURCES} = 4;
    $self->{ARRAY} = (do { my $jd1 = $self->{MAX_SOURCES}; my $jd2 = ($java::lang::Object::jloaded{'org::allbinary::game::input::InputFactory'} // java::lang::Object::jload('org::allbinary::game::input::InputFactory'))->getInstance()->{MAX}; [map { [(undef) x ($jd2)] } 1 .. ($jd1)] });
}


sub getInstance {
    my ($class) = @_;
        if (java::lang::Object::jsame(do { my $jc = $org::allbinary::game::input::event::GameKeyEventFactory::instance; $jc }, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT})
            ) {
            $org::allbinary::game::input::event::GameKeyEventFactory::instance = 'org::allbinary::game::input::event::GameKeyEventFactory'->new();
        }
        return $org::allbinary::game::input::event::GameKeyEventFactory::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub init {
    my ($self) = @_;
        my $nullUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance();
        my $size = ($java::lang::Object::jloaded{'org::allbinary::game::input::InputFactory'} // java::lang::Object::jload('org::allbinary::game::input::InputFactory'))->getInstance()->{MAX};
        for (my $index = $self->{MAX_SOURCES}; (--$index < -2147483648 ? ($index = 2147483647) : $index) >= 0; ) {
            for (my $index2 = $size; (--$index2 < -2147483648 ? ($index2 = 2147483647) : $index2) >= 0; ) {
                do { my $ja = $self->{ARRAY}->[$index]; my $ji = $index2; $ja->[$ji] = ($java::lang::Object::jloaded{'org::allbinary::game::input::event::GameKeyEvent'} // java::lang::Object::jload('org::allbinary::game::input::event::GameKeyEvent'))->createEvent($nullUtil->{NULL_OBJECT}, $index, $index2) };
            }
        }
}


# throws Exception
sub getInstanceForKey {
    my ($self, $anyType, $key) = @_;
        my $gameKeyEvent = $self->{ARRAY}->[$anyType->getSourceId()]->[$key];
        return $gameKeyEvent;
}


# throws Exception
sub getInstanceForInput {
    my ($self, $anyType, $input) = @_;
        my $gameKeyEvent = $self->{ARRAY}->[$anyType->getSourceId()]->[$input->getId()];
        return $gameKeyEvent;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::game::input::GameKeyEventSourceInterface ();
# lazy: use org::allbinary::game::input::Input ();
# lazy: use org::allbinary::game::input::InputFactory ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::game::input::event::GameKeyEvent ();

1;

