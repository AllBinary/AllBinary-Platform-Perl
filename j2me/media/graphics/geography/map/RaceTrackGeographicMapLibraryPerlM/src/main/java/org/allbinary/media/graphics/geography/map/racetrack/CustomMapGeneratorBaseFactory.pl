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

package org::allbinary::media::graphics::geography::map::racetrack::CustomMapGeneratorBaseFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::media::graphics::geography::map::racetrack::CustomMapGeneratorBaseFactory'->new() };


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::media::graphics::geography::map::racetrack::CustomMapGeneratorBaseFactory::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


# throws Exception
sub create {
    my ($self, $raceTrackGeographicMap) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::map::racetrack::CustomMapGeneratorBase'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::map::racetrack::CustomMapGeneratorBase'))->new();
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::media::graphics::geography::map::racetrack::CustomMapGeneratorBase ();

1;

