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

package org::allbinary::physics::movement::BasicConstantVelocityMovement;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::physics::movement::Movement','org::allbinary::game::physics::velocity::VelocityInterfaceCompositeInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{velocityProperties} = undef unless exists $self->{velocityProperties};
    $self->{speedBasicDecimal} = ($org::allbinary::logic::math::BasicDecimal::ZERO_BIGDECIMAL // java::lang::Object::jstatic('org::allbinary::logic::math::BasicDecimal', 'ZERO_BIGDECIMAL'));
    $self->{axisMathVectorUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::math::vector::AxisMathVectorUtil'} // java::lang::Object::jload('org::allbinary::logic::math::vector::AxisMathVectorUtil'))->getInstance();
}


sub new {
    my ($class, $basicDecimal, $velocityProperties) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->setSpeedBasicDecimal($basicDecimal);
        $self->{velocityProperties} = $velocityProperties;
    return $self;
}


sub init {
    my ($self, $speedBasicDecimal, $angle, $otherAngle) = @_;
    return $self->SUPER::init(@_[1..$#_]) if (@_ != 4 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::math::BasicDecimal'))) && __PACKAGE__->can('SUPER::init');
        $self->{speedBasicDecimal} = $speedBasicDecimal;
        my $angleFactory = ($java::lang::Object::jloaded{'org::allbinary::math::AngleFactory'} // java::lang::Object::jload('org::allbinary::math::AngleFactory'))->getInstance();
        $self->{velocityProperties}->setVelocityWithBigDecimal($speedBasicDecimal, $angleFactory->getAt($angle), $angleFactory->getAt($otherAngle));
}


sub moveOutsideRadius {
    my ($self, $layer, $radius, $angle, $otherAngle) = @_;
    return $self->SUPER::moveOutsideRadius(@_[1..$#_]) if (@_ != 5 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayer'))) && __PACKAGE__->can('SUPER::moveOutsideRadius');
        my $scaleFactorValue = $self->{speedBasicDecimal}->getScaledFactorValue();
        my $xVector = (((((do { use integer; $self->{axisMathVectorUtil}->calculateX($radius, $angle) / $scaleFactorValue })) & 4294967295) ^ 2147483648) - 2147483648);
        my $yVector = (((((do { use integer; $self->{axisMathVectorUtil}->calculateY($radius, $angle) / $scaleFactorValue })) & 4294967295) ^ 2147483648) - 2147483648);
        my $zVector = (((((do { use integer; $self->{axisMathVectorUtil}->calculateZ($radius, $otherAngle) / $scaleFactorValue })) & 4294967295) ^ 2147483648) - 2147483648);
        $layer->moveDXYZ($xVector, $yVector, $zVector);
}


# throws Exception
sub process {
    my ($self, $layer) = @_;
    return $self->SUPER::process(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::AllBinaryGameLayer'))) && __PACKAGE__->can('SUPER::process');
        $layer->moveDXYZ($self->{velocityProperties}->getVelocityXBasicDecimalP()->getScaled(), $self->{velocityProperties}->getVelocityYBasicDecimalP()->getScaled(), $self->{velocityProperties}->getVelocityZBasicDecimalP()->getScaled());
}


sub toString {
    my ($self) = @_;
    return $self->SUPER::toString(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toString');
        return java::lang::Object::jstring($self->{velocityProperties});
}


sub stop {
    my ($self) = @_;
    return $self->SUPER::stop(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::stop');
        $self->{velocityProperties}->zero();
}


sub getVelocityProperties {
    my ($self) = @_;
    return $self->SUPER::getVelocityProperties(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getVelocityProperties');
        return $self->{velocityProperties};
}


sub setVelocityProperties {
    my ($self, $velocityProperties) = @_;
    return $self->SUPER::setVelocityProperties(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::physics::velocity::BasicVelocityProperties'))) && __PACKAGE__->can('SUPER::setVelocityProperties');
        $self->{velocityProperties} = $velocityProperties;
}


sub setSpeedBasicDecimal {
    my ($self, $speedBasicDecimal) = @_;
    return $self->SUPER::setSpeedBasicDecimal(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::math::BasicDecimal'))) && __PACKAGE__->can('SUPER::setSpeedBasicDecimal');
        $self->{speedBasicDecimal} = $speedBasicDecimal;
}


sub getSpeedBasicDecimal {
    my ($self) = @_;
    return $self->SUPER::getSpeedBasicDecimal(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getSpeedBasicDecimal');
        return $self->{speedBasicDecimal};
}

use java::lang::Object ();
# lazy: use org::allbinary::game::layer::AllBinaryGameLayer ();
# lazy: use org::allbinary::game::physics::velocity::BasicVelocityProperties ();
use org::allbinary::game::physics::velocity::VelocityInterfaceCompositeInterface ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();
use org::allbinary::logic::math::BasicDecimal ();
# lazy: use org::allbinary::logic::math::vector::AxisMathVectorUtil ();
# lazy: use org::allbinary::math::AngleFactory ();
use org::allbinary::physics::movement::Movement ();

1;

