# Generated Code Do Not Modify

package org::allbinary::game::BasicGameInfoFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $SINGLETON, 'java::lang::LazyStatic', sub { 'org::allbinary::game::BasicGameInfoFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{currentReleaseIndex} = 0 unless exists $self->{currentReleaseIndex};
    $self->{currentDestroyIndex} = 0 unless exists $self->{currentDestroyIndex};
    $self->{total} = 0 unless exists $self->{total};
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::BasicGameInfoFactory::SINGLETON;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub init {
    my ($self, $total) = @_;
        $self->{currentReleaseIndex} = 0;
        $self->{currentDestroyIndex} = 0;
        $self->{total} = $total;
}


sub isPeaked {
    my ($self) = @_;
        if ($self->{currentDestroyIndex} >= $self->{total}) {
            return 1;
        } else {
            return 0;
        }
}


sub howManyLeft {
    my ($self) = @_;
        return (((($self->{total} - $self->{currentDestroyIndex}) & 4294967295) ^ 2147483648) - 2147483648);
}

use java::lang::Object ();
use java::lang::LazyStatic ();

1;

