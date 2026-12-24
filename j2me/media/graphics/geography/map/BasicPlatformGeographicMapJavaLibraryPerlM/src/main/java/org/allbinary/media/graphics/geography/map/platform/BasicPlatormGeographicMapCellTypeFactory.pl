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

package org::allbinary::media::graphics::geography::map::platform::BasicPlatormGeographicMapCellTypeFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::media::graphics::geography::map::GeographicMapCellTypeFactory';


sub _init_fields {
    my ($self) = @_;
    $self->{enumerationUtil} = ($java::lang::Object::jloaded{'org::allbinary::util::EnumerationUtil'} // java::lang::Object::jload('org::allbinary::util::EnumerationUtil'))->getInstance();
    $self->{BLOCK_CELL_TYPE} = undef unless exists $self->{BLOCK_CELL_TYPE};
    $self->{JUMP_THRU_CELL_TYPE} = undef unless exists $self->{JUMP_THRU_CELL_TYPE};
    $self->{LADDER_CELL_TYPE} = undef unless exists $self->{LADDER_CELL_TYPE};
    $self->{maxTileId} = 0 unless exists $self->{maxTileId};
}


sub new {
    my ($class, $tileTypeToTileIdsMap, $maxTileId) = @_;
    @{$java::lang::Object::jpre{$class}}{'maxTileId'} = (0); my $self = $class->SUPER::new();
    _init_fields($self);
        my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
        $self->{logUtil}->putF($commonStrings->{START}, $self, $commonStrings->{INIT});
        $self->{maxTileId} = $maxTileId;
        ($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::map::GeographicMapCellType'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::map::GeographicMapCellType'))->new(0, 0);
        my $BLOCK_CELL_TYPE = ($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::map::platform::BasicPlatormGeographicMapCellType'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::map::platform::BasicPlatormGeographicMapCellType'))->createType(1);
        my $JUMP_THRU_CELL_TYPE = $BLOCK_CELL_TYPE;
        my $LADDER_CELL_TYPE = $BLOCK_CELL_TYPE;
        my $PLATFORM = "Platform";
        my $JUMP_TRHU = "JumpThru";
        my $LADDER = "Ladder";
        my $enumeration = $tileTypeToTileIdsMap->keys();
        my $idsWithTypeList = undef;
        my $key = undef;
        my $basicPlatormGeographicMapCellType = undef;
        while ($self->{enumerationUtil}->hasMoreElements($enumeration)) {
            $key = $self->{enumerationUtil}->nextElement($enumeration);
            $self->{logUtil}->putF($key, $self, $commonStrings->{INIT});
            $idsWithTypeList = $tileTypeToTileIdsMap->get($key);
            $basicPlatormGeographicMapCellType = ($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::map::platform::BasicPlatormGeographicMapCellType'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::map::platform::BasicPlatormGeographicMapCellType'))->new($idsWithTypeList);
            if (($key eq $PLATFORM)) {
                $BLOCK_CELL_TYPE = $basicPlatormGeographicMapCellType;
            }
            if (($key eq $JUMP_TRHU)) {
                $JUMP_THRU_CELL_TYPE = $basicPlatormGeographicMapCellType;
            }
            if (($key eq $LADDER)) {
                $LADDER_CELL_TYPE = $basicPlatormGeographicMapCellType;
            }
        }
        $self->{BLOCK_CELL_TYPE} = $BLOCK_CELL_TYPE;
        $self->{JUMP_THRU_CELL_TYPE} = $JUMP_THRU_CELL_TYPE;
        $self->{LADDER_CELL_TYPE} = $LADDER_CELL_TYPE;
        ($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::map::GeographicMapCellType'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::map::GeographicMapCellType'))->new((((($self->{maxTileId} - 1) & 4294967295) ^ 2147483648) - 2147483648), 0);
        ($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::map::GeographicMapCellType'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::map::GeographicMapCellType'))->new((((($self->{maxTileId} - 2) & 4294967295) ^ 2147483648) - 2147483648), 0);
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
        return 0;
}


sub isPath {
    my ($self, $cellType) = @_;
    return $self->SUPER::isPath(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::media::graphics::geography::map::GeographicMapCellType'))) && __PACKAGE__->can('SUPER::isPath');
        if ($cellType->getType() == 0) {
            return 1;
        }
        return 0;
}

use java::lang::Object ();
use java::util::Enumeration ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellType ();
use org::allbinary::media::graphics::geography::map::GeographicMapCellTypeFactory ();
# lazy: use org::allbinary::util::ABHashtable ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::EnumerationUtil ();
# lazy: use org::allbinary::media::graphics::geography::map::platform::BasicPlatormGeographicMapCellType ();

1;

