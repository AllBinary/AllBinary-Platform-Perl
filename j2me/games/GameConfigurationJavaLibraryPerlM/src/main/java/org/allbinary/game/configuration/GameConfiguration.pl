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

package org::allbinary::game::configuration::GameConfiguration;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $MIN_VALUE, 'java::lang::LazyStatic', sub { (-2147483648) };

sub _init_fields {
    my ($self) = @_;
    $self->{name} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
    $self->{defaultValue} = ($java::lang::Object::jloaded{'org::allbinary::logic::math::SmallIntegerSingletonFactory'} // java::lang::Object::jload('org::allbinary::logic::math::SmallIntegerSingletonFactory'))->getInstance()->getAt(0);
    $self->{value} = $org::allbinary::game::configuration::GameConfiguration::MIN_VALUE;
    $self->{minValue} = $self->{defaultValue};
    $self->{maxValue} = $self->{defaultValue};
    $self->{modifiable} = ($java::lang::Object::jloaded{'org::allbinary::logic::java::bool::BooleanFactory'} // java::lang::Object::jload('org::allbinary::logic::java::bool::BooleanFactory'))->getInstance()->{TRUE};
}


sub new {
    my ($class, $name, $defaultValue, $minValue, $maxValue) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->setName($name);
        $self->setDefaultValue($defaultValue);
        $self->{value} = $self->getDefaultValue();
        $self->setMinValue($minValue);
        $self->setMaxValue($maxValue);
        ($java::lang::Object::jloaded{'org::allbinary::game::configuration::GameConfigurationSingleton'} // java::lang::Object::jload('org::allbinary::game::configuration::GameConfigurationSingleton'))->getInstance()->getHashtable()->put($self->getName(), $self);
    return $self;
}


# throws Exception
sub setValue {
    my ($self, $value) = @_;
        if ($self->{value} != $value) {
            my $oldValue = $self->{value};
            $self->{value} = $value;
            ($java::lang::Object::jloaded{'org::allbinary::game::configuration::event::GameFeatureEventHandler'} // java::lang::Object::jload('org::allbinary::game::configuration::event::GameFeatureEventHandler'))->getInstance()->fireEvent(($java::lang::Object::jloaded{'org::allbinary::game::configuration::event::GameFeatureEvent'} // java::lang::Object::jload('org::allbinary::game::configuration::event::GameFeatureEvent'))->new($self, java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($self->{name})->append(" value: from: ")->appendint(int($oldValue // java::lang::Object::jnpe()))->append(" to ")->appendint(int($self->{value} // java::lang::Object::jnpe())))));
        }
}


sub getValue {
    my ($self) = @_;
        return $self->{value};
}


sub setMaxValue {
    my ($self, $maxValue) = @_;
        $self->{maxValue} = $maxValue;
}


sub getMaxValue {
    my ($self) = @_;
        return $self->{maxValue};
}


sub setMinValue {
    my ($self, $minValue) = @_;
        $self->{minValue} = $minValue;
}


sub getMinValue {
    my ($self) = @_;
        return $self->{minValue};
}


sub setName {
    my ($self, $name) = @_;
        $self->{name} = $name;
}


sub getName {
    my ($self) = @_;
        return $self->{name};
}


sub setDefaultValue {
    my ($self, $defaultValue) = @_;
        $self->{defaultValue} = $defaultValue;
}


sub getDefaultValue {
    my ($self) = @_;
        return $self->{defaultValue};
}


# throws Exception
sub setDefault {
    my ($self) = @_;
        $self->setValue($self->getDefaultValue());
}


sub toString {
    my ($self) = @_;
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append("Name: ");
        $stringBuffer->append($self->{name});
        $stringBuffer->append(" Min: ");
        $stringBuffer->appendint(int($self->getMinValue() // java::lang::Object::jnpe()));
        $stringBuffer->append(" Max: ");
        $stringBuffer->appendint(int($self->getMaxValue() // java::lang::Object::jnpe()));
        $stringBuffer->append(" Value: ");
        $stringBuffer->appendint(int($self->getValue() // java::lang::Object::jnpe()));
        $stringBuffer->append(" Default: ");
        $stringBuffer->appendint(int($self->getDefaultValue() // java::lang::Object::jnpe()));
        $stringBuffer->append(" Modifiable: ");
        $stringBuffer->appendboolean(($self->isModifiable() // java::lang::Object::jnpe()));
        return java::lang::Object::jstring($stringBuffer);
}


sub setModifiable {
    my ($self, $modifiable) = @_;
        $self->{modifiable} = $modifiable;
}


sub isModifiable {
    my ($self) = @_;
        return $self->{modifiable};
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::game::configuration::event::GameFeatureEvent ();
# lazy: use org::allbinary::game::configuration::event::GameFeatureEventHandler ();
# lazy: use org::allbinary::logic::java::bool::BooleanFactory ();
# lazy: use org::allbinary::logic::math::SmallIntegerSingletonFactory ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::game::configuration::GameConfigurationSingleton ();

1;

