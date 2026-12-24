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

package org::allbinary::android::input::motion::AnalogControllerConfigurationFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::android::input::motion::AnalogControllerConfigurationFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{SCALE_FACTOR} = ($java::lang::Object::jloaded{'org::allbinary::logic::math::ScaleFactorFactory'} // java::lang::Object::jload('org::allbinary::logic::math::ScaleFactorFactory'))->getInstance()->{DEFAULT_SCALE_FACTOR};
    $self->{SCALE_VALUE} = ($java::lang::Object::jloaded{'org::allbinary::logic::math::ScaleFactorFactory'} // java::lang::Object::jload('org::allbinary::logic::math::ScaleFactorFactory'))->getInstance()->{DEFAULT_SCALE_VALUE};
    $self->{available} = 0 unless exists $self->{available};
    $self->{analogControllerConfigurationEvent} = ($java::lang::Object::jloaded{'org::allbinary::android::input::motion::event::AnalogControllerConfigurationEvent'} // java::lang::Object::jload('org::allbinary::android::input::motion::event::AnalogControllerConfigurationEvent'))->new($self);
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::android::input::motion::AnalogControllerConfigurationFactory::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub isAvailable {
    my ($self) = @_;
        return $self->{available};
}


# throws Exception
sub setAvailable {
    my ($self, $available) = @_;
        $self->{available} = $available;
        ($java::lang::Object::jloaded{'org::allbinary::android::input::motion::event::AnalogControllerConfigurationEventHandler'} // java::lang::Object::jload('org::allbinary::android::input::motion::event::AnalogControllerConfigurationEventHandler'))->getInstance()->fireEvent($self->{analogControllerConfigurationEvent});
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::android::input::motion::event::AnalogControllerConfigurationEvent ();
# lazy: use org::allbinary::android::input::motion::event::AnalogControllerConfigurationEventHandler ();
# lazy: use org::allbinary::logic::math::ScaleFactorFactory ();

1;

