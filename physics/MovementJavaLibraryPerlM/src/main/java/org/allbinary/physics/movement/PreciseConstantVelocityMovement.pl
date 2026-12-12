# Generated Code Do Not Modify

package org::allbinary::physics::movement::PreciseConstantVelocityMovement;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::physics::movement::BasicConstantVelocityMovement';


sub _init_fields {
    my ($self) = @_;
    $self->{accumulatedX} = 0 unless exists $self->{accumulatedX};
    $self->{accumulatedY} = 0 unless exists $self->{accumulatedY};
    $self->{accumulatedZ} = 0 unless exists $self->{accumulatedZ};
    $self->{factorValue} = ($java::lang::Object::jloaded{'org::allbinary::logic::math::ScaleFactorFactory'} // java::lang::Object::jload('org::allbinary::logic::math::ScaleFactorFactory'))->getInstance()->{DEFAULT_SCALE_VALUE};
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
        my $mathUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::math::MathUtil'} // java::lang::Object::jload('org::allbinary::logic::math::MathUtil'))->getInstance();
        my $velocityProperties = $self->getVelocityProperties();
        $self->{accumulatedX} = int(($self->{accumulatedX} + $velocityProperties->getVelocityXBasicDecimalP()->getUnscaled()));
        $self->{accumulatedY} = int(($self->{accumulatedY} + $velocityProperties->getVelocityYBasicDecimalP()->getUnscaled()));
        $self->{accumulatedZ} = int(($self->{accumulatedZ} + $velocityProperties->getVelocityZBasicDecimalP()->getUnscaled()));
        $layer->moveDXYZ(int($self->{accumulatedX} / $self->{factorValue}), int($self->{accumulatedY} / $self->{factorValue}), int($self->{accumulatedZ} / $self->{factorValue}));
        if ($mathUtil->abs($self->{accumulatedX}) > $self->{factorValue}) {
            $self->{accumulatedX} = 0;
        }
        if ($mathUtil->abs($self->{accumulatedY}) > $self->{factorValue}) {
            $self->{accumulatedY} = 0;
        }
        if ($mathUtil->abs($self->{accumulatedZ}) > $self->{factorValue}) {
            $self->{accumulatedZ} = 0;
        }
}

use java::lang::Object ();
# lazy: use org::allbinary::game::layer::AllBinaryGameLayer ();
# lazy: use org::allbinary::game::physics::velocity::BasicVelocityProperties ();
# lazy: use org::allbinary::logic::math::BasicDecimal ();
# lazy: use org::allbinary::logic::math::MathUtil ();
# lazy: use org::allbinary::logic::math::ScaleFactorFactory ();
use org::allbinary::physics::movement::BasicConstantVelocityMovement ();

1;

