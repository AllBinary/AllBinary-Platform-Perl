# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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

package org::allbinary::media::graphics::geography::map::topview::BasicTopViewGeographicMapCellTypeFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::media::graphics::geography::map::GeographicMapCellTypeFactory';


sub _init_fields {
    my ($self) = @_;
    $self->{BLOCK_CELL_TYPE} = undef unless exists $self->{BLOCK_CELL_TYPE};
    $self->{OFF_MAP_CELL_TYPE} = undef unless exists $self->{OFF_MAP_CELL_TYPE};
    $self->{FLOOR_CELL_TYPE} = undef unless exists $self->{FLOOR_CELL_TYPE};
    $self->{DOOR_CELL_TYPE} = undef unless exists $self->{DOOR_CELL_TYPE};
    $self->{STAIRS_UP_CELL_TYPE} = undef unless exists $self->{STAIRS_UP_CELL_TYPE};
    $self->{STAIRS_DOWN_CELL_TYPE} = undef unless exists $self->{STAIRS_DOWN_CELL_TYPE};
    $self->{OTHER_CELL_TYPE} = undef unless exists $self->{OTHER_CELL_TYPE};
    $self->{maxTileId} = 0 unless exists $self->{maxTileId};
}


sub new {
    my ($class, $tileTypeToTileIdsMap, $maxTileId) = @_;
    @{$java::lang::Object::jpre{$class}}{'maxTileId'} = (0); my $self = $class->SUPER::new();
    _init_fields($self);
        my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
        $self->{logUtil}->putF($commonStrings->{START}, $self, $commonStrings->{CONSTRUCTOR});
        $self->{maxTileId} = $maxTileId;
        my $basicTopViewGeographicMapStrings = ($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::map::topview::BasicTopViewGeographicMapStrings'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::map::topview::BasicTopViewGeographicMapStrings'))->getInstance();
        my $geographicMapCellTypeFactory = 'org::allbinary::media::graphics::geography::map::GeographicMapCellTypeFactory'->getInstance();
        my $geographicMapCellTypeArray = $geographicMapCellTypeFactory->getGeographicMapCellTypeArray();
        my $type = 0;
        if (!defined($geographicMapCellTypeArray->[$type])) {
            ($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMapCellType'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMapCellType'))->new(($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance()->{UNKNOWN}, $type, 999, 0);
        } else {
        }
        my $BLOCK_CELL_TYPE = ($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::map::topview::BasicTopViewGeographicMapCellType'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::map::topview::BasicTopViewGeographicMapCellType'))->createType($basicTopViewGeographicMapStrings->{DEFAULT}, 1, 1);
        my $OFF_MAP_CELL_TYPE = $BLOCK_CELL_TYPE;
        my $FLOOR_CELL_TYPE = $BLOCK_CELL_TYPE;
        my $DOOR_CELL_TYPE = $BLOCK_CELL_TYPE;
        my $STAIRS_UP_CELL_TYPE = $BLOCK_CELL_TYPE;
        my $STAIRS_DOWN_CELL_TYPE = $BLOCK_CELL_TYPE;
        my $OTHER_CELL_TYPE = $BLOCK_CELL_TYPE;
        my $keyArray = ($java::lang::Object::jloaded{'org::allbinary::util::HashtableUtil'} // java::lang::Object::jload('org::allbinary::util::HashtableUtil'))->getInstance()->getKeysAsArray($tileTypeToTileIdsMap);
        my $size = scalar(@{$keyArray});
        my $idsWithTypeList = undef;
        my $key = undef;
        my $basicPlatormGeographicMapCellType = undef;
        for (my $index = 0; $index < $size; $index++) {
            $key = $keyArray->[$index];
            $idsWithTypeList = $tileTypeToTileIdsMap->get($key);
            if (($key eq ($basicTopViewGeographicMapStrings->{WALL} // "\x{110000}"))) {
                $basicPlatormGeographicMapCellType = ($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::map::topview::BasicTopViewGeographicMapCellType'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::map::topview::BasicTopViewGeographicMapCellType'))->new($basicTopViewGeographicMapStrings->{WALL}, $idsWithTypeList, 1000);
                $BLOCK_CELL_TYPE = $basicPlatormGeographicMapCellType;
            } elsif (($key eq ($basicTopViewGeographicMapStrings->{OFF_MAP} // "\x{110000}"))) {
                $basicPlatormGeographicMapCellType = ($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::map::topview::BasicTopViewGeographicMapCellType'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::map::topview::BasicTopViewGeographicMapCellType'))->new($basicTopViewGeographicMapStrings->{OFF_MAP}, $idsWithTypeList, 1001);
                $OFF_MAP_CELL_TYPE = $basicPlatormGeographicMapCellType;
            } elsif (($key eq ($basicTopViewGeographicMapStrings->{FLOOR} // "\x{110000}"))) {
                $basicPlatormGeographicMapCellType = ($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::map::topview::BasicTopViewGeographicMapCellType'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::map::topview::BasicTopViewGeographicMapCellType'))->new($basicTopViewGeographicMapStrings->{FLOOR}, $idsWithTypeList, 1);
                $FLOOR_CELL_TYPE = $basicPlatormGeographicMapCellType;
            } elsif (($key eq ($basicTopViewGeographicMapStrings->{DOOR} // "\x{110000}"))) {
                $basicPlatormGeographicMapCellType = ($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::map::topview::BasicTopViewGeographicMapCellType'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::map::topview::BasicTopViewGeographicMapCellType'))->new($basicTopViewGeographicMapStrings->{DOOR}, $idsWithTypeList, 1);
                $DOOR_CELL_TYPE = $basicPlatormGeographicMapCellType;
            } elsif (($key eq ($basicTopViewGeographicMapStrings->{STAIRS_UP} // "\x{110000}"))) {
                $basicPlatormGeographicMapCellType = ($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::map::topview::BasicTopViewGeographicMapCellType'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::map::topview::BasicTopViewGeographicMapCellType'))->new($basicTopViewGeographicMapStrings->{STAIRS_UP}, $idsWithTypeList, 1);
                $STAIRS_UP_CELL_TYPE = $basicPlatormGeographicMapCellType;
            } elsif (($key eq ($basicTopViewGeographicMapStrings->{STAIRS_DOWN} // "\x{110000}"))) {
                $basicPlatormGeographicMapCellType = ($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::map::topview::BasicTopViewGeographicMapCellType'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::map::topview::BasicTopViewGeographicMapCellType'))->new($basicTopViewGeographicMapStrings->{STAIRS_DOWN}, $idsWithTypeList, 1);
                $STAIRS_DOWN_CELL_TYPE = $basicPlatormGeographicMapCellType;
            } elsif (($key eq ($basicTopViewGeographicMapStrings->{OTHER} // "\x{110000}"))) {
                $basicPlatormGeographicMapCellType = ($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::map::topview::BasicTopViewGeographicMapCellType'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::map::topview::BasicTopViewGeographicMapCellType'))->new($basicTopViewGeographicMapStrings->{OTHER}, $idsWithTypeList, 1);
                $OTHER_CELL_TYPE = $basicPlatormGeographicMapCellType;
            }
        }
        $self->{BLOCK_CELL_TYPE} = $BLOCK_CELL_TYPE;
        $self->{OFF_MAP_CELL_TYPE} = $OFF_MAP_CELL_TYPE;
        $self->{FLOOR_CELL_TYPE} = $FLOOR_CELL_TYPE;
        $self->{DOOR_CELL_TYPE} = $DOOR_CELL_TYPE;
        $self->{STAIRS_UP_CELL_TYPE} = $STAIRS_UP_CELL_TYPE;
        $self->{STAIRS_DOWN_CELL_TYPE} = $STAIRS_DOWN_CELL_TYPE;
        $self->{OTHER_CELL_TYPE} = $OTHER_CELL_TYPE;
        $type = (((($self->{maxTileId} - 1) & 4294967295) ^ 2147483648) - 2147483648);
        if (!defined($geographicMapCellTypeArray->[$type])) {
            ($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMapCellType'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMapCellType'))->new($commonStrings->{START}, $type, 1, 0);
        } else {
        }
        $type = (((($self->{maxTileId} - 2) & 4294967295) ^ 2147483648) - 2147483648);
        if (!defined($geographicMapCellTypeArray->[$type])) {
            ($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMapCellType'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMapCellType'))->new($commonStrings->{START}, $type, 1, 0);
        } else {
        }
    return $self;
}


sub getStartType {
    my ($self) = @_;
    return $self->SUPER::getStartType(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getStartType');
        return (((($self->{maxTileId} - 1) & 4294967295) ^ 2147483648) - 2147483648);
}


sub getEndType {
    my ($self) = @_;
    return $self->SUPER::getEndType(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getEndType');
        return (((($self->{maxTileId} - 2) & 4294967295) ^ 2147483648) - 2147483648);
}


sub getEmptyType {
    my ($self) = @_;
    return $self->SUPER::getEmptyType(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getEmptyType');
        return $self->{FLOOR_CELL_TYPE}->getTypes()->[0];
}


sub isPath {
    my ($self, $cellType) = @_;
    return $self->SUPER::isPath(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::media::graphics::geography::map::GeographicMapCellType'))) && __PACKAGE__->can('SUPER::isPath');
        if ($self->{FLOOR_CELL_TYPE}->isType($cellType)) {
            return 1;
        }
        return 0;
}


sub toString {
    my ($self) = @_;
    return $self->SUPER::toString(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toString');
        return java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append("key: WALL/BLOCK_CELL_TYPE: ")->append(java::lang::Object::jstring($self->{BLOCK_CELL_TYPE}))->append("key: FLOOR_CELL_TYPE: ")->append(java::lang::Object::jstring($self->{FLOOR_CELL_TYPE}))->append("key: OTHER_CELL_TYPE: ")->append(java::lang::Object::jstring($self->{OTHER_CELL_TYPE}))->append("key: OFF_MAP_CELL_TYPE: ")->append(java::lang::Object::jstring($self->{OFF_MAP_CELL_TYPE}))->append("key: DOOR_CELL_TYPE: ")->append(java::lang::Object::jstring($self->{DOOR_CELL_TYPE}))->append("key: STAIRS_DOWN_CELL_TYPE: ")->append(java::lang::Object::jstring($self->{STAIRS_DOWN_CELL_TYPE}))->append("key: STAIRS_UP_CELL_TYPE: ")->append(java::lang::Object::jstring($self->{STAIRS_UP_CELL_TYPE})));
}

use java::lang::Object ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellType ();
use org::allbinary::media::graphics::geography::map::GeographicMapCellTypeFactory ();
# lazy: use org::allbinary::media::graphics::geography::map::racetrack::RaceTrackGeographicMapCellType ();
# lazy: use org::allbinary::util::ABHashtable ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::HashtableUtil ();
# lazy: use org::allbinary::media::graphics::geography::map::topview::BasicTopViewGeographicMapStrings ();
# lazy: use org::allbinary::media::graphics::geography::map::topview::BasicTopViewGeographicMapCellType ();

1;

