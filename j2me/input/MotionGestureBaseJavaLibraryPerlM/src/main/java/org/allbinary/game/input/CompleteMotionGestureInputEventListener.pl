# Generated Code Do Not Modify

package org::allbinary::game::input::CompleteMotionGestureInputEventListener;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::game::input::CompleteMotionGestureInputEventListenerInterface';


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


sub onEvent {
    my ($self, $eventObject) = @_;
}


sub onCompleteMotionGestureInputEvent {
    my ($self, $completeMotionGestureInputEvent) = @_;
}

use java::lang::Object ();
# lazy: use org::allbinary::logic::util::event::AllBinaryEventObject ();
use org::allbinary::game::input::CompleteMotionGestureInputEventListenerInterface ();

1;

