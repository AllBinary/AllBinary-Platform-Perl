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

package org::allbinary::game::combat::weapon::SimpleWeaponProperties;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{damage} = 0 unless exists $self->{damage};
    $self->{dissipation} = 0 unless exists $self->{dissipation};
    $self->{range} = 0 unless exists $self->{range};
}

sub new {
    my ($class) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
    return $self;
}


sub set {
    my ($self, $simpleWeaponProperties) = @_;
        $self->setDamage($simpleWeaponProperties->getDamage());
        $self->setDissipation($simpleWeaponProperties->getDissipation());
        $self->setRange($simpleWeaponProperties->getRange());
}


sub setDamage {
    my ($self, $damage) = @_;
        $self->{damage} = $damage;
}


sub getDamage {
    my ($self) = @_;
        return unpack('l', pack('L', ($self->{damage}) & 0xffffffff));
}


sub setDissipation {
    my ($self, $dissipation) = @_;
        $self->{dissipation} = $dissipation;
}


sub getDissipation {
    my ($self) = @_;
        return $self->{dissipation};
}


sub getRange {
    my ($self) = @_;
        return unpack('l', pack('L', ($self->{range}) & 0xffffffff));
}


sub setRange {
    my ($self, $range) = @_;
        $self->{range} = $range;
}

use java::lang::Object ();

1;

