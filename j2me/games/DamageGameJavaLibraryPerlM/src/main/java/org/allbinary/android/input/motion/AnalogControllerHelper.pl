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

package org::allbinary::android::input::motion::AnalogControllerHelper;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{reduceTimeFactor} = 0 unless exists $self->{reduceTimeFactor};
    $self->{SCALE_VALUE} = ($java::lang::Object::jloaded{'org::allbinary::android::input::motion::AnalogControllerConfigurationFactory'} // java::lang::Object::jload('org::allbinary::android::input::motion::AnalogControllerConfigurationFactory'))->getInstance()->{SCALE_VALUE};
    $self->{rightTimeElapsedHelper} = ($java::lang::Object::jloaded{'org::allbinary::time::TimeDelayHelper'} // java::lang::Object::jload('org::allbinary::time::TimeDelayHelper'))->new(0);
    $self->{leftTimeElapsedHelper} = ($java::lang::Object::jloaded{'org::allbinary::time::TimeDelayHelper'} // java::lang::Object::jload('org::allbinary::time::TimeDelayHelper'))->new(0);
    $self->{downTimeElapsedHelper} = ($java::lang::Object::jloaded{'org::allbinary::time::TimeDelayHelper'} // java::lang::Object::jload('org::allbinary::time::TimeDelayHelper'))->new(0);
    $self->{upTimeElapsedHelper} = ($java::lang::Object::jloaded{'org::allbinary::time::TimeDelayHelper'} // java::lang::Object::jload('org::allbinary::time::TimeDelayHelper'))->new(0);
}


sub new {
    my ($class, $reduceTimeFactor) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{reduceTimeFactor} = $reduceTimeFactor;
    return $self;
}


# throws Exception
sub right {
    my ($self, $collidableDestroyableDamageableLayer, $xAnalogValue) = @_;
        $self->{rightTimeElapsedHelper}->{delay} = (do { use integer; ((((($self->{SCALE_VALUE} - $xAnalogValue) & 4294967295) ^ 2147483648) - 2147483648)) >> (($self->{reduceTimeFactor}) & 31) });
        if ($self->{rightTimeElapsedHelper}->isTimeTNT()) {
            $collidableDestroyableDamageableLayer->right();
        }
}


# throws Exception
sub left {
    my ($self, $collidableDestroyableDamageableLayer, $xAnalogValue) = @_;
        $self->{leftTimeElapsedHelper}->{delay} = (do { use integer; ((((($self->{SCALE_VALUE} + $xAnalogValue) & 4294967295) ^ 2147483648) - 2147483648)) >> (($self->{reduceTimeFactor}) & 31) });
        if ($self->{leftTimeElapsedHelper}->isTimeTNT()) {
            $collidableDestroyableDamageableLayer->left();
        }
}


# throws Exception
sub up {
    my ($self, $collidableDestroyableDamageableLayer, $xAnalogValue) = @_;
        $self->{upTimeElapsedHelper}->{delay} = (do { use integer; ((((($self->{SCALE_VALUE} - $xAnalogValue) & 4294967295) ^ 2147483648) - 2147483648)) >> (($self->{reduceTimeFactor}) & 31) });
        if ($self->{upTimeElapsedHelper}->isTimeTNT()) {
            $collidableDestroyableDamageableLayer->up();
        }
}


# throws Exception
sub down {
    my ($self, $collidableDestroyableDamageableLayer, $xAnalogValue) = @_;
        $self->{downTimeElapsedHelper}->{delay} = (do { use integer; ((((($self->{SCALE_VALUE} + $xAnalogValue) & 4294967295) ^ 2147483648) - 2147483648)) >> (($self->{reduceTimeFactor}) & 31) });
        if ($self->{downTimeElapsedHelper}->isTimeTNT()) {
            $collidableDestroyableDamageableLayer->down();
        }
}

use java::lang::Object ();
# lazy: use org::allbinary::game::layer::special::CollidableDestroyableDamageableLayer ();
# lazy: use org::allbinary::time::TimeDelayHelper ();
# lazy: use org::allbinary::android::input::motion::AnalogControllerConfigurationFactory ();

1;

