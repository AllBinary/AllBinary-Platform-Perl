# Generated Code Do Not Modify

package org::allbinary::game::input::analog::AnalogLocationInputFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::game::input::analog::AnalogLocationInputFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{list} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::input::analog::AnalogLocationInputFactory::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub addPlayer {
    my ($self, $playerInputId) = @_;
        my $analogLocationInput = ($org::allbinary::game::input::analog::AnalogLocationInput::NULL_ANALOG_LOCATION_INPUT // java::lang::Object::jstatic('org::allbinary::game::input::analog::AnalogLocationInput', 'NULL_ANALOG_LOCATION_INPUT'));
        if ($playerInputId < $self->{list}->size()) {
            $analogLocationInput = $self->{list}->get($playerInputId);
        }
        if (java::lang::Object::jsame($analogLocationInput, ($org::allbinary::game::input::analog::AnalogLocationInput::NULL_ANALOG_LOCATION_INPUT // java::lang::Object::jstatic('org::allbinary::game::input::analog::AnalogLocationInput', 'NULL_ANALOG_LOCATION_INPUT')))
            ) {
            $analogLocationInput = 'org::allbinary::game::input::analog::AnalogLocationInput'->new($playerInputId);
            $self->{list}->add($analogLocationInput);
        }
}


sub getInstanceForPlayer {
    my ($self, $playerInputId) = @_;
        return $self->{list}->get($playerInputId);
}


sub getList {
    my ($self) = @_;
        return $self->{list};
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
use org::allbinary::game::input::analog::AnalogLocationInput ();

1;

