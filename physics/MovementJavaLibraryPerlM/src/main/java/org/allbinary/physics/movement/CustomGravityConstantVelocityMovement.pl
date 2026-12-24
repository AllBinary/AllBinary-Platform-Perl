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

package org::allbinary::physics::movement::CustomGravityConstantVelocityMovement;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::physics::movement::BasicConstantVelocityMovement';


sub _init_fields {
    my ($self) = @_;
    $self->{customGravity} = 0 unless exists $self->{customGravity};
    $self->{gravityUtil} = ($java::lang::Object::jloaded{'org::allbinary::game::physics::acceleration::GravityUtil'} // java::lang::Object::jload('org::allbinary::game::physics::acceleration::GravityUtil'))->getInstance();
}


sub new {
    my ($class, $speedBasicDecimal, $customGravity) = @_;
    @{$java::lang::Object::jpre{$class}}{'customGravity'} = (0); my $self = $class->SUPER::new($speedBasicDecimal, ($java::lang::Object::jloaded{'org::allbinary::game::physics::velocity::VelocityProperties'} // java::lang::Object::jload('org::allbinary::game::physics::velocity::VelocityProperties'))->new((((($speedBasicDecimal->getUnscaled()) & 4294967295) ^ 2147483648) - 2147483648), (((($speedBasicDecimal->getUnscaled()) & 4294967295) ^ 2147483648) - 2147483648)));
    _init_fields($self);
        # super(...) made $self above
        $self->{customGravity} = $customGravity;
    return $self;
}


# throws Exception
sub process {
    my ($self, $layer) = @_;
    return $self->SUPER::process(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::AllBinaryGameLayer'))) && __PACKAGE__->can('SUPER::process');
        $self->SUPER::process($layer);
        $self->{gravityUtil}->process($self->getVelocityProperties(), $self->{customGravity});
        my $velocityProperties = $self->getVelocityProperties();
        $velocityProperties->limitMaxYForwardVelocity();
}

use java::lang::Object ();
# lazy: use org::allbinary::game::layer::AllBinaryGameLayer ();
# lazy: use org::allbinary::game::physics::acceleration::GravityUtil ();
# lazy: use org::allbinary::game::physics::velocity::VelocityProperties ();
# lazy: use org::allbinary::logic::math::BasicDecimal ();
use org::allbinary::physics::movement::BasicConstantVelocityMovement ();

1;

