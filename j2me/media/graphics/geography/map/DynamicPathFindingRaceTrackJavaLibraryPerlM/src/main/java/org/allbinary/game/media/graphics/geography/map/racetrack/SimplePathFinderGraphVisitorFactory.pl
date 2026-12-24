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

package org::allbinary::game::media::graphics::geography::map::racetrack::SimplePathFinderGraphVisitorFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::media::graphics::geography::pathfinding::PathFinderGraphVisitorFactoryBase';


sub _init_fields {
    my ($self) = @_;
    $self->{edgeMinimum} = 0 unless exists $self->{edgeMinimum};
    $self->{minPathWeight} = 0 unless exists $self->{minPathWeight};
    $self->{maxPathWeight} = 0 unless exists $self->{maxPathWeight};
}


sub new {
    my ($class, $edgeMinimum, $minPathWeight, $maxPathWeight) = @_;
    @{$java::lang::Object::jpre{$class}}{'edgeMinimum', 'minPathWeight', 'maxPathWeight'} = (0, 0, 0); my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{edgeMinimum} = $edgeMinimum;
        $self->{minPathWeight} = $minPathWeight;
        $self->{maxPathWeight} = $maxPathWeight;
    return $self;
}


sub getInstance {
    my ($self, $geographicMapInterface) = @_;
    return $self->SUPER::getInstance(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::media::graphics::geography::map::BasicGeographicMap'))) && __PACKAGE__->can('SUPER::getInstance');
        return ($java::lang::Object::jloaded{'org::allbinary::game::media::graphics::geography::map::racetrack::BasePathFinderGraphVisitor'} // java::lang::Object::jload('org::allbinary::game::media::graphics::geography::map::racetrack::BasePathFinderGraphVisitor'))->new($geographicMapInterface, $self->{edgeMinimum}, $self->{minPathWeight}, $self->{maxPathWeight});
}

use java::lang::Object ();
# lazy: use org::allbinary::media::graphics::geography::map::BasicGeographicMap ();
use org::allbinary::media::graphics::geography::pathfinding::PathFinderGraphVisitorFactoryBase ();
# lazy: use org::allbinary::media::graphics::geography::pathfinding::PathFinderGraphVisitorBase ();
# lazy: use org::allbinary::game::media::graphics::geography::map::racetrack::BasePathFinderGraphVisitor ();

1;

