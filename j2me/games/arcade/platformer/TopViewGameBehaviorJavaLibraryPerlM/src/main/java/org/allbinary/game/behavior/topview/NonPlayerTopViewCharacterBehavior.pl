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

package org::allbinary::game::behavior::topview::NonPlayerTopViewCharacterBehavior;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::behavior::topview::TopViewCharacterBehavior';


sub _init_fields {
    my ($self) = @_;
    $self->{geographicMapBehavior} = ($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::map::MultiGeographicMapBehavior'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::map::MultiGeographicMapBehavior'))->new();
    $self->{CLIFF} = ($java::lang::Object::jloaded{'org::allbinary::game::terrain::BasicTerrainInfo'} // java::lang::Object::jload('org::allbinary::game::terrain::BasicTerrainInfo'))->new(($java::lang::Object::jloaded{'org::allbinary::math::AngleFactory'} // java::lang::Object::jload('org::allbinary::math::AngleFactory'))->getInstance()->{DOWN});
}

sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
    return $self;
}


# throws Exception
sub terrainEvent {
    my ($self, $layer, $direction, $x, $y, $geographicMapInterfaceArray, $geographicMapCellTypeArray, $geographicMapCellPosition) = @_;
    return $self->SUPER::terrainEvent(@_[1..$#_]) if (@_ != 8 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayer')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::direction::Direction')) || (defined($_[7]) && !UNIVERSAL::isa($_[7], 'org::allbinary::media::graphics::geography::map::GeographicMapCellPosition'))) && __PACKAGE__->can('SUPER::terrainEvent');
        my $maxColumns = $geographicMapInterfaceArray->[0]->getAllBinaryTiledLayer()->getColumns();
        if ($geographicMapCellPosition->getColumn() > 0 && $geographicMapCellPosition->getColumn() < $maxColumns) {
            my $nextTerrainGeographicMapCellPosition = ($org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory::NULL_GEOGRAPHIC_MAP_CELL_POSITION // java::lang::Object::jstatic('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION'));
            my $geographicMapCellPositionFactory = $geographicMapInterfaceArray->[0]->getGeographicMapCellPositionFactory();
            if (java::lang::Object::jsame($direction, ($java::lang::Object::jloaded{'org::allbinary::direction::DirectionFactory'} // java::lang::Object::jload('org::allbinary::direction::DirectionFactory'))->getInstance()->{LEFT})
            ) {
                $nextTerrainGeographicMapCellPosition = $geographicMapCellPositionFactory->getAt((((($geographicMapCellPosition->getColumn() - 1) & 4294967295) ^ 2147483648) - 2147483648), $geographicMapCellPosition->getRow());
            } elsif (java::lang::Object::jsame($direction, ($java::lang::Object::jloaded{'org::allbinary::direction::DirectionFactory'} // java::lang::Object::jload('org::allbinary::direction::DirectionFactory'))->getInstance()->{RIGHT})
            ) {
                $nextTerrainGeographicMapCellPosition = $geographicMapCellPositionFactory->getAt((((($geographicMapCellPosition->getColumn() + 1) & 4294967295) ^ 2147483648) - 2147483648), $geographicMapCellPosition->getRow());
            }
            $self->{geographicMapBehavior}->getCellTypeAt($geographicMapInterfaceArray, $geographicMapCellTypeArray, $nextTerrainGeographicMapCellPosition);
            my $hasSolidBlock = $self->hasSolidBlock($geographicMapInterfaceArray, $geographicMapCellTypeArray);
            if (!($hasSolidBlock)) {
                my $terrainEvent = ($java::lang::Object::jloaded{'org::allbinary::game::terrain::TerrainEventCircularStaticPool'} // java::lang::Object::jload('org::allbinary::game::terrain::TerrainEventCircularStaticPool'))->getInstance()->getNext($self->{CLIFF});
                ($java::lang::Object::jloaded{'org::allbinary::game::terrain::TerrainEventHandler'} // java::lang::Object::jload('org::allbinary::game::terrain::TerrainEventHandler'))->getInstance($layer)->fireEvent($terrainEvent);
            }
        }
}


sub terrainMove {
    my ($self, $layer, $geographicMapInterfaceArray, $x, $y) = @_;
    return $self->SUPER::terrainMove(@_[1..$#_]) if (@_ != 5 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayer'))) && __PACKAGE__->can('SUPER::terrainMove');
        $layer->moveDXY($x, $y);
}

use java::lang::Object ();
# lazy: use org::allbinary::media::graphics::geography::map::MultiGeographicMapBehavior ();
# lazy: use org::allbinary::direction::Direction ();
# lazy: use org::allbinary::direction::DirectionFactory ();
# lazy: use org::allbinary::game::terrain::BasicTerrainInfo ();
# lazy: use org::allbinary::game::terrain::TerrainEvent ();
# lazy: use org::allbinary::game::terrain::TerrainEventCircularStaticPool ();
# lazy: use org::allbinary::game::terrain::TerrainEventHandler ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();
# lazy: use org::allbinary::math::AngleFactory ();
# lazy: use org::allbinary::media::graphics::geography::map::BasicGeographicMap ();
# lazy: use org::allbinary::media::graphics::geography::map::BasicGeographicMapCellPositionFactory ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellPosition ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellType ();
use org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory ();
use org::allbinary::game::behavior::topview::TopViewCharacterBehavior ();

1;

