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

package org::allbinary::game::configuration::GameConfigurationCentral;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $SINGLETON, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT} };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{SCALE} = undef unless exists $self->{SCALE};
    $self->{ORIENTATION} = undef unless exists $self->{ORIENTATION};
    $self->{SENSOR_UPDATE_RATE} = undef unless exists $self->{SENSOR_UPDATE_RATE};
    $self->{VIBRATION} = undef unless exists $self->{VIBRATION};
    $self->{CHALLENGE_LEVEL} = undef unless exists $self->{CHALLENGE_LEVEL};
    $self->{COLLIDE_DAMAGE} = undef unless exists $self->{COLLIDE_DAMAGE};
    $self->{DURABILITY_CHALLENGE_LEVEL} = undef unless exists $self->{DURABILITY_CHALLENGE_LEVEL};
    $self->{SPEED_CHALLENGE_LEVEL} = undef unless exists $self->{SPEED_CHALLENGE_LEVEL};
    $self->{ATTACK_CHALLENGE_LEVEL} = undef unless exists $self->{ATTACK_CHALLENGE_LEVEL};
    $self->{CONTROL_LEVEL} = undef unless exists $self->{CONTROL_LEVEL};
    $self->{PLAYER_INPUT_WAIT} = undef unless exists $self->{PLAYER_INPUT_WAIT};
    $self->{SPEED} = undef unless exists $self->{SPEED};
    $self->{SOUND_VOLUME} = undef unless exists $self->{SOUND_VOLUME};
    $self->{MAX_GAME_OBJECTS} = undef unless exists $self->{MAX_GAME_OBJECTS};
    $self->{MAX_LAYERS} = undef unless exists $self->{MAX_LAYERS};
    $self->{gameControlFidelity} = 36;
}


sub getInstance {
    my ($class) = @_;
        if (java::lang::Object::jsame($org::allbinary::game::configuration::GameConfigurationCentral::SINGLETON, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT})
            ) {
            $org::allbinary::game::configuration::GameConfigurationCentral::SINGLETON = 'org::allbinary::game::configuration::GameConfigurationCentral'->new();
        }
        return $org::allbinary::game::configuration::GameConfigurationCentral::SINGLETON;
}


sub new {
    my ($class) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
        my $smallIntegerSingletonFactory = ($java::lang::Object::jloaded{'org::allbinary::logic::math::SmallIntegerSingletonFactory'} // java::lang::Object::jload('org::allbinary::logic::math::SmallIntegerSingletonFactory'))->getInstance();
        $self->{SCALE} = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::GameConfiguration'} // java::lang::Object::jload('org::allbinary::game::configuration::GameConfiguration'))->new("Scale", $smallIntegerSingletonFactory->getAt(2), $smallIntegerSingletonFactory->getAt(2), $smallIntegerSingletonFactory->getAt(3));
        $self->{ORIENTATION} = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::GameConfiguration'} // java::lang::Object::jload('org::allbinary::game::configuration::GameConfiguration'))->new("Orientation", $smallIntegerSingletonFactory->getAt(0), $smallIntegerSingletonFactory->getAt(0), $smallIntegerSingletonFactory->getAt(8));
        $self->{SENSOR_UPDATE_RATE} = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::GameConfiguration'} // java::lang::Object::jload('org::allbinary::game::configuration::GameConfiguration'))->new("Sensor Update Rate", $smallIntegerSingletonFactory->getAt(0), $smallIntegerSingletonFactory->getAt(0), $smallIntegerSingletonFactory->getAt(3));
        $self->{VIBRATION} = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::GameConfiguration'} // java::lang::Object::jload('org::allbinary::game::configuration::GameConfiguration'))->new("Vibration", $smallIntegerSingletonFactory->getAt(0), $smallIntegerSingletonFactory->getAt(0), $smallIntegerSingletonFactory->getAt(3));
        $self->{CHALLENGE_LEVEL} = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::GameConfiguration'} // java::lang::Object::jload('org::allbinary::game::configuration::GameConfiguration'))->new("Global Challenge Level", $smallIntegerSingletonFactory->getAt(3), $smallIntegerSingletonFactory->getAt(1), $smallIntegerSingletonFactory->getAt(10));
        $self->{COLLIDE_DAMAGE} = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::GameConfiguration'} // java::lang::Object::jload('org::allbinary::game::configuration::GameConfiguration'))->new("Collide Damage Challenge Level", $smallIntegerSingletonFactory->getAt(3), $smallIntegerSingletonFactory->getAt(1), $smallIntegerSingletonFactory->getAt(10));
        $self->{DURABILITY_CHALLENGE_LEVEL} = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::GameConfiguration'} // java::lang::Object::jload('org::allbinary::game::configuration::GameConfiguration'))->new("Enemy Durability Challenge Level", $smallIntegerSingletonFactory->getAt(3), $smallIntegerSingletonFactory->getAt(1), $smallIntegerSingletonFactory->getAt(10));
        $self->{SPEED_CHALLENGE_LEVEL} = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::GameConfiguration'} // java::lang::Object::jload('org::allbinary::game::configuration::GameConfiguration'))->new("Enemy Speed Challenge Level", $smallIntegerSingletonFactory->getAt(3), $smallIntegerSingletonFactory->getAt(1), $smallIntegerSingletonFactory->getAt(10));
        $self->{ATTACK_CHALLENGE_LEVEL} = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::GameConfiguration'} // java::lang::Object::jload('org::allbinary::game::configuration::GameConfiguration'))->new("Enemy Attack Challenge Level", $smallIntegerSingletonFactory->getAt(3), $smallIntegerSingletonFactory->getAt(1), $smallIntegerSingletonFactory->getAt(10));
        $self->{CONTROL_LEVEL} = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::GameConfiguration'} // java::lang::Object::jload('org::allbinary::game::configuration::GameConfiguration'))->new("Control Fidelity", $smallIntegerSingletonFactory->getAt(5), $smallIntegerSingletonFactory->getAt(1), $smallIntegerSingletonFactory->getAt(10));
        $self->{PLAYER_INPUT_WAIT} = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::GameConfiguration'} // java::lang::Object::jload('org::allbinary::game::configuration::GameConfiguration'))->new("Input Wait", $smallIntegerSingletonFactory->getAt(5), $smallIntegerSingletonFactory->getAt(1), $smallIntegerSingletonFactory->getAt(10));
        $self->{SPEED} = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::GameConfiguration'} // java::lang::Object::jload('org::allbinary::game::configuration::GameConfiguration'))->new("Game Speed (Device Specific)", $smallIntegerSingletonFactory->getAt(5), $smallIntegerSingletonFactory->getAt(1), $smallIntegerSingletonFactory->getAt(10));
        $self->{SOUND_VOLUME} = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::GameConfiguration'} // java::lang::Object::jload('org::allbinary::game::configuration::GameConfiguration'))->new("Sound Volume", $smallIntegerSingletonFactory->getAt(6), $smallIntegerSingletonFactory->getAt(0), $smallIntegerSingletonFactory->getAt(10));
        $self->{MAX_GAME_OBJECTS} = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::GameConfiguration'} // java::lang::Object::jload('org::allbinary::game::configuration::GameConfiguration'))->new("Max Game Objects", $smallIntegerSingletonFactory->getAt(20), $smallIntegerSingletonFactory->getAt(1), $smallIntegerSingletonFactory->getAt(50));
        $self->{MAX_LAYERS} = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::GameConfiguration'} // java::lang::Object::jload('org::allbinary::game::configuration::GameConfiguration'))->new("Max Layers", $smallIntegerSingletonFactory->getAt(20), $smallIntegerSingletonFactory->getAt(1), $smallIntegerSingletonFactory->getAt(50));
    return $self;
}


sub load {
    my ($self, $abeClientInformation) = @_;
        my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
        try {
            my $smallIntegerSingletonFactory = ($java::lang::Object::jloaded{'org::allbinary::logic::math::SmallIntegerSingletonFactory'} // java::lang::Object::jload('org::allbinary::logic::math::SmallIntegerSingletonFactory'))->getInstance();
            my $keyValuePersistance = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::persistance::GameConfigurationPersistanceSingleton'} // java::lang::Object::jload('org::allbinary::game::configuration::persistance::GameConfigurationPersistanceSingleton'))->getInstance();
            $keyValuePersistance->clear();
            $keyValuePersistance->loadAll($abeClientInformation);
            my $list = $keyValuePersistance->getIds();
            if ($list->size() > 0) {
                my $hashtable = $keyValuePersistance->get(0);
                my $anyType = $self->{SCALE}->getName();
                my $value = $hashtable->get($anyType);
                $self->{SCALE}->setValue($smallIntegerSingletonFactory->getAt(int(("" . ($value)) // java::lang::Object::jnpe())));
            } else {
                $self->{logUtil}->putF("No Game Configuration To Load", $self, $commonStrings->{LOAD});
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($commonStrings->{EXCEPTION}, $self, $commonStrings->{LOAD}, $e);
            } else { die $jexception; }}
}


sub setGameControlFidelity {
    my ($self, $gameControlFidelity) = @_;
        $self->{gameControlFidelity} = $gameControlFidelity;
}


sub getGameControlFidelity {
    my ($self) = @_;
        return $self->{gameControlFidelity};
}


sub toString {
    my ($self) = @_;
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance();
        $stringBuffer->append($commonStrings->{COMMA_SEP});
        $stringBuffer->append($self->{SCALE}->getName());
        $stringBuffer->append($commonStrings->{EQUALS});
        $stringBuffer->appendint(int(int($self->{SCALE}->getValue() // java::lang::Object::jnpe())));
        $stringBuffer->append($commonStrings->{COMMA_SEP});
        $stringBuffer->append($self->{ORIENTATION}->getName());
        $stringBuffer->append($commonStrings->{EQUALS});
        $stringBuffer->appendint(int(int($self->{ORIENTATION}->getValue() // java::lang::Object::jnpe())));
        $stringBuffer->append($commonStrings->{COMMA_SEP});
        $stringBuffer->append($self->{SENSOR_UPDATE_RATE}->getName());
        $stringBuffer->append($commonStrings->{EQUALS});
        $stringBuffer->appendint(int(int($self->{SENSOR_UPDATE_RATE}->getValue() // java::lang::Object::jnpe())));
        $stringBuffer->append($commonStrings->{COMMA_SEP});
        $stringBuffer->append($self->{VIBRATION}->getName());
        $stringBuffer->append($commonStrings->{EQUALS});
        $stringBuffer->appendint(int(int($self->{VIBRATION}->getValue() // java::lang::Object::jnpe())));
        $stringBuffer->append($commonStrings->{COMMA_SEP});
        $stringBuffer->append($self->{CHALLENGE_LEVEL}->getName());
        $stringBuffer->append($commonStrings->{EQUALS});
        $stringBuffer->appendint(int(int($self->{CHALLENGE_LEVEL}->getValue() // java::lang::Object::jnpe())));
        $stringBuffer->append($commonStrings->{COMMA_SEP});
        $stringBuffer->append($self->{COLLIDE_DAMAGE}->getName());
        $stringBuffer->append($commonStrings->{EQUALS});
        $stringBuffer->appendint(int(int($self->{COLLIDE_DAMAGE}->getValue() // java::lang::Object::jnpe())));
        $stringBuffer->append($commonStrings->{COMMA_SEP});
        $stringBuffer->append($self->{DURABILITY_CHALLENGE_LEVEL}->getName());
        $stringBuffer->append($commonStrings->{EQUALS});
        $stringBuffer->appendint(int(int($self->{DURABILITY_CHALLENGE_LEVEL}->getValue() // java::lang::Object::jnpe())));
        $stringBuffer->append($commonStrings->{COMMA_SEP});
        $stringBuffer->append($self->{SPEED_CHALLENGE_LEVEL}->getName());
        $stringBuffer->append($commonStrings->{EQUALS});
        $stringBuffer->appendint(int(int($self->{SPEED_CHALLENGE_LEVEL}->getValue() // java::lang::Object::jnpe())));
        $stringBuffer->append($commonStrings->{COMMA_SEP});
        $stringBuffer->append($self->{ATTACK_CHALLENGE_LEVEL}->getName());
        $stringBuffer->append($commonStrings->{EQUALS});
        $stringBuffer->appendint(int(int($self->{ATTACK_CHALLENGE_LEVEL}->getValue() // java::lang::Object::jnpe())));
        $stringBuffer->append($commonStrings->{COMMA_SEP});
        $stringBuffer->append($self->{CONTROL_LEVEL}->getName());
        $stringBuffer->append($commonStrings->{EQUALS});
        $stringBuffer->appendint(int(int($self->{CONTROL_LEVEL}->getValue() // java::lang::Object::jnpe())));
        $stringBuffer->append($commonStrings->{COMMA_SEP});
        $stringBuffer->append($self->{SPEED}->getName());
        $stringBuffer->append($commonStrings->{EQUALS});
        $stringBuffer->appendint(int(int($self->{SPEED}->getValue() // java::lang::Object::jnpe())));
        $stringBuffer->append($commonStrings->{COMMA_SEP});
        $stringBuffer->append($self->{MAX_GAME_OBJECTS}->getName());
        $stringBuffer->append($commonStrings->{EQUALS});
        $stringBuffer->appendint(int(int($self->{MAX_GAME_OBJECTS}->getValue() // java::lang::Object::jnpe())));
        $stringBuffer->append($commonStrings->{COMMA_SEP});
        $stringBuffer->append($self->{MAX_LAYERS}->getName());
        $stringBuffer->append($commonStrings->{EQUALS});
        $stringBuffer->appendint(int(int($self->{MAX_LAYERS}->getValue() // java::lang::Object::jnpe())));
        return java::lang::Object::jstring($stringBuffer);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::game::configuration::persistance::GameConfigurationPersistanceSingleton ();
# lazy: use org::allbinary::game::configuration::persistance::KeyValuePersistance ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::math::SmallIntegerSingletonFactory ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::util::ABHashtable ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::game::configuration::GameConfiguration ();

1;

