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

package org::allbinary::game::configuration::GameConfigurationUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use Scalar::Util ();
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::game::configuration::GameConfigurationUtil'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{GAUGE_UPDATE} = "Gauge Update: ";
    $self->{FROM} = " from: ";
    $self->{TO} = " to: ";
    $self->{COMPETITION_VALUE} = 1;
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::configuration::GameConfigurationUtil::instance;
}


# throws Exception
sub change {
    my ($self, $gameOptionsForm, $gauge) = @_;
        $self->update($gauge);
        my $gameConfigurationSingleton = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::GameConfigurationSingleton'} // java::lang::Object::jload('org::allbinary::game::configuration::GameConfigurationSingleton'))->getInstance();
        my $gameConfiguration = $gameConfigurationSingleton->getInstanceByName($gauge->getLabel());
        $self->updateChallange($gameOptionsForm, $gameConfiguration);
}


# throws Exception
sub update {
    my ($self, $gauge) = @_;
        my $gameConfigurationSingleton = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::GameConfigurationSingleton'} // java::lang::Object::jload('org::allbinary::game::configuration::GameConfigurationSingleton'))->getInstance();
        my $gameConfiguration = $gameConfigurationSingleton->getInstanceByName($gauge->getLabel());
        my $smallIntegerSingletonFactory = ($java::lang::Object::jloaded{'org::allbinary::logic::math::SmallIntegerSingletonFactory'} // java::lang::Object::jload('org::allbinary::logic::math::SmallIntegerSingletonFactory'))->getInstance();
        my $value = $smallIntegerSingletonFactory->getAt((((($gauge->getValue() + int($gameConfiguration->getMinValue() // java::lang::Object::jnpe())) & 4294967295) ^ 2147483648) - 2147483648));
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append($self->{GAUGE_UPDATE});
        $stringBuffer->append($gameConfiguration->getName());
        $stringBuffer->append($self->{FROM});
        $stringBuffer->appendint(int($gameConfiguration->getValue() // java::lang::Object::jnpe()));
        $stringBuffer->append($self->{TO});
        $stringBuffer->appendint(int($value // java::lang::Object::jnpe()));
        $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, $self->{commonStrings}->{UPDATE});
        $gameConfiguration->setValue($value);
}


# throws Exception
sub setDefault {
    my ($self, $gauge) = @_;
        my $gameConfigurationSingleton = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::GameConfigurationSingleton'} // java::lang::Object::jload('org::allbinary::game::configuration::GameConfigurationSingleton'))->getInstance();
        my $gameConfiguration = $gameConfigurationSingleton->getInstanceByName($gauge->getLabel());
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append("Gauge Default: ");
        $stringBuffer->append($gameConfiguration->getName());
        $stringBuffer->append($self->{TO});
        $stringBuffer->appendint(int($gameConfiguration->getDefaultValue() // java::lang::Object::jnpe()));
        $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "setDefault");
        $gauge->setValue(((((int($gameConfiguration->getDefaultValue() // java::lang::Object::jnpe()) - int($gameConfiguration->getMinValue() // java::lang::Object::jnpe())) & 4294967295) ^ 2147483648) - 2147483648));
        $gameConfiguration->setValue($gameConfiguration->getDefaultValue());
}


# throws Exception
sub updateChallange {
    my ($self, $gameOptionsForm, $gameConfiguration) = @_;
        my $gameConfigurationSingleton = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::GameConfigurationSingleton'} // java::lang::Object::jload('org::allbinary::game::configuration::GameConfigurationSingleton'))->getInstance();
        my $gameConfigurationCentral = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::GameConfigurationCentral'} // java::lang::Object::jload('org::allbinary::game::configuration::GameConfigurationCentral'))->getInstance();
        if (java::lang::Object::jsame($gameConfiguration, $gameConfigurationCentral->{CHALLENGE_LEVEL})
            ) {
            $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, "updateChallange");
            $gameConfigurationCentral->{COLLIDE_DAMAGE}->setValue($gameConfiguration->getValue());
            $gameConfigurationCentral->{ATTACK_CHALLENGE_LEVEL}->setValue($gameConfiguration->getValue());
            $gameConfigurationCentral->{DURABILITY_CHALLENGE_LEVEL}->setValue($gameConfiguration->getValue());
            $gameConfigurationCentral->{SPEED_CHALLENGE_LEVEL}->setValue($gameConfiguration->getValue());
            my $size = $gameOptionsForm->size();
            for (my $index = 0; $index < $size; $index++) {
                my $item = $gameOptionsForm->get($index);
                if ((Scalar::Util::blessed($item) && $item->isa('org::allbinary::game::configuration::GameConfigurationGauge'))) {
                    my $gauge = $item;
                    my $name = $item->getLabel();
                    my $nextGameConfiguration = $gameConfigurationSingleton->getInstanceByName($name);
                    if (java::lang::Object::jsame($nextGameConfiguration, $gameConfigurationCentral->{COLLIDE_DAMAGE})
            ) {
                        $gauge->setValue(((((int($gameConfigurationCentral->{COLLIDE_DAMAGE}->getValue() // java::lang::Object::jnpe()) - int($gameConfiguration->getMinValue() // java::lang::Object::jnpe())) & 4294967295) ^ 2147483648) - 2147483648));
                    } elsif (java::lang::Object::jsame($nextGameConfiguration, $gameConfigurationCentral->{DURABILITY_CHALLENGE_LEVEL})
            ) {
                        $gauge->setValue(((((int($gameConfigurationCentral->{DURABILITY_CHALLENGE_LEVEL}->getValue() // java::lang::Object::jnpe()) - int($gameConfiguration->getMinValue() // java::lang::Object::jnpe())) & 4294967295) ^ 2147483648) - 2147483648));
                    } elsif (java::lang::Object::jsame($nextGameConfiguration, $gameConfigurationCentral->{ATTACK_CHALLENGE_LEVEL})
            ) {
                        $gauge->setValue(((((int($gameConfigurationCentral->{ATTACK_CHALLENGE_LEVEL}->getValue() // java::lang::Object::jnpe()) - int($gameConfiguration->getMinValue() // java::lang::Object::jnpe())) & 4294967295) ^ 2147483648) - 2147483648));
                    } elsif (java::lang::Object::jsame($nextGameConfiguration, $gameConfigurationCentral->{SPEED_CHALLENGE_LEVEL})
            ) {
                        $gauge->setValue(((((int($gameConfigurationCentral->{SPEED_CHALLENGE_LEVEL}->getValue() // java::lang::Object::jnpe()) - int($gameConfiguration->getMinValue() // java::lang::Object::jnpe())) & 4294967295) ^ 2147483648) - 2147483648));
                    }
                }
            }
        }
}


sub updateCompetitionValue {
    my ($self) = @_;
        $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, "updateCompetitionValue");
        my $gameConfigurationCentral = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::GameConfigurationCentral'} // java::lang::Object::jload('org::allbinary::game::configuration::GameConfigurationCentral'))->getInstance();
        $self->{COMPETITION_VALUE} = ((((int($gameConfigurationCentral->{COLLIDE_DAMAGE}->getValue() // java::lang::Object::jnpe()) + int($gameConfigurationCentral->{ATTACK_CHALLENGE_LEVEL}->getValue() // java::lang::Object::jnpe()) + int($gameConfigurationCentral->{DURABILITY_CHALLENGE_LEVEL}->getValue() // java::lang::Object::jnpe()) + int($gameConfigurationCentral->{SPEED_CHALLENGE_LEVEL}->getValue() // java::lang::Object::jnpe())) & 4294967295) ^ 2147483648) - 2147483648);
        $self->{COMPETITION_VALUE} = (do { use integer; $self->{COMPETITION_VALUE} >> 2 });
}


sub getCompetitionValue {
    my ($self) = @_;
        return $self->{COMPETITION_VALUE};
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Item ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::math::SmallIntegerSingletonFactory ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::game::configuration::GameConfigurationSingleton ();
# lazy: use org::allbinary::game::configuration::GameConfigurationCentral ();

1;

