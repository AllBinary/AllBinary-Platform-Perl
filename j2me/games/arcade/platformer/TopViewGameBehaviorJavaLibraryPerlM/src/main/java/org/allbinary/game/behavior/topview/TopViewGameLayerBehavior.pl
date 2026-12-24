# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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

package org::allbinary::game::behavior::topview::TopViewGameLayerBehavior;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::layer::behavior::GameLayerBehavior';


sub _init_fields {
    my ($self) = @_;
    $self->{maxGravityActionIndex} = 0 unless exists $self->{maxGravityActionIndex};
    $self->{isJumpAction} = 1;
    $self->{isJumpOver} = 0;
    $self->{isFallingWithoutJumpAttempt} = 0;
    $self->{gravityActionIndex} = 0;
}


sub new {
    my ($class, $maxGravityActionIndex) = @_;
    @{$java::lang::Object::jpre{$class}}{'maxGravityActionIndex', 'isJumpAction', 'isJumpOver', 'isFallingWithoutJumpAttempt', 'gravityActionIndex'} = (0, 0, 0, 0, 0); my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{maxGravityActionIndex} = $maxGravityActionIndex;
    return $self;
}


sub gravity {
    my ($self) = @_;
    return $self->SUPER::gravity(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::gravity');
        if ($self->{gravityActionIndex} == 0) {
            (++$self->{gravityActionIndex} > 2147483647 && ($self->{gravityActionIndex} = -2147483648));
            $self->{isFallingWithoutJumpAttempt} = 1;
        }
}


sub land {
    my ($self, $velocityProperties) = @_;
    return $self->SUPER::land(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::physics::velocity::VelocityProperties'))) && __PACKAGE__->can('SUPER::land');
        $velocityProperties->getVelocityYBasicDecimalP()->setint(0);
        $self->landReset();
}


sub landReset {
    my ($self) = @_;
    return $self->SUPER::landReset(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::landReset');
        $self->{gravityActionIndex} = 0;
        $self->{isFallingWithoutJumpAttempt} = 0;
        $self->{isJumpAction} = 1;
        $self->{isJumpOver} = 0;
}


sub up {
    my ($self, $velocityProperties, $acceleration, $jumpBehavior, $accelerationMultiplier) = @_;
    return $self->SUPER::up(@_[1..$#_]) if (@_ != 5 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::physics::velocity::VelocityProperties')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::physics::acceleration::BasicAccelerationProperties'))) && __PACKAGE__->can('SUPER::up');
        if (!($self->{isJumpOver})) {
            if ($self->{gravityActionIndex} < $self->{maxGravityActionIndex}) {
                my $acceleration2 = ((((((((-($acceleration->getForward())) & 4294967295) ^ 2147483648) - 2147483648) * $accelerationMultiplier) & 4294967295) ^ 2147483648) - 2147483648);
                $velocityProperties->getVelocityYBasicDecimalP()->addint($acceleration2);
                $velocityProperties->limitXYToForwardAndReverseMaxVelocity();
                (++$self->{gravityActionIndex} > 2147483647 && ($self->{gravityActionIndex} = -2147483648));
            } else {
            }
        } else {
        }
        if ($self->{isJumpAction}) {
            $jumpBehavior->process();
            $self->{isJumpAction} = 0;
        }
}


sub inputFrames {
    my ($self, $velocityProperties) = @_;
    return $self->SUPER::inputFrames(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::physics::velocity::VelocityProperties'))) && __PACKAGE__->can('SUPER::inputFrames');
        if ($self->{gravityActionIndex} > 0 && $velocityProperties->getVelocityYBasicDecimalP()->getUnscaled() > 0) {
            $self->{isJumpOver} = 1;
        }
}

use java::lang::Object ();
use org::allbinary::game::layer::behavior::GameLayerBehavior ();
# lazy: use org::allbinary::game::physics::acceleration::BasicAccelerationProperties ();
# lazy: use org::allbinary::game::physics::velocity::VelocityProperties ();

1;

