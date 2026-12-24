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

package org::allbinary::game::layer::weapon::WeaponLayerArrayLayerCircularStaticPool;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::game::layer::weapon::WeaponLayerArrayLayerCircularStaticPool'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{MAX} = 5;
    $self->{circularIndexUtil} = ($java::lang::Object::jloaded{'org::allbinary::util::CircularIndexUtil'} // java::lang::Object::jload('org::allbinary::util::CircularIndexUtil'))->createInstance($self->{MAX});
    $self->{WEAPONLAYER_ARRAY} = [(undef) x ((((($self->{MAX} * 2) & 4294967295) ^ 2147483648) - 2147483648))];
    $self->{TWO_WEAPONLAYER_ARRAY} = [(undef) x ($self->{MAX})];
    $self->{THREE_WEAPONLAYER_ARRAY} = [(undef) x ($self->{MAX})];
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::layer::weapon::WeaponLayerArrayLayerCircularStaticPool::instance;
}


sub init {
    my ($self) = @_;
        for (my $index = 0; $index < $self->{MAX}; $index++) {
            $self->{WEAPONLAYER_ARRAY}->[$index] = [(undef) x (1)];
            $self->{TWO_WEAPONLAYER_ARRAY}->[$index] = [(undef) x (2)];
            $self->{THREE_WEAPONLAYER_ARRAY}->[$index] = [(undef) x (3)];
        }
        $self->{WEAPONLAYER_ARRAY} = $self->{WEAPONLAYER_ARRAY};
        $self->{TWO_WEAPONLAYER_ARRAY} = $self->{TWO_WEAPONLAYER_ARRAY};
        $self->{THREE_WEAPONLAYER_ARRAY} = $self->{THREE_WEAPONLAYER_ARRAY};
}


sub getWeaponLayerArrays {
    my ($self, $size) = @_;
        if ($size == 1) {
            return $self->{WEAPONLAYER_ARRAY};
        } elsif ($size == 2) {
            return $self->{TWO_WEAPONLAYER_ARRAY};
        } elsif ($size == 3) {
            return $self->{THREE_WEAPONLAYER_ARRAY};
        }
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


# throws Exception
sub getInstanceArray {
    my ($self, $size) = @_;
        my $weaponLayerArray = $self->getWeaponLayerArrays($size)->[$self->{circularIndexUtil}->getIndex()];
        $self->{circularIndexUtil}->next();
        return $weaponLayerArray;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::util::CircularIndexUtil ();

1;

