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

package org::allbinary::business::advertisement::BottomLimiter;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::business::advertisement::BottomLimiter'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{bottom} = 0 unless exists $self->{bottom};
    $self->{deltaY} = 0 unless exists $self->{deltaY};
    $self->{lower} = 0 unless exists $self->{lower};
    $self->{higher} = 0 unless exists $self->{higher};
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::business::advertisement::BottomLimiter::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub init {
    my ($self, $lower, $higher) = @_;
        $self->{lower} = $lower;
        $self->{higher} = $higher;
}


sub update {
    my ($self) = @_;
        my $displayInfo = ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::DisplayInfoSingleton'} // java::lang::Object::jload('org::allbinary::graphics::displayable::DisplayInfoSingleton'))->getInstance();
        my $gameAdState = ($java::lang::Object::jloaded{'org::allbinary::business::advertisement::GameAdStateFactory'} // java::lang::Object::jload('org::allbinary::business::advertisement::GameAdStateFactory'))->getInstance()->getCurrentInstance();
        if ($gameAdState->isShowingAt()) {
            $self->{deltaY} = $self->{higher};
        } else {
            $self->{deltaY} = $self->{lower};
        }
        $self->{bottom} = (((($displayInfo->getLastHeight() - $self->{deltaY}) & 4294967295) ^ 2147483648) - 2147483648);
}


sub getDeltaY {
    my ($self) = @_;
        return $self->{deltaY};
}


sub getBottom {
    my ($self) = @_;
        return $self->{bottom};
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::game::GameAdState ();
# lazy: use org::allbinary::graphics::displayable::DisplayInfoSingleton ();
# lazy: use org::allbinary::business::advertisement::GameAdStateFactory ();

1;

