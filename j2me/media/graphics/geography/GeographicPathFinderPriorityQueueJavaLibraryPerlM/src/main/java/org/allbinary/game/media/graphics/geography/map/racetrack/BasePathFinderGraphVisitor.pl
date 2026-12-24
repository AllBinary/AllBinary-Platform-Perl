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

#1.4.2
package org::allbinary::game::media::graphics::geography::map::racetrack::BasePathFinderGraphVisitor;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::media::graphics::geography::pathfinding::PathFinderGraphVisitorBase';


sub _init_fields {
    my ($self) = @_;
    $self->{geographicMapInterface} = undef unless exists $self->{geographicMapInterface};
    $self->{edgeMinimum} = 0 unless exists $self->{edgeMinimum};
    $self->{minPathWeight} = 0 unless exists $self->{minPathWeight};
    $self->{maxPathWeight} = 0 unless exists $self->{maxPathWeight};
}


sub new {
    my ($class, $geographicMapInterface, $edgeMinimum, $minPathWeight, $maxPathWeight) = @_;
    @{$java::lang::Object::jpre{$class}}{'edgeMinimum', 'minPathWeight', 'maxPathWeight'} = (0, 0, 0); my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{geographicMapInterface} = $geographicMapInterface;
        $self->{edgeMinimum} = $edgeMinimum;
        $self->{minPathWeight} = $minPathWeight;
        $self->{maxPathWeight} = $maxPathWeight;
    return $self;
}


# throws Exception
sub visit {
    my ($self, $graph, $startPathFindingNodeList, $endPathFindingNodeList) = @_;
    return $self->SUPER::visit(@_[1..$#_]) if (@_ != 4 || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::util::BasicArrayList')) || (defined($_[3]) && !UNIVERSAL::isa($_[3], 'org::allbinary::util::BasicArrayList'))) && __PACKAGE__->can('SUPER::visit');
}


# throws Exception
sub fixPath {
    my ($self, $startPathFindingNodeList, $endPathFindingNodeList, $pathList) = @_;
    return $self->SUPER::fixPath(@_[1..$#_]) if (@_ != 4 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::util::BasicArrayList')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::util::BasicArrayList')) || (defined($_[3]) && !UNIVERSAL::isa($_[3], 'org::allbinary::util::BasicArrayList'))) && __PACKAGE__->can('SUPER::fixPath');
        my $startPathFindingNode = undef;
        for (my $index = (((($startPathFindingNodeList->size() - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
            $startPathFindingNode = $startPathFindingNodeList->get($index);
            $pathList->remove($startPathFindingNode->{geographicMapCellPosition});
            $pathList->addAt(0, $startPathFindingNode->{geographicMapCellPosition});
        }
}


sub isValid {
    my ($self, $graphPath) = @_;
    return $self->SUPER::isValid(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::isValid');
        return 0;
}


sub getInvalidReason {
    my ($self, $graphPath) = @_;
    return $self->SUPER::getInvalidReason(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getInvalidReason');
        return ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
}

use java::lang::Object ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::media::graphics::geography::map::BasicGeographicMap ();
use org::allbinary::media::graphics::geography::pathfinding::PathFinderGraphVisitorBase ();
# lazy: use org::allbinary::media::graphics::geography::pathfinding::PathFindingNode ();
# lazy: use org::allbinary::util::BasicArrayList ();

1;

