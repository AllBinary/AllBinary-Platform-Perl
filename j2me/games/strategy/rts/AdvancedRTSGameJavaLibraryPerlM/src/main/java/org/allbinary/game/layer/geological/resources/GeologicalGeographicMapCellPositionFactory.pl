# 
# AllBinary Open License Version 1 
# Copyright (c) 2002 AllBinary 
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

package org::allbinary::game::layer::geological::resources::GeologicalGeographicMapCellPositionFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::media::graphics::geography::map::GeographicMapCellPositionFactoryInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{resourcePerMapCellType} = undef unless exists $self->{resourcePerMapCellType};
}


sub new {
    my ($class, $resourcePerMapCellType) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{resourcePerMapCellType} = $resourcePerMapCellType;
    return $self;
}


# throws Exception
sub getInstance {
    my ($self, $geographicMapInterface, $i_column, $i_row, $columns, $rows, $width, $height) = @_;
        my $tiledLayer = $geographicMapInterface->getAllBinaryTiledLayer();
        my $resources = (((((0 + $self->{resourcePerMapCellType}->[$tiledLayer->getCell($i_column, $i_row)]) + ($java::lang::Object::jloaded{'org::allbinary::game::rand::MyRandomFactory'} // java::lang::Object::jload('org::allbinary::game::rand::MyRandomFactory'))->getInstance()->getAbsoluteNextInt(1000)) & 4294967295) ^ 2147483648) - 2147483648);
        return ($java::lang::Object::jloaded{'org::allbinary::game::layer::geological::resources::GeologicalGeographicMapCellPosition'} // java::lang::Object::jload('org::allbinary::game::layer::geological::resources::GeologicalGeographicMapCellPosition'))->new($i_column, $i_row, $columns, $rows, $width, $height, ($java::lang::Object::jloaded{'org::allbinary::game::layer::geological::resources::GeologicalResource'} // java::lang::Object::jload('org::allbinary::game::layer::geological::resources::GeologicalResource'))->new($resources));
}

use java::lang::Object ();
# lazy: use org::allbinary::game::layer::AllBinaryTiledLayer ();
# lazy: use org::allbinary::game::rand::MyRandomFactory ();
# lazy: use org::allbinary::media::graphics::geography::map::BasicGeographicMap ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellPosition ();
use org::allbinary::media::graphics::geography::map::GeographicMapCellPositionFactoryInterface ();
# lazy: use org::allbinary::game::layer::geological::resources::GeologicalGeographicMapCellPosition ();
# lazy: use org::allbinary::game::layer::geological::resources::GeologicalResource ();

1;

