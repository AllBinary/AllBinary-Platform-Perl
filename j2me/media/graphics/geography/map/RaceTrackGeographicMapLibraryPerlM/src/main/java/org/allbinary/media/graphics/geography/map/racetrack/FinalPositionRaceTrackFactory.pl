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

package org::allbinary::media::graphics::geography::map::racetrack::FinalPositionRaceTrackFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

our $FIRST_POSITION = 1;
tie our $index, 'java::lang::LazyStatic', sub { $org::allbinary::media::graphics::geography::map::racetrack::FinalPositionRaceTrackFactory::FIRST_POSITION };


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return (((($org::allbinary::media::graphics::geography::map::racetrack::FinalPositionRaceTrackFactory::index++) & 4294967295) ^ 2147483648) - 2147483648);
}


sub reset {
    my ($class) = @_;
        $org::allbinary::media::graphics::geography::map::racetrack::FinalPositionRaceTrackFactory::index = $org::allbinary::media::graphics::geography::map::racetrack::FinalPositionRaceTrackFactory::FIRST_POSITION;
}

use java::lang::Object ();
use java::lang::LazyStatic ();

1;

