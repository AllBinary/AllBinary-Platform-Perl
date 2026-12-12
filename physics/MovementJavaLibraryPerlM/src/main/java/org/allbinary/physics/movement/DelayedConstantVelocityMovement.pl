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

package org::allbinary::physics::movement::DelayedConstantVelocityMovement;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::physics::movement::BasicConstantVelocityMovement';


sub _init_fields {
    my ($self) = @_;
    $self->{timeDelayHelper} = ($java::lang::Object::jloaded{'org::allbinary::time::TimeDelayHelper'} // java::lang::Object::jload('org::allbinary::time::TimeDelayHelper'))->new(60);
}


sub new {
    my ($class, $basicDecimal, $velocityProperties) = @_;
    my $self = $class->SUPER::new($basicDecimal, $velocityProperties);
    _init_fields($self);
        # super(...) made $self above
    return $self;
}


sub init {
    my ($self, $speedBasicDecimal, $angle, $otherAngle) = @_;
    return $self->SUPER::init(@_[1..$#_]) if (@_ != 4 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::math::BasicDecimal'))) && __PACKAGE__->can('SUPER::init');
}


# throws Exception
sub process {
    my ($self, $layer) = @_;
    return $self->SUPER::process(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::AllBinaryGameLayer'))) && __PACKAGE__->can('SUPER::process');
        if ($self->{timeDelayHelper}->isTime(($java::lang::Object::jloaded{'org::allbinary::time::GameTickTimeDelayHelperFactory'} // java::lang::Object::jload('org::allbinary::time::GameTickTimeDelayHelperFactory'))->getInstance()->{startTime})) {
            $self->SUPER::process($layer);
        }
}

use java::lang::Object ();
# lazy: use org::allbinary::game::layer::AllBinaryGameLayer ();
# lazy: use org::allbinary::game::physics::velocity::BasicVelocityProperties ();
# lazy: use org::allbinary::logic::math::BasicDecimal ();
# lazy: use org::allbinary::time::GameTickTimeDelayHelperFactory ();
# lazy: use org::allbinary::time::TimeDelayHelper ();
use org::allbinary::physics::movement::BasicConstantVelocityMovement ();

1;

