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
package org::allbinary::game::media::graphics::geography::map::racetrack::PathFinderGraphHackVisitor;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::media::graphics::geography::map::racetrack::BasePathFinderGraphVisitor';



sub new {
    my ($class, $geographicMapInterface, $edgeMinimum, $minPathWeight, $maxPathWeight) = @_;
    my $self = $class->SUPER::new($geographicMapInterface, $edgeMinimum, $minPathWeight, $maxPathWeight);
        # super(...) made $self above
    return $self;
}


# throws Exception
sub visit {
    my ($self, $graph, $startPathFindingNodeList, $endPathFindingNodeList) = @_;
    return $self->SUPER::visit(@_[1..$#_]) if (@_ != 4 || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::util::BasicArrayList')) || (defined($_[3]) && !UNIVERSAL::isa($_[3], 'org::allbinary::util::BasicArrayList'))) && __PACKAGE__->can('SUPER::visit');
        $self->fixStart($graph, $startPathFindingNodeList);
        $self->fixEnd($graph, $endPathFindingNodeList);
        $self->fixOverPassEdges($graph);
}


# throws Exception
sub fixStart {
    my ($self, $graph, $startPathFindingNodeList) = @_;
    return $self->SUPER::fixStart(@_[1..$#_]) if (@_ != 3 || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::util::BasicArrayList'))) && __PACKAGE__->can('SUPER::fixStart');
}


# throws Exception
sub fixEnd {
    my ($self, $graph, $endPathFindingNodeList) = @_;
    return $self->SUPER::fixEnd(@_[1..$#_]) if (@_ != 3 || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::util::BasicArrayList'))) && __PACKAGE__->can('SUPER::fixEnd');
}


# throws Exception
sub fixOverPassEdges {
    my ($self, $graph) = @_;
    return $self->SUPER::fixOverPassEdges(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::fixOverPassEdges');
}


# throws Exception
sub fixPath {
    my ($self, $startPathFindingNodeList, $endPathFindingNodeList, $pathList) = @_;
    return $self->SUPER::fixPath(@_[1..$#_]) if (@_ != 4 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::util::BasicArrayList')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::util::BasicArrayList')) || (defined($_[3]) && !UNIVERSAL::isa($_[3], 'org::allbinary::util::BasicArrayList'))) && __PACKAGE__->can('SUPER::fixPath');
}


# throws Exception
sub removeOverPassEdges {
    my ($self, $pathList) = @_;
    return $self->SUPER::removeOverPassEdges(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::util::BasicArrayList'))) && __PACKAGE__->can('SUPER::removeOverPassEdges');
}


sub isValid {
    my ($self, $graphPath) = @_;
    return $self->SUPER::isValid(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::isValid');
        return 0;
}

use java::lang::Object ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::media::graphics::geography::map::BasicGeographicMap ();
use org::allbinary::game::media::graphics::geography::map::racetrack::BasePathFinderGraphVisitor ();

1;

