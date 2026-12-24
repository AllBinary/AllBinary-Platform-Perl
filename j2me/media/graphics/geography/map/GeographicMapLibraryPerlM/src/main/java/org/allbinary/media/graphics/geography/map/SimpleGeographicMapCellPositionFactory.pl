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

package org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::media::graphics::geography::map::GeographicMapCellPositionFactoryInterface';

tie our $NULL_GEOGRAPHIC_MAP_CELL_POSITION, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::map::GeographicMapCellPosition'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::map::GeographicMapCellPosition'))->new(-1, -1, -1, -1, -1, -1) };

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


sub getInstance {
    my ($self, $geographicMapInterface, $i_column, $i_row, $columns, $rows, $width, $height) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::map::GeographicMapCellPosition'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::map::GeographicMapCellPosition'))->new($i_column, $i_row, $columns, $rows, $width, $height);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use org::allbinary::media::graphics::geography::map::GeographicMapCellPositionFactoryInterface ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellPosition ();

1;

