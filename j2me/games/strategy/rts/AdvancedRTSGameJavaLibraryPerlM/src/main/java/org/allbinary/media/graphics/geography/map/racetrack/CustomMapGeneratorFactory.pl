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

package org::allbinary::media::graphics::geography::map::racetrack::CustomMapGeneratorFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::media::graphics::geography::map::racetrack::CustomMapGeneratorBaseFactory';


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    return $self;
}


# throws Exception
sub create {
    my ($self, $raceTrackGeographicMap) = @_;
    return $self->SUPER::create(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::create');
        return ($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::map::racetrack::CustomMapGenerator'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::map::racetrack::CustomMapGenerator'))->new($raceTrackGeographicMap);
}

use java::lang::Object ();
use org::allbinary::media::graphics::geography::map::racetrack::CustomMapGeneratorBaseFactory ();
# lazy: use org::allbinary::media::graphics::geography::map::racetrack::CustomMapGenerator ();

1;

