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

package org::allbinary::media::graphics::geography::pathfinding::PathFindingNode;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{parent} = 'org::allbinary::logic::NullUtil'->getInstance()->{NULL_OBJECT};
    $self->{geographicMapCellPosition} = ($org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'));
}


sub new {
    my ($class, $parent, $geographicMapCellPosition) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
        $self->{parent} = $parent;
        $self->setGeographicMapCellPositionP($geographicMapCellPosition);
        if (java::lang::Object::jsame($self->{geographicMapCellPosition}, ($org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')))
            ) {
            die ("No GeographicMapCellPosition");
        }
    return $self;
}


sub getParentP {
    my ($self) = @_;
        return $self->{parent};
}


sub setGeographicMapCellPositionP {
    my ($self, $geographicMapCellPosition) = @_;
        $self->{geographicMapCellPosition} = $geographicMapCellPosition;
}


sub toString {
    my ($self) = @_;
        my $stringBuffer = 'org::allbinary::logic::string::StringMaker'->new();
        $stringBuffer->append(ref($self));
        $stringBuffer->append('org::allbinary::string::CommonLabels'->getInstance()->{COLON_SEP});
        $stringBuffer->append(" Path: ");
        $stringBuffer->append(java::lang::Object::jstring($self->{geographicMapCellPosition}));
        my $pathFindingNode = $self->getParentP();
        while (defined($pathFindingNode)) {
            $stringBuffer->append(java::lang::Object::jstring($pathFindingNode->{geographicMapCellPosition}));
            $stringBuffer->append('org::allbinary::string::CommonSeps'->getInstance()->{SPACE});
            $pathFindingNode = $pathFindingNode->getParentP();
        }
        return java::lang::Object::jstring($stringBuffer);
}

use java::lang::Object ();
use org::allbinary::logic::NullUtil ();
use org::allbinary::string::CommonSeps ();
use org::allbinary::logic::string::StringMaker ();
use org::allbinary::media::graphics::geography::map::GeographicMapCellPosition ();
use org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory ();
use org::allbinary::string::CommonLabels ();

1;

