# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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

package org::allbinary::game::layer::waypoint::WaypointCellPositionHistory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $SINGLETON, 'java::lang::LazyStatic', sub { 'org::allbinary::game::layer::waypoint::WaypointCellPositionHistory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{positionList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    $self->{layerList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::layer::waypoint::WaypointCellPositionHistory::SINGLETON;
}


sub add {
    my ($self, $cellPosition, $layerInterface) = @_;
        $self->{positionList}->add($cellPosition);
        $self->{layerList}->add($layerInterface);
}


sub addList {
    my ($self, $list, $layerInterface) = @_;
        for (my $index = (((($list->size() - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
            $self->add($list->get($index), $layerInterface);
        }
}


sub remove {
    my ($self, $cellPosition) = @_;
        my $index = $self->{positionList}->indexOf($cellPosition);
        if ($index >= 0) {
            $self->{positionList}->removeAt($index);
            $self->{layerList}->removeAt($index);
        }
}


sub removeLayer {
    my ($self, $layerInterface) = @_;
        my $index = 0;
        while ($index != -1) {
            $index = $self->{layerList}->indexOf($layerInterface);
            if ($index >= 0) {
                $self->{positionList}->removeAt($index);
                $self->{layerList}->removeAt($index);
            }
        }
}


sub clear {
    my ($self) = @_;
        $self->{positionList}->clear();
        $self->{layerList}->clear();
}


sub isCellPositionWithDrop {
    my ($self, $cellPosition) = @_;
        return $self->{positionList}->contains($cellPosition);
}


sub anyCellPositionWithDrop {
    my ($self, $list) = @_;
        for (my $index = (((($list->size() - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
            if ($self->isCellPositionWithDrop($list->get($index))) {
                return 1;
            }
        }
        return 0;
}


sub getLayerInterface {
    my ($self, $cellPosition) = @_;
        my $index = $self->{positionList}->indexOf($cellPosition);
        if ($index >= 0) {
            return $self->{layerList}->get($index);
        } else {
            return ($org::allbinary::layer::AllBinaryLayer::NULL_ALLBINARY_LAYER // java::lang::Object::jstatic('org::allbinary::layer::AllBinaryLayer', 'NULL_ALLBINARY_LAYER'));
        }
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::graphics::CellPosition ();
use org::allbinary::layer::AllBinaryLayer ();

1;

