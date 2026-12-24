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

package org::allbinary::game::ag::ai::NumberInSameGroupSequence;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{NUMBER_ON_SAME_TEAM_SEQUENCE_ZERO} = undef unless exists $self->{NUMBER_ON_SAME_TEAM_SEQUENCE_ZERO};
    $self->{NUMBER_ON_SAME_TEAM_SEQUENCE_ONE} = undef unless exists $self->{NUMBER_ON_SAME_TEAM_SEQUENCE_ONE};
    $self->{NUMBER_ON_SAME_TEAM_SEQUENCE_TWO} = undef unless exists $self->{NUMBER_ON_SAME_TEAM_SEQUENCE_TWO};
    $self->{NUMBER_ON_SAME_TEAM_SEQUENCE_THREE} = undef unless exists $self->{NUMBER_ON_SAME_TEAM_SEQUENCE_THREE};
    $self->{NUMBER_ON_SAME_TEAM_SEQUENCE_FOUR} = undef unless exists $self->{NUMBER_ON_SAME_TEAM_SEQUENCE_FOUR};
    $self->{NUMBER_ON_SAME_TEAM_SEQUENCE_FIVE} = undef unless exists $self->{NUMBER_ON_SAME_TEAM_SEQUENCE_FIVE};
    $self->{NUMBER_ON_SAME_TEAM_SEQUENCE_SIX} = undef unless exists $self->{NUMBER_ON_SAME_TEAM_SEQUENCE_SIX};
    $self->{NUMBER_ON_SAME_TEAM_SEQUENCE_SEVEN} = undef unless exists $self->{NUMBER_ON_SAME_TEAM_SEQUENCE_SEVEN};
    $self->{NUMBER_ON_SAME_TEAM_SEQUENCE_EIGHT} = undef unless exists $self->{NUMBER_ON_SAME_TEAM_SEQUENCE_EIGHT};
    $self->{NUMBER_ON_SAME_TEAM_SEQUENCE_NINE} = undef unless exists $self->{NUMBER_ON_SAME_TEAM_SEQUENCE_NINE};
    $self->{NUMBER_ON_SAME_TEAM_SEQUENCE} = undef unless exists $self->{NUMBER_ON_SAME_TEAM_SEQUENCE};
}


sub getInstance {
    my ($class) = @_;
        return 'org::allbinary::game::ag::ai::NumberInSameGroupSequence'->new();
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        my $smallIntegerSingletonFactory = ($java::lang::Object::jloaded{'org::allbinary::logic::math::SmallIntegerSingletonFactory'} // java::lang::Object::jload('org::allbinary::logic::math::SmallIntegerSingletonFactory'))->getInstance();
        $self->{NUMBER_ON_SAME_TEAM_SEQUENCE_ZERO} = $smallIntegerSingletonFactory->getAt(100);
        $self->{NUMBER_ON_SAME_TEAM_SEQUENCE_ONE} = $smallIntegerSingletonFactory->getAt(101);
        $self->{NUMBER_ON_SAME_TEAM_SEQUENCE_TWO} = $smallIntegerSingletonFactory->getAt(102);
        $self->{NUMBER_ON_SAME_TEAM_SEQUENCE_THREE} = $smallIntegerSingletonFactory->getAt(103);
        $self->{NUMBER_ON_SAME_TEAM_SEQUENCE_FOUR} = $smallIntegerSingletonFactory->getAt(104);
        $self->{NUMBER_ON_SAME_TEAM_SEQUENCE_FIVE} = $smallIntegerSingletonFactory->getAt(105);
        $self->{NUMBER_ON_SAME_TEAM_SEQUENCE_SIX} = $smallIntegerSingletonFactory->getAt(106);
        $self->{NUMBER_ON_SAME_TEAM_SEQUENCE_SEVEN} = $smallIntegerSingletonFactory->getAt(107);
        $self->{NUMBER_ON_SAME_TEAM_SEQUENCE_EIGHT} = $smallIntegerSingletonFactory->getAt(108);
        $self->{NUMBER_ON_SAME_TEAM_SEQUENCE_NINE} = $smallIntegerSingletonFactory->getAt(109);
        $self->{NUMBER_ON_SAME_TEAM_SEQUENCE} = [$self->{NUMBER_ON_SAME_TEAM_SEQUENCE_ZERO}, $self->{NUMBER_ON_SAME_TEAM_SEQUENCE_ONE}, $self->{NUMBER_ON_SAME_TEAM_SEQUENCE_THREE}, $self->{NUMBER_ON_SAME_TEAM_SEQUENCE_FOUR}, $self->{NUMBER_ON_SAME_TEAM_SEQUENCE_FIVE}, $self->{NUMBER_ON_SAME_TEAM_SEQUENCE_SIX}, $self->{NUMBER_ON_SAME_TEAM_SEQUENCE_SEVEN}, $self->{NUMBER_ON_SAME_TEAM_SEQUENCE_EIGHT}, $self->{NUMBER_ON_SAME_TEAM_SEQUENCE_NINE}];
    return $self;
}

use java::lang::Object ();
# lazy: use org::allbinary::logic::math::SmallIntegerSingletonFactory ();

1;

