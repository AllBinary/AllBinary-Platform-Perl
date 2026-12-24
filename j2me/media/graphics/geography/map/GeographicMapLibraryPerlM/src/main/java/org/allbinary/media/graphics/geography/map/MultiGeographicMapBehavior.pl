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

package org::allbinary::media::graphics::geography::map::MultiGeographicMapBehavior;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


# throws Exception
sub getCellTypeAt {
    my ($self, $geographicMapInterfaceArray, $geographicMapCellTypeArray, $geographicMapCellPosition) = @_;
        my $size = scalar(@{$geographicMapInterfaceArray});
        my $cellType = ($org::allbinary::media::graphics::geography::map::GeographicMapCellType::NULL_GEOGRAPHIC_MAP_CELL_TYPE // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::map::GeographicMapCellType', 'NULL_GEOGRAPHIC_MAP_CELL_TYPE'));
        for (my $index = $size; (--$index < -2147483648 ? ($index = 2147483647) : $index) >= 0; ) {
            $cellType = $geographicMapInterfaceArray->[$index]->getCellTypeAt($geographicMapCellPosition);
            $geographicMapCellTypeArray->[$index] = $cellType;
        }
        return $geographicMapCellTypeArray;
}

use java::lang::Object ();
use org::allbinary::media::graphics::geography::map::GeographicMapCellType ();

1;

