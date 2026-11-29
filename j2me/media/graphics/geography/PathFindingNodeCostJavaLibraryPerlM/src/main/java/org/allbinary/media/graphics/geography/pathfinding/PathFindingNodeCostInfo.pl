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

package org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCostInfo;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{pathFindingNodeCostInfoData} = 'org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCostInfoData'->getInstance();
    $self->{costFromStartP} = undef unless exists $self->{costFromStartP};
    $self->{costToEndP} = undef unless exists $self->{costToEndP};
    $self->{totalCostP} = 0 unless exists $self->{totalCostP};
}


sub new {
    my ($class, $costFromStart, $costToGoal) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
        $self->{costFromStartP} = $costFromStart;
        $self->{costToEndP} = $costToGoal;
        $self->setCalculatedTotalCost();
    return $self;
}


sub setCostToEnd {
    my ($self, $costToEnd) = @_;
        $self->{costToEndP} = $costToEnd;
}


sub setTotalCost {
    my ($self, $totalCost) = @_;
        $self->{totalCostP} = $totalCost;
}


# throws Exception
sub setCalculatedTotalCost {
    my ($self) = @_;
        $self->{totalCostP} = $self->{costFromStartP} + $self->{costToEndP};
        if ($self->{totalCostP} > $self->{pathFindingNodeCostInfoData}->{MAX_NODE_COST}) {
            die ("Max Cost Exceeded");
        }
}


sub setCostFromStart {
    my ($self, $cost) = @_;
        $self->{costFromStartP} = $cost;
}


sub addCostFromStart {
    my ($self, $cost) = @_;
        $self->{costFromStartP} += $cost;
}


sub compareTo {
    my ($self, $pathFindingNodeCostInfo) = @_;
        if ($self->{totalCostP} < $pathFindingNodeCostInfo->{totalCostP}) {
            return unpack('l', pack('L', (-1) & 0xffffffff));
        } elsif ($self->{totalCostP} > $pathFindingNodeCostInfo->{totalCostP}) {
            return 1;
        }
        return 0;
}


sub toString {
    my ($self) = @_;
        my $stringBuffer = 'org::allbinary::logic::string::StringMaker'->new();
        $stringBuffer->append(ref($self));
        $stringBuffer->append('org::allbinary::string::CommonLabels'->getInstance()->{COLON_SEP});
        $stringBuffer->append("CostFromStart: ");
        $stringBuffer->appendlong($self->{costFromStartP});
        $stringBuffer->append(" CostToEnd: ");
        $stringBuffer->appendlong($self->{costToEndP});
        $stringBuffer->append(" TotalCost: ");
        $stringBuffer->appendlong($self->{totalCostP});
        return java::lang::Object::jstring($stringBuffer);
}

use java::lang::Object ();
use org::allbinary::logic::string::StringMaker ();
use org::allbinary::string::CommonLabels ();
use org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCostInfoData ();

1;

