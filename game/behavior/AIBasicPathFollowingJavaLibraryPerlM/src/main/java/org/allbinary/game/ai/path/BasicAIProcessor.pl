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

package org::allbinary::game::ai::path::BasicAIProcessor;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{name} = undef unless exists $self->{name};
    $self->{geographicMapCellHistory} = undef unless exists $self->{geographicMapCellHistory};
    $self->{geographicMapCellPositionBasicArrayList} = undef unless exists $self->{geographicMapCellPositionBasicArrayList};
    $self->{geographicMapCellPathHistoryInfo} = undef unless exists $self->{geographicMapCellPathHistoryInfo};
    $self->{basicAI} = undef unless exists $self->{basicAI};
    $self->{geographicMapDirectionUtil} = ($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::map::GeographicMapDirectionUtil'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::map::GeographicMapDirectionUtil'))->getInstance();
}


sub new {
    my ($class, $name, $geographicMapCellHistory, $geographicMapCellPathHistoryInfo, $chosenPathList, $angleInfo, $seed) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{name} = $name;
        $self->{geographicMapCellHistory} = $geographicMapCellHistory;
        $self->{geographicMapCellPositionBasicArrayList} = $chosenPathList;
        $self->{geographicMapCellPathHistoryInfo} = $geographicMapCellPathHistoryInfo;
        $self->setName($name);
        $self->setNewPath($geographicMapCellHistory, $chosenPathList);
        $self->{basicAI} = ($java::lang::Object::jloaded{'org::allbinary::game::ai::path::BasicDirectionAIHelper'} // java::lang::Object::jload('org::allbinary::game::ai::path::BasicDirectionAIHelper'))->new($self->getName(), $angleInfo);
    return $self;
}


sub setNewPath {
    my ($self, $geographicMapCellHistory, $chosenPathList) = @_;
        $self->setGeographicMapCellHistory($geographicMapCellHistory);
        $self->{geographicMapCellPositionBasicArrayList} = $chosenPathList;
        $self->init();
}


sub init {
    my ($self) = @_;
        $self->{geographicMapCellPathHistoryInfo} = ($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::pathfinding::GeographicMapCellPathHistoryInfo'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::pathfinding::GeographicMapCellPathHistoryInfo'))->new();
        $self->{geographicMapCellPathHistoryInfo}->setPreviousOnPathGeographicMapCellPosition($self->{geographicMapCellPositionBasicArrayList}->get((((($self->{geographicMapCellPositionBasicArrayList}->size() - 1) & 4294967295) ^ 2147483648) - 2147483648)));
        $self->{geographicMapCellPathHistoryInfo}->setNextOnPathGeographicMapCellPosition($self->{geographicMapCellPositionBasicArrayList}->get((((($self->{geographicMapCellPositionBasicArrayList}->size() - 1) & 4294967295) ^ 2147483648) - 2147483648)));
        $self->update();
}


# throws Exception
sub goTowardNextChosenOnPathPosition {
    my ($self, $currentGeographicMapCellPosition) = @_;
        my $keyDirection = -1;
        my $goToGeographicMapCellPosition = $self->{geographicMapCellPathHistoryInfo}->getNextChosenOnPathGeographicMapCellPosition();
        my $geographicMapDirectionData = $self->{geographicMapDirectionUtil}->getDirectionFromCellPositionToAdjacentCellPosition($currentGeographicMapCellPosition, $goToGeographicMapCellPosition);
        if (java::lang::Object::jsame($geographicMapDirectionData, ($java::lang::Object::jloaded{'org::allbinary::direction::DirectionFactory'} // java::lang::Object::jload('org::allbinary::direction::DirectionFactory'))->getInstance()->{NOT_BORDERED_WITH})
            ) {
            $geographicMapDirectionData = $self->{geographicMapDirectionUtil}->getDirectionFromCellPositionToCellPosition($currentGeographicMapCellPosition, $goToGeographicMapCellPosition);
        }
        $keyDirection = $self->{basicAI}->getAIKeyPressedFromDirection($geographicMapDirectionData);
        return $keyDirection;
}


sub update {
    my ($self) = @_;
        $self->{geographicMapCellPathHistoryInfo}->setNextUnvisitedOnPathGeographicMapCellPosition($self->getGeographicMapCellHistory()->getFirstUnvisited());
        $self->{geographicMapCellPathHistoryInfo}->setNextChosenOnPathGeographicMapCellPosition($self->{geographicMapCellPathHistoryInfo}->getNextUnvisitedOnPathGeographicMapCellPosition());
}


# throws Exception
sub processAI {
    my ($self, $myManager, $currentGeographicMapCellPosition) = @_;
        my $keyDirection = -1;
        if ($self->{geographicMapCellPositionBasicArrayList}->contains($currentGeographicMapCellPosition)) {
            $self->update();
            $keyDirection = $self->goTowardNextChosenOnPathPosition($currentGeographicMapCellPosition);
            $self->{geographicMapCellPathHistoryInfo}->setPreviousOnPathGeographicMapCellPosition($currentGeographicMapCellPosition);
        } else {
            $keyDirection = $self->goTowardNextChosenOnPathPosition($currentGeographicMapCellPosition);
        }
        return $keyDirection;
}


sub getName {
    my ($self) = @_;
        return $self->{name};
}


sub setName {
    my ($self, $name) = @_;
        $self->{name} = $name;
}


sub getGeographicMapCellPathHistoryInfo {
    my ($self) = @_;
        return $self->{geographicMapCellPathHistoryInfo};
}


sub setGeographicMapCellPathHistoryInfo {
    my ($self, $geographicMapCellPathHistoryInfo) = @_;
        $self->{geographicMapCellPathHistoryInfo} = $geographicMapCellPathHistoryInfo;
}


sub getGeographicMapCellHistory {
    my ($self) = @_;
        return $self->{geographicMapCellHistory};
}


sub setGeographicMapCellHistory {
    my ($self, $geographicMapCellHistory) = @_;
        $self->{geographicMapCellHistory} = $geographicMapCellHistory;
}

use java::lang::Object ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::direction::Direction ();
# lazy: use org::allbinary::direction::DirectionFactory ();
# lazy: use org::allbinary::layer::AllBinaryLayerManager ();
# lazy: use org::allbinary::math::AngleInfo ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellHistory ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellPosition ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapDirectionUtil ();
# lazy: use org::allbinary::media::graphics::geography::pathfinding::GeographicMapCellPathHistoryInfo ();
# lazy: use org::allbinary::game::ai::path::BasicDirectionAIHelper ();

1;

