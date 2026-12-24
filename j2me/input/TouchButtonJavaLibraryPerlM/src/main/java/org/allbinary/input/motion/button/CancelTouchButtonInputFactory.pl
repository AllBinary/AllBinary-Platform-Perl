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

package org::allbinary::input::motion::button::CancelTouchButtonInputFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT} };

sub _init_fields {
    my ($self) = @_;
    $self->{cancelInputArray} = [(undef) x (($java::lang::Object::jloaded{'org::allbinary::game::input::InputFactory'} // java::lang::Object::jload('org::allbinary::game::input::InputFactory'))->getInstance()->{MAX})];
}


sub getInstance {
    my ($class) = @_;
        if (java::lang::Object::jsame(do { my $jc = $org::allbinary::input::motion::button::CancelTouchButtonInputFactory::instance; $jc }, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT})
            ) {
            $org::allbinary::input::motion::button::CancelTouchButtonInputFactory::instance = 'org::allbinary::input::motion::button::CancelTouchButtonInputFactory'->new();
        }
        return $org::allbinary::input::motion::button::CancelTouchButtonInputFactory::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        my $basicTouchInputFactory = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::BasicTouchInputFactory'} // java::lang::Object::jload('org::allbinary::input::motion::button::BasicTouchInputFactory'))->getInstance();
        for (my $index = ((((scalar(@{$self->{cancelInputArray}}) - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
            $self->{cancelInputArray}->[$index] = $basicTouchInputFactory->{NONE};
        }
        $self->{cancelInputArray}->[$basicTouchInputFactory->{UP}->getSourceId()] = $basicTouchInputFactory->{DOWN};
        $self->{cancelInputArray}->[$basicTouchInputFactory->{DOWN}->getSourceId()] = $basicTouchInputFactory->{UP};
        $self->{cancelInputArray}->[$basicTouchInputFactory->{LEFT}->getSourceId()] = $basicTouchInputFactory->{RIGHT};
        $self->{cancelInputArray}->[$basicTouchInputFactory->{RIGHT}->getSourceId()] = $basicTouchInputFactory->{LEFT};
    return $self;
}


sub getCancel {
    my ($self, $touchButtonInput) = @_;
        return $self->{cancelInputArray}->[$touchButtonInput->getSourceId()];
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::game::input::InputFactory ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::input::motion::button::BasicTouchInputFactory ();

1;

