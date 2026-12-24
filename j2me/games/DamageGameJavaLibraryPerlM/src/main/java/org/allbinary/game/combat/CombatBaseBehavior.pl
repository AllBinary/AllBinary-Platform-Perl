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

package org::allbinary::game::combat::CombatBaseBehavior;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $NULL_COMBAT_BEHAVIOR, 'java::lang::LazyStatic', sub { 'org::allbinary::game::combat::CombatBaseBehavior'->new(($java::lang::Object::jloaded{'org::allbinary::game::combat::damage::DamageableBaseBehavior'} // java::lang::Object::jload('org::allbinary::game::combat::damage::DamageableBaseBehavior'))->getInstance(), ($java::lang::Object::jloaded{'org::allbinary::game::combat::destroy::DestroyableBaseBehavior'} // java::lang::Object::jload('org::allbinary::game::combat::destroy::DestroyableBaseBehavior'))->getInstance()) };

sub _init_fields {
    my ($self) = @_;
    $self->{damageableBaseBehavior} = undef unless exists $self->{damageableBaseBehavior};
    $self->{destroyableBaseBehavior} = undef unless exists $self->{destroyableBaseBehavior};
    $self->{readyForExplosion} = 0 unless exists $self->{readyForExplosion};
}


sub new {
    my ($class, $damageableBaseBehavior, $destroyableBaseBehavior) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{damageableBaseBehavior} = $damageableBaseBehavior;
        $self->{destroyableBaseBehavior} = $destroyableBaseBehavior;
    return $self;
}


sub getDamageableBaseBehavior {
    my ($self) = @_;
        return $self->{damageableBaseBehavior};
}


sub getDestroyableBaseBehavior {
    my ($self) = @_;
        return $self->{destroyableBaseBehavior};
}


sub isReadyForExplosion {
    my ($self) = @_;
        return $self->{readyForExplosion};
}


sub setReadyForExplosion {
    my ($self, $readyForExplosion) = @_;
        $self->{readyForExplosion} = $readyForExplosion;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::game::combat::damage::DamageableBaseBehavior ();
# lazy: use org::allbinary::game::combat::destroy::DestroyableBaseBehavior ();

1;

