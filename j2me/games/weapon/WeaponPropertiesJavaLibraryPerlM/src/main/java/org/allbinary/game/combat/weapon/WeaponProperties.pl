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

package org::allbinary::game::combat::weapon::WeaponProperties;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::combat::weapon::SimpleWeaponProperties';

tie our $NULL_WEAPON_PROPERTIES, 'java::lang::LazyStatic', sub { 'org::allbinary::game::combat::weapon::WeaponProperties'->new(0, 0, 0, 0, ((int(0) + 32768) % 65536 - 32768)) };
our $messageSent = 0;
our $DAMAGE = "Damage: ";
our $RANGE = "Range: ";
our $RELOAD = "Reload: ";

sub _init_fields {
    my ($self) = @_;
    $self->{reloadTime} = 0 unless exists $self->{reloadTime};
    $self->{targetingTime} = 0 unless exists $self->{targetingTime};
    $self->{speed} = ($org::allbinary::logic::math::BasicDecimal::ZERO_BIGDECIMAL // java::lang::Object::jstatic('org::allbinary::logic::math::BasicDecimal', 'ZERO_BIGDECIMAL'));
    $self->{MAX} = 10240;
    $self->{ZERO} = 0;
}


sub new {
    my ($class, $reloadTime, $targetingTime, $speed, $damage, $dissipation) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        if ($speed < $self->{MAX} && $speed != 0 && !($org::allbinary::game::combat::weapon::WeaponProperties::messageSent)) {
            my $MESSAGE = "Danger Danger Danger: Speed probably to slow if using 1 degree calculations as velocity for a single axis could be below 1024: ";
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($MESSAGE)->appendlong($speed)), $self, $commonStrings->{CONSTRUCTOR});
            $org::allbinary::game::combat::weapon::WeaponProperties::messageSent = 1;
        }
        $self->setReloadTime($reloadTime);
        $self->setTargetingTime($targetingTime);
        $self->setDamage($damage);
        $self->setDissipation($dissipation);
        $self->setSpeed('org::allbinary::logic::math::BasicDecimal'->new($speed));
        if ($dissipation != $self->{ZERO}) {
            my $unscaledDamage = do { use integer; $self->{speed}->getUnscaled() * $damage };
            my $scaledDissipation = (((($dissipation * $self->{speed}->getScaledFactorValue()) & 4294967295) ^ 2147483648) - 2147483648);
            my $value = (do { use integer; $unscaledDamage / $scaledDissipation });
            $self->setRange(int((((((do { use integer; $value * 9 })) & 4294967295) ^ 2147483648) - 2147483648) / 10));
        }
    return $self;
}


sub setReloadTime {
    my ($self, $reloadTime) = @_;
    return $self->SUPER::setReloadTime(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setReloadTime');
        $self->{reloadTime} = $reloadTime;
}


sub getReloadTime {
    my ($self) = @_;
    return $self->SUPER::getReloadTime(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getReloadTime');
        return $self->{reloadTime};
}


sub setTargetingTime {
    my ($self, $targetingTime) = @_;
    return $self->SUPER::setTargetingTime(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setTargetingTime');
        $self->{targetingTime} = $targetingTime;
}


sub getTargetingTime {
    my ($self) = @_;
    return $self->SUPER::getTargetingTime(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTargetingTime');
        return $self->{targetingTime};
}


sub getSpeed {
    my ($self) = @_;
    return $self->SUPER::getSpeed(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getSpeed');
        return $self->{speed};
}


sub setSpeed {
    my ($self, $speed) = @_;
    return $self->SUPER::setSpeed(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::math::BasicDecimal'))) && __PACKAGE__->can('SUPER::setSpeed');
        $self->{speed} = $speed;
}


sub getDamageI {
    my ($self, $range) = @_;
    return $self->SUPER::getDamageI(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getDamageI');
        return (((($self->getDamage() - (((((int(((((($self->getDissipation() * $range) & 4294967295) ^ 2147483648) - 2147483648)) / $self->{speed}->getScaled())) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648);
}


sub toStringArray {
    my ($self) = @_;
    return $self->SUPER::toStringArray(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toStringArray');
        my $index = 0;
        my $stringArray = [(undef) x (3)];
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringArray->[($index++ + 0 * ($index > 2147483647 && ($index = -2147483648)))] = java::lang::Object::jstring($stringBuffer->append($org::allbinary::game::combat::weapon::WeaponProperties::DAMAGE)->appendint($self->getDamage()));
        $stringBuffer->delete(0, java::lang::Object::jstring_call($stringBuffer, 'length'));
        $stringArray->[($index++ + 0 * ($index > 2147483647 && ($index = -2147483648)))] = java::lang::Object::jstring($stringBuffer->append($org::allbinary::game::combat::weapon::WeaponProperties::RANGE)->appendint($self->getRange()));
        $stringBuffer->delete(0, java::lang::Object::jstring_call($stringBuffer, 'length'));
        $stringArray->[($index++ + 0 * ($index > 2147483647 && ($index = -2147483648)))] = java::lang::Object::jstring($stringBuffer->append($org::allbinary::game::combat::weapon::WeaponProperties::RELOAD)->appendlong($self->getReloadTime()));
        return $stringArray;
}


sub toString {
    my ($self) = @_;
    return $self->SUPER::toString(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toString');
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append($org::allbinary::game::combat::weapon::WeaponProperties::DAMAGE)->appendint($self->getDamage());
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{SPACE});
        $stringBuffer->append($org::allbinary::game::combat::weapon::WeaponProperties::RANGE)->appendint($self->getRange());
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{SPACE});
        $stringBuffer->append($org::allbinary::game::combat::weapon::WeaponProperties::RELOAD)->appendlong($self->getReloadTime());
        return java::lang::Object::jstring($stringBuffer);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::logic::communication::log::PreLogUtil ();
use org::allbinary::logic::math::BasicDecimal ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::string::CommonStrings ();
use org::allbinary::game::combat::weapon::SimpleWeaponProperties ();

1;

