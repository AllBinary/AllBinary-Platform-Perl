# Generated Code Do Not Modify

package org::allbinary::game::input::analog::AnalogLocationInput;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $NULL_ANALOG_LOCATION_INPUT, 'java::lang::LazyStatic', sub { 'org::allbinary::game::input::analog::AnalogLocationInput'->new(-1) };

sub _init_fields {
    my ($self) = @_;
    $self->{playerId} = 0 unless exists $self->{playerId};
    $self->{customGPoint} = undef unless exists $self->{customGPoint};
    $self->{rz} = 0 unless exists $self->{rz};
    $self->{rightTrigger} = 0 unless exists $self->{rightTrigger};
    $self->{leftTrigger} = 0 unless exists $self->{leftTrigger};
}


sub new {
    my ($class, $playerId) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
        $self->{playerId} = $playerId;
        $self->{customGPoint} = ($java::lang::Object::jloaded{'org::allbinary::graphics::CustomGPoint'} // java::lang::Object::jload('org::allbinary::graphics::CustomGPoint'))->new(0, 0, 0);
    return $self;
}


sub getPlayerId {
    my ($self) = @_;
        return unpack('l', pack('L', ($self->{playerId}) & 0xffffffff));
}


sub getCustomGPoint {
    my ($self) = @_;
        return $self->{customGPoint};
}


sub getRz {
    my ($self) = @_;
        return unpack('l', pack('L', ($self->{rz}) & 0xffffffff));
}


sub setRz {
    my ($self, $rz) = @_;
        $self->{rz} = $rz;
}


sub getRightTrigger {
    my ($self) = @_;
        return unpack('l', pack('L', ($self->{rightTrigger}) & 0xffffffff));
}


sub setRightTrigger {
    my ($self, $rightTrigger) = @_;
        $self->{rightTrigger} = $rightTrigger;
}


sub getLeftTrigger {
    my ($self) = @_;
        return unpack('l', pack('L', ($self->{leftTrigger}) & 0xffffffff));
}


sub setLeftTrigger {
    my ($self, $leftTrigger) = @_;
        $self->{leftTrigger} = $leftTrigger;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::graphics::CustomGPoint ();

1;

