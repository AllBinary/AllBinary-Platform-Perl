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

package org::allbinary::physics::movement::ConstantVelocityNotifyViewChangeMovement;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::physics::movement::Movement';


sub _init_fields {
    my ($self) = @_;
    $self->{basicVelocityProperties} = undef unless exists $self->{basicVelocityProperties};
    $self->{speedBasicDecimal} = undef unless exists $self->{speedBasicDecimal};
    $self->{axisMathVectorUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::math::vector::AxisMathVectorUtil'} // java::lang::Object::jload('org::allbinary::logic::math::vector::AxisMathVectorUtil'))->getInstance();
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{speedBasicDecimal} = ($org::allbinary::logic::math::BasicDecimal::ZERO_BIGDECIMAL // java::lang::Object::jstatic('org::allbinary::logic::math::BasicDecimal', 'ZERO_BIGDECIMAL'));
        $self->{basicVelocityProperties} = ($java::lang::Object::jloaded{'org::allbinary::game::physics::velocity::BasicVelocityProperties'} // java::lang::Object::jload('org::allbinary::game::physics::velocity::BasicVelocityProperties'))->new();
    return $self;
}


sub init {
    my ($self, $speedBasicDecimal, $angle, $otherAngle) = @_;
    return $self->SUPER::init(@_[1..$#_]) if (@_ != 4 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::math::BasicDecimal'))) && __PACKAGE__->can('SUPER::init');
        $self->{speedBasicDecimal} = $speedBasicDecimal;
        my $angleFactory = ($java::lang::Object::jloaded{'org::allbinary::math::AngleFactory'} // java::lang::Object::jload('org::allbinary::math::AngleFactory'))->getInstance();
        $self->{basicVelocityProperties}->setVelocityWithBigDecimal($speedBasicDecimal, $angleFactory->getAt($angle), $angleFactory->getAt($otherAngle));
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
        my $x = $self->{basicVelocityProperties}->getVelocityXBasicDecimalP()->getScaled();
        my $y = $self->{basicVelocityProperties}->getVelocityYBasicDecimalP()->getScaled();
        my $z = $self->{basicVelocityProperties}->getVelocityZBasicDecimalP()->getScaled();
        $layer->moveDXYZ($x, $y, $z);
        if ($x != 0 || $y != 0 || $z != 0) {
            $layer->onViewPositionChangeEvent();
        }
}


sub stop {
    my ($self) = @_;
    return $self->SUPER::stop(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::stop');
        $self->{basicVelocityProperties}->zero();
}

use java::lang::Object ();
# lazy: use org::allbinary::game::layer::AllBinaryGameLayer ();
# lazy: use org::allbinary::game::physics::velocity::BasicVelocityProperties ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();
use org::allbinary::logic::math::BasicDecimal ();
# lazy: use org::allbinary::logic::math::vector::AxisMathVectorUtil ();
# lazy: use org::allbinary::math::AngleFactory ();
use org::allbinary::physics::movement::Movement ();

1;

