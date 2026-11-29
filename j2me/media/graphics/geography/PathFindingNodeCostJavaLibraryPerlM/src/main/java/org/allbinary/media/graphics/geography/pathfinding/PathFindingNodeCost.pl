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

package org::allbinary::media::graphics::geography::pathfinding::PathFindingNodeCost;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::media::graphics::geography::pathfinding::PathFindingNode';

our $NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY = [map { [(undef) x (0)] } 1 .. (0)];

sub _init_fields {
    my ($self) = @_;
    $self->{commonSeps} = 'org::allbinary::string::CommonSeps'->getInstance();
    $self->{pathFindingNodeCostInfoP} = undef unless exists $self->{pathFindingNodeCostInfoP};
}


sub new {
    my ($class, $parent, $geographicMapCellPosition, $pathFindingNodeCostInfo) = @_;
    my $self = $class->SUPER::new($parent, $geographicMapCellPosition);
    _init_fields($self);
        # super(...) made $self above
        $self->{pathFindingNodeCostInfoP} = $pathFindingNodeCostInfo;
        if (!defined($self->{geographicMapCellPosition})) {
            die ("No GeographicMapCellPosition");
        }
        if (!defined($self->getPathFindingNodeCostInfo())) {
            die ("No PathFindingNodeCostInfo");
        }
    return $self;
}


sub getPathFindingNodeCostInfo {
    my ($self) = @_;
    return $self->SUPER::getPathFindingNodeCostInfo(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getPathFindingNodeCostInfo');
        return $self->{pathFindingNodeCostInfoP};
}


sub setPathFindingNodeCostInfo {
    my ($self, $pathFindingNodeCostInfo) = @_;
    return $self->SUPER::setPathFindingNodeCostInfo(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setPathFindingNodeCostInfo');
        $self->{pathFindingNodeCostInfoP} = $pathFindingNodeCostInfo;
}


sub compareTo {
    my ($self, $pathFindingNodeCost) = @_;
    return $self->SUPER::compareTo(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::compareTo');
        return unpack('l', pack('L', ($self->{pathFindingNodeCostInfoP}->compareTo($pathFindingNodeCost->{pathFindingNodeCostInfoP})) & 0xffffffff));
}


sub toString {
    my ($self) = @_;
    return $self->SUPER::toString(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toString');
        my $stringBuffer = 'org::allbinary::logic::string::StringMaker'->new();
        $stringBuffer->append(ref($self));
        $stringBuffer->append('org::allbinary::string::CommonLabels'->getInstance()->{COLON_SEP});
        $stringBuffer->append(java::lang::Object::jstring($self->getPathFindingNodeCostInfo()));
        $stringBuffer->append(" Path: ");
        $stringBuffer->append(java::lang::Object::jstring($self->{geographicMapCellPosition}));
        my $pathFindingNode = $self->{parent};
        while (defined($pathFindingNode)) {
            $stringBuffer->append(java::lang::Object::jstring($pathFindingNode->{geographicMapCellPosition}));
            $stringBuffer->append($self->{commonSeps}->{SPACE});
            $pathFindingNode = $pathFindingNode->{parent};
        }
        return java::lang::Object::jstring($stringBuffer);
}

use java::lang::Object ();
use org::allbinary::logic::string::StringMaker ();
use org::allbinary::string::CommonSeps ();
use org::allbinary::media::graphics::geography::map::GeographicMapCellPosition ();
use org::allbinary::string::CommonLabels ();
use org::allbinary::media::graphics::geography::pathfinding::PathFindingNode ();

1;

