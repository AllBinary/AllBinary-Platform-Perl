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

package org::allbinary::game::physics::velocity::BasicVelocityProperties;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::game::physics::velocity::BasicVelocityInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{velocityXBasicDecimal} = undef unless exists $self->{velocityXBasicDecimal};
    $self->{velocityYBasicDecimal} = undef unless exists $self->{velocityYBasicDecimal};
    $self->{velocityZBasicDecimal} = undef unless exists $self->{velocityZBasicDecimal};
    $self->{axisMathVectorUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::math::vector::AxisMathVectorUtil'} // java::lang::Object::jload('org::allbinary::logic::math::vector::AxisMathVectorUtil'))->getInstance();
    $self->{directionUtil} = ($java::lang::Object::jloaded{'org::allbinary::direction::DirectionUtil'} // java::lang::Object::jload('org::allbinary::direction::DirectionUtil'))->getInstance();
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{velocityXBasicDecimal} = ($java::lang::Object::jloaded{'org::allbinary::logic::math::BasicDecimal'} // java::lang::Object::jload('org::allbinary::logic::math::BasicDecimal'))->new(0);
        $self->{velocityYBasicDecimal} = ($java::lang::Object::jloaded{'org::allbinary::logic::math::BasicDecimal'} // java::lang::Object::jload('org::allbinary::logic::math::BasicDecimal'))->new(0);
        $self->{velocityZBasicDecimal} = ($java::lang::Object::jloaded{'org::allbinary::logic::math::BasicDecimal'} // java::lang::Object::jload('org::allbinary::logic::math::BasicDecimal'))->new(0);
    return $self;
}


sub zero {
    my ($self) = @_;
        $self->{velocityXBasicDecimal}->setint(0);
        $self->{velocityYBasicDecimal}->setint(0);
        $self->{velocityZBasicDecimal}->setint(0);
}


sub getVelocityXBasicDecimalP {
    my ($self) = @_;
        return $self->{velocityXBasicDecimal};
}


sub getVelocityYBasicDecimalP {
    my ($self) = @_;
        return $self->{velocityYBasicDecimal};
}


sub getVelocityZBasicDecimalP {
    my ($self) = @_;
        return $self->{velocityZBasicDecimal};
}


sub setVelocityWithBigDecimalAndDirection {
    my ($self, $magnitudeBasicDecimal, $direction, $otherDirection) = @_;
        my $angle = $self->{directionUtil}->getAngle($direction);
        my $otherAngle = $self->{directionUtil}->getAngle($otherDirection);
        $self->setVelocityWithBigDecimal($magnitudeBasicDecimal, $angle, $otherAngle);
}


sub setVelocityWithDirection {
    my ($self, $magnitude, $direction, $otherDirection) = @_;
        my $angle = $self->{directionUtil}->getAngle($direction);
        my $otherAngle = $self->{directionUtil}->getAngle($otherDirection);
        $self->setVelocity($magnitude, $angle, $otherAngle);
}


sub addVelocityWithBigDecimalAndDirection {
    my ($self, $magnitudeBasicDecimal, $direction, $otherDirection) = @_;
        my $angle = $self->{directionUtil}->getAngle($direction);
        my $otherAngle = $self->{directionUtil}->getAngle($otherDirection);
        $self->addVelocityWithBigDecimal($magnitudeBasicDecimal, $angle, $otherAngle);
}


sub addVelocityWithDirection {
    my ($self, $magnitude, $direction, $otherDirection) = @_;
        my $angle = $self->{directionUtil}->getAngle($direction);
        my $otherAngle = $self->{directionUtil}->getAngle($otherDirection);
        $self->addVelocity($magnitude, $angle, $otherAngle);
}


sub setVelocityWithBigDecimal {
    my ($self, $magnitudeBasicDecimal, $angle, $otherAngle) = @_;
        my $magnitude = $magnitudeBasicDecimal->getUnscaled();
        $self->setVelocity($magnitude, $angle, $otherAngle);
}


sub addVelocityWithBigDecimal {
    my ($self, $magnitudeBasicDecimal, $angle, $otherAngle) = @_;
        my $magnitude = $magnitudeBasicDecimal->getUnscaled();
        $self->addVelocity($magnitude, $angle, $otherAngle);
}


sub setVelocity {
    my ($self, $magnitude, $angle, $otherAngle) = @_;
        $self->setVelocityi($magnitude, $angle->getValue(), $otherAngle->getValue());
}


sub addVelocity {
    my ($self, $magnitude, $angle, $otherAngle) = @_;
        $self->addVelocityi($magnitude, $angle->getValue(), $otherAngle->getValue());
}


sub setVelocityi {
    my ($self, $magnitude, $angle, $otherAngle) = @_;
        my $xVector = (do { use integer; $self->{axisMathVectorUtil}->calculateX($magnitude, $angle) / $self->{velocityXBasicDecimal}->getScaledFactorValue() });
        my $yVector = (do { use integer; $self->{axisMathVectorUtil}->calculateY($magnitude, $angle) / $self->{velocityYBasicDecimal}->getScaledFactorValue() });
        my $zVector = (do { use integer; $self->{axisMathVectorUtil}->calculateZ($magnitude, $otherAngle) / $self->{velocityZBasicDecimal}->getScaledFactorValue() });
        $self->{velocityXBasicDecimal}->setlong($xVector);
        $self->{velocityYBasicDecimal}->setlong($yVector);
        $self->{velocityZBasicDecimal}->setlong($zVector);
}


sub addVelocityi {
    my ($self, $magnitude, $angle, $otherAngle) = @_;
        my $xVector = (do { use integer; $self->{axisMathVectorUtil}->calculateX($magnitude, $angle) / $self->{velocityXBasicDecimal}->getScaledFactorValue() });
        my $yVector = (do { use integer; $self->{axisMathVectorUtil}->calculateY($magnitude, $angle) / $self->{velocityYBasicDecimal}->getScaledFactorValue() });
        my $zVector = (do { use integer; $self->{axisMathVectorUtil}->calculateZ($magnitude, $otherAngle) / $self->{velocityZBasicDecimal}->getScaledFactorValue() });
        $self->{velocityXBasicDecimal}->addlong($xVector);
        $self->{velocityYBasicDecimal}->addlong($yVector);
        $self->{velocityZBasicDecimal}->addlong($zVector);
}


sub toString {
    my ($self) = @_;
        my $commonSeps = ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance();
        my $positionStrings = ($java::lang::Object::jloaded{'org::allbinary::math::PositionStrings'} // java::lang::Object::jload('org::allbinary::math::PositionStrings'))->getInstance();
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        my $stringUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance();
        $stringBuffer->append("Velocity ");
        $stringBuffer->append($positionStrings->{X_LABEL});
        $stringBuffer->append($stringUtil->toString($self->{velocityXBasicDecimal}));
        $stringBuffer->append($commonSeps->{SPACE});
        $stringBuffer->append($positionStrings->{Y_LABEL});
        $stringBuffer->append($stringUtil->toString($self->{velocityYBasicDecimal}));
        $stringBuffer->append($commonSeps->{SPACE});
        $stringBuffer->append($positionStrings->{Z_LABEL});
        $stringBuffer->append($stringUtil->toString($self->{velocityZBasicDecimal}));
        return java::lang::Object::jstring($stringBuffer);
}

use java::lang::Object ();
# lazy: use org::allbinary::direction::Direction ();
# lazy: use org::allbinary::direction::DirectionUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::math::BasicDecimal ();
# lazy: use org::allbinary::logic::math::vector::AxisMathVectorUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::math::Angle ();
# lazy: use org::allbinary::math::PositionStrings ();
# lazy: use org::allbinary::string::CommonSeps ();
use org::allbinary::game::physics::velocity::BasicVelocityInterface ();

1;

