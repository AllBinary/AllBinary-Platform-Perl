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

package org::allbinary::game::input::LocalPlayerInputIdFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::game::input::LocalPlayerInputIdFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{MAX_NUMBER_OF_PLAYERS} = 6;
    $self->{MAX_FAST_DEVICEID} = 65;
    $self->{deviceIdToplayerId} = [(0) x ($self->{MAX_FAST_DEVICEID})];
    $self->{playerIdToDeviceId} = [(0) x ($self->{MAX_NUMBER_OF_PLAYERS})];
    $self->{playersInPlay} = [(0) x ($self->{MAX_NUMBER_OF_PLAYERS})];
    $self->{totalDevicesMapped} = 0;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        for (my $index = ((((scalar(@{$self->{deviceIdToplayerId}}) - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
            $self->{deviceIdToplayerId}->[$index] = -1;
        }
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::input::LocalPlayerInputIdFactory::instance;
}


sub getDeviceId {
    my ($self, $playerInputId) = @_;
        return $self->{playerIdToDeviceId}->[$playerInputId];
}


sub getPlayerForDevice {
    my ($self, $deviceId) = @_;
        my $index = 0;
        if ($deviceId < $self->{MAX_FAST_DEVICEID}) {
            my $playerInputId = $self->{deviceIdToplayerId}->[$deviceId];
            if ($playerInputId != -1) {
                return $playerInputId;
            }
        } else {
            for ($index = (((($self->{totalDevicesMapped} - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
                if ($self->{playerIdToDeviceId}->[$index] == $deviceId) {
                    return $index;
                }
            }
        }
        $index = $self->{totalDevicesMapped};
        if ($deviceId < $self->{MAX_FAST_DEVICEID}) {
            $self->{deviceIdToplayerId}->[$deviceId] = $index;
        } else {
            $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append("Added DeviceId: ")->appendint($deviceId)->append(" beyond fast Id list")), $self, "getPlayerForDevice");
        }
        $self->{playerIdToDeviceId}->[$index] = $deviceId;
        ($java::lang::Object::jloaded{'org::allbinary::game::input::analog::AnalogLocationInputFactory'} // java::lang::Object::jload('org::allbinary::game::input::analog::AnalogLocationInputFactory'))->getInstance()->addPlayer($self->{totalDevicesMapped});
        (++$self->{totalDevicesMapped} > 2147483647 && ($self->{totalDevicesMapped} = -2147483648));
        $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append("Added DeviceId: ")->appendint($deviceId)->append(" at: ")->appendint($index)->append(" Total: ")->appendint($self->{totalDevicesMapped})), $self, "getPlayerForDevice");
        return $index;
}


sub getTotalDevicesInPlay {
    my ($self) = @_;
        my $total = 0;
        for (my $index = (((($self->{totalDevicesMapped} - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
            if ($self->{playersInPlay}->[$index] == 1) {
                (++$total > 2147483647 && ($total = -2147483648));
            }
        }
        return $total;
}


sub isPlayerInPlay {
    my ($self, $playerInputId) = @_;
        return $self->{playersInPlay}->[$playerInputId];
}


sub setPlayerInPlay {
    my ($self, $playerInputId) = @_;
        $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append("Setting PlayerInPlay with playerInputId: ")->appendint($playerInputId)), $self, "setPlayerInPlay");
        $self->{playersInPlay}->[$playerInputId] = 1;
}


sub setPlayerOutOfPlay {
    my ($self, $playerInputId) = @_;
        $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append("Setting PlayerOutOfPlay with playerInputId: ")->appendint($playerInputId)), $self, "setPlayerOutOfPlay");
        $self->{playersInPlay}->[$playerInputId] = 0;
}


sub getPlayersInPlay {
    my ($self) = @_;
        return $self->{playersInPlay};
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::game::input::analog::AnalogLocationInputFactory ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();

1;

