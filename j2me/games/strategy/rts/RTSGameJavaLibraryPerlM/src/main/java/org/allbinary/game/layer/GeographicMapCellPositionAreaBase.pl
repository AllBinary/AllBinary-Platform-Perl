# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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

package org::allbinary::game::layer::GeographicMapCellPositionAreaBase;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::game::layer::GeographicMapCellPositionAreaInterface';

tie our $NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE, 'java::lang::LazyStatic', sub { 'org::allbinary::game::layer::GeographicMapCellPositionAreaBase'->new() };

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


sub getNextSurroundingGeographicMapCellPosition {
    my ($self) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub getOccupyingGeographicMapCellPositionList {
    my ($self) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub getSurroundingGeographicMapCellPositionList {
    my ($self) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


# throws Exception
sub update {
    my ($self, $geographicMapInterface) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::media::graphics::geography::map::BasicGeographicMap ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellPosition ();
# lazy: use org::allbinary::util::BasicArrayList ();
use org::allbinary::game::layer::GeographicMapCellPositionAreaInterface ();

1;

