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

package org::allbinary::game::midlet::DemoGameMidletEvent;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::util::event::AllBinaryEventObject';


sub _init_fields {
    my ($self) = @_;
    $self->{demoGameMidletState} = undef unless exists $self->{demoGameMidletState};
}


sub new {
    my ($class, $anyType, $demoGameMidletState) = @_;
    my $self = $class->SUPER::new($anyType);
    _init_fields($self);
        # super(...) made $self above
        $self->{demoGameMidletState} = $demoGameMidletState;
    return $self;
}


sub init {
    my ($self, $anyType) = @_;
    return $self->SUPER::init(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::init');
        $self->setSource($anyType);
}


sub setDemoGameMidletState {
    my ($self, $demoGameMidletState) = @_;
    return $self->SUPER::setDemoGameMidletState(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setDemoGameMidletState');
        $self->{demoGameMidletState} = $demoGameMidletState;
}


sub getDemoGameMidletState {
    my ($self) = @_;
    return $self->SUPER::getDemoGameMidletState(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getDemoGameMidletState');
        return $self->{demoGameMidletState};
}

use java::lang::Object ();
use org::allbinary::logic::util::event::AllBinaryEventObject ();

1;

