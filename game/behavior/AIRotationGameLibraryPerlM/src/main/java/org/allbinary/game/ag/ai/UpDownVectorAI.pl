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

package org::allbinary::game::ag::ai::UpDownVectorAI;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::ai::BasicAI';


sub _init_fields {
    my ($self) = @_;
    $self->{velocityInterface} = undef unless exists $self->{velocityInterface};
    $self->{index} = 0;
}


sub new {
    my ($class, $ownerLayerInterface, $gameInput) = @_;
    @{$java::lang::Object::jpre{$class}}{'index'} = (0); my $self = $class->SUPER::new($ownerLayerInterface, $gameInput);
    _init_fields($self);
        # super(...) made $self above
        my $velocityInterfaceCompositeInterface = $self->getOwnerLayerInterface();
        $self->{velocityInterface} = $velocityInterfaceCompositeInterface->getVelocityProperties();
        $self->{velocityInterface}->getVelocityYBasicDecimalP()->setint(0);
    return $self;
}


# throws Exception
sub processAI {
    my ($self, $allBinaryLayerManager) = @_;
    return $self->SUPER::processAI(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayerManager'))) && __PACKAGE__->can('SUPER::processAI');
        my $y = (((($self->getOwnerLayerInterface()->getHeight() * 270) & 4294967295) ^ 2147483648) - 2147483648);
        if ($self->{index} < 5) {
            my $basicDecimal = $self->{velocityInterface}->getVelocityYBasicDecimalP();
            $basicDecimal->setint(0);
            $basicDecimal->addint($y);
            (++$self->{index} > 2147483647 && ($self->{index} = -2147483648));
        } elsif ($self->{index} < 10) {
            my $basicDecimal = $self->{velocityInterface}->getVelocityYBasicDecimalP();
            $basicDecimal->setint(0);
            $basicDecimal->subtractint($y);
            (++$self->{index} > 2147483647 && ($self->{index} = -2147483648));
        } else {
            $self->{index} = 0;
            $self->processAI($allBinaryLayerManager);
        }
}

use java::lang::Object ();
use org::allbinary::game::ai::BasicAI ();
# lazy: use org::allbinary::game::input::GameInput ();
# lazy: use org::allbinary::game::physics::velocity::BasicVelocityProperties ();
# lazy: use org::allbinary::game::physics::velocity::VelocityInterfaceCompositeInterface ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();
# lazy: use org::allbinary::layer::AllBinaryLayerManager ();
# lazy: use org::allbinary::logic::math::BasicDecimal ();

1;

