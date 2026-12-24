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

package org::allbinary::game::configuration::GameSpeed;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::game::configuration::GameSpeed'->new() };

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


sub getSpeed {
    my ($self) = @_;
        my $speedGameConfiguration = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::GameConfigurationCentral'} // java::lang::Object::jload('org::allbinary::game::configuration::GameConfigurationCentral'))->getInstance()->{SPEED};
        return (((((int($speedGameConfiguration->getMaxValue() // java::lang::Object::jnpe()) - int($speedGameConfiguration->getValue() // java::lang::Object::jnpe()) + 1) & 4294967295) ^ 2147483648) - 2147483648));
}


sub getDelay {
    my ($self) = @_;
        my $speedGameConfiguration = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::GameConfigurationCentral'} // java::lang::Object::jload('org::allbinary::game::configuration::GameConfigurationCentral'))->getInstance()->{SPEED};
        return ((((19 * (((((int($speedGameConfiguration->getMaxValue() // java::lang::Object::jnpe()) - int($speedGameConfiguration->getValue() // java::lang::Object::jnpe())) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648);
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::configuration::GameSpeed::instance;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::game::configuration::GameConfigurationCentral ();

1;

