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

package org::allbinary::game::physics::velocity::VelocityProperties;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::physics::velocity::BasicVelocityProperties','org::allbinary::game::physics::velocity::VelocityInterface';

tie our $NULL_VELOCITY_PROPERTIES, 'java::lang::LazyStatic', sub { 'org::allbinary::game::physics::velocity::VelocityProperties'->new(0, 0) };

sub _init_fields {
    my ($self) = @_;
    $self->{maxForwardVelocity} = 0 unless exists $self->{maxForwardVelocity};
    $self->{maxReverseVelocity} = 0 unless exists $self->{maxReverseVelocity};
}


sub new {
    my ($class, $maxForwardVelocity, $maxReverseVelocity) = @_;
    @{$java::lang::Object::jpre{$class}}{'maxForwardVelocity', 'maxReverseVelocity'} = (0, 0); my $self = $class->SUPER::new();
    _init_fields($self);
        $self->setMaxForwardVelocity($maxForwardVelocity);
        $self->setMaxReverseVelocity($maxReverseVelocity);
    return $self;
}


sub getMaxForwardVelocity {
    my ($self) = @_;
    return $self->SUPER::getMaxForwardVelocity(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getMaxForwardVelocity');
        return $self->{maxForwardVelocity};
}


sub setMaxForwardVelocity {
    my ($self, $maxForwardVelocity) = @_;
    return $self->SUPER::setMaxForwardVelocity(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setMaxForwardVelocity');
        $self->{maxForwardVelocity} = $maxForwardVelocity;
}


sub getMaxReverseVelocity {
    my ($self) = @_;
    return $self->SUPER::getMaxReverseVelocity(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getMaxReverseVelocity');
        return $self->{maxReverseVelocity};
}


sub setMaxReverseVelocity {
    my ($self, $maxReverseVelocity) = @_;
    return $self->SUPER::setMaxReverseVelocity(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setMaxReverseVelocity');
        $self->{maxReverseVelocity} = $maxReverseVelocity;
}


sub limitMaxXYForwardVelocity {
    my ($self) = @_;
    return $self->SUPER::limitMaxXYForwardVelocity(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::limitMaxXYForwardVelocity');
        $self->limitMaxXYVelocity($self->getMaxForwardVelocity());
}


sub limitMaxXYReverseVelocity {
    my ($self) = @_;
    return $self->SUPER::limitMaxXYReverseVelocity(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::limitMaxXYReverseVelocity');
        $self->limitMaxXYVelocity($self->getMaxReverseVelocity());
}


sub limitMaxYForwardVelocity {
    my ($self) = @_;
    return $self->SUPER::limitMaxYForwardVelocity(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::limitMaxYForwardVelocity');
        $self->limitMaxYVelocity($self->getMaxForwardVelocity());
}


sub limitMaxYReverseVelocity {
    my ($self) = @_;
    return $self->SUPER::limitMaxYReverseVelocity(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::limitMaxYReverseVelocity');
        $self->limitMaxYVelocity($self->getMaxReverseVelocity());
}


sub limitMaxXForwardVelocity {
    my ($self) = @_;
    return $self->SUPER::limitMaxXForwardVelocity(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::limitMaxXForwardVelocity');
        $self->limitMaxXVelocity($self->getMaxForwardVelocity());
}


sub limitMaxXReverseVelocity {
    my ($self) = @_;
    return $self->SUPER::limitMaxXReverseVelocity(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::limitMaxXReverseVelocity');
        $self->limitMaxXVelocity($self->getMaxReverseVelocity());
}


sub isOverXYMaxForwardVelocity {
    my ($self) = @_;
    return $self->SUPER::isOverXYMaxForwardVelocity(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isOverXYMaxForwardVelocity');
        return $self->isOverXYMaxVelocity($self->getMaxForwardVelocity());
}


sub isOverXYMaxReverseVelocity {
    my ($self) = @_;
    return $self->SUPER::isOverXYMaxReverseVelocity(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isOverXYMaxReverseVelocity');
        return $self->isOverXYMaxVelocity($self->getMaxReverseVelocity());
}


sub limitXYToForwardAndReverseMaxVelocity {
    my ($self) = @_;
    return $self->SUPER::limitXYToForwardAndReverseMaxVelocity(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::limitXYToForwardAndReverseMaxVelocity');
        $self->limitMaxXYForwardVelocity();
        $self->limitMaxXYReverseVelocity();
}


sub limitMaxXYVelocity {
    my ($self, $maxVelocity) = @_;
    return $self->SUPER::limitMaxXYVelocity(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::limitMaxXYVelocity');
        $self->limitMaxXVelocity($maxVelocity);
        $self->limitMaxYVelocity($maxVelocity);
}


sub limitMaxPositiveYVelocity {
    my ($self, $maxVelocity) = @_;
    return $self->SUPER::limitMaxPositiveYVelocity(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::limitMaxPositiveYVelocity');
        if ($self->{velocityYBasicDecimal}->getUnscaled() > $maxVelocity) {
            $self->{velocityYBasicDecimal}->setint($maxVelocity);
        }
}


sub limitMaxNegativeYVelocity {
    my ($self, $maxVelocity) = @_;
    return $self->SUPER::limitMaxNegativeYVelocity(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::limitMaxNegativeYVelocity');
        if ($self->{velocityYBasicDecimal}->getUnscaled() < ((((-($maxVelocity)) & 4294967295) ^ 2147483648) - 2147483648)) {
            $self->{velocityYBasicDecimal}->setint(((((-($maxVelocity)) & 4294967295) ^ 2147483648) - 2147483648));
        }
}


sub limitMaxYVelocity {
    my ($self, $maxVelocity) = @_;
    return $self->SUPER::limitMaxYVelocity(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::limitMaxYVelocity');
        $self->limitMaxPositiveYVelocity($maxVelocity);
        $self->limitMaxNegativeYVelocity($maxVelocity);
}


sub limitMaxXVelocity {
    my ($self, $maxVelocity) = @_;
    return $self->SUPER::limitMaxXVelocity(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::limitMaxXVelocity');
        if ($self->{velocityXBasicDecimal}->getUnscaled() > $maxVelocity) {
            $self->{velocityXBasicDecimal}->setint($maxVelocity);
        }
        if ($self->{velocityXBasicDecimal}->getUnscaled() < ((((-($maxVelocity)) & 4294967295) ^ 2147483648) - 2147483648)) {
            $self->{velocityXBasicDecimal}->setint(((((-($maxVelocity)) & 4294967295) ^ 2147483648) - 2147483648));
        }
}


sub isOverXYMaxVelocity {
    my ($self, $maxVelocity) = @_;
    return $self->SUPER::isOverXYMaxVelocity(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::isOverXYMaxVelocity');
        if ($self->{velocityXBasicDecimal}->getUnscaled() > $maxVelocity) {
            return 1;
        }
        if ($self->{velocityXBasicDecimal}->getUnscaled() < ((((-($maxVelocity)) & 4294967295) ^ 2147483648) - 2147483648)) {
            return 1;
        }
        if ($self->{velocityYBasicDecimal}->getUnscaled() > $maxVelocity) {
            return 1;
        }
        if ($self->{velocityYBasicDecimal}->getUnscaled() < ((((-($maxVelocity)) & 4294967295) ^ 2147483648) - 2147483648)) {
            return 1;
        }
        return 0;
}


sub setVelocityi {
    my ($self, $magnitude, $angle, $otherAngle) = @_;
    return $self->SUPER::setVelocityi(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::setVelocityi');
        $self->SUPER::setVelocityi($magnitude, $angle, $otherAngle);
        $self->limitXYToForwardAndReverseMaxVelocity();
}


sub addVelocityi {
    my ($self, $magnitude, $angle, $otherAngle) = @_;
    return $self->SUPER::addVelocityi(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::addVelocityi');
        $self->SUPER::addVelocityi($magnitude, $angle, $otherAngle);
        $self->limitXYToForwardAndReverseMaxVelocity();
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use org::allbinary::game::physics::velocity::BasicVelocityProperties ();
use org::allbinary::game::physics::velocity::VelocityInterface ();

1;

