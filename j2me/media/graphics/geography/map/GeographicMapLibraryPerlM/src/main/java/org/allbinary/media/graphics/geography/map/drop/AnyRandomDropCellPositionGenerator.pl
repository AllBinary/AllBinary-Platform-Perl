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

package org::allbinary::media::graphics::geography::map::drop::AnyRandomDropCellPositionGenerator;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::media::graphics::geography::map::drop::BaseDropCellPositionGenerator';


sub _init_fields {
    my ($self) = @_;
    $self->{list} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    $self->{geographicMapInterface} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT};
}

sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
    return $self;
}


# throws Exception
sub update {
    my ($self, $allBinaryGameLayerManager, $geographicMapInterface) = @_;
    return $self->SUPER::update(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::AllBinaryGameLayerManager')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::media::graphics::geography::map::BasicGeographicMap'))) && __PACKAGE__->can('SUPER::update');
        $self->{geographicMapInterface} = $geographicMapInterface;
        my $basicGeographicMapCellPositionFactory = $geographicMapInterface->getGeographicMapCellPositionFactory();
        my $randomFactory = ($java::lang::Object::jloaded{'org::allbinary::game::rand::MyRandomFactory'} // java::lang::Object::jload('org::allbinary::game::rand::MyRandomFactory'))->getInstance();
        my $tiledLayer = $geographicMapInterface->getAllBinaryTiledLayer();
        my $total = (((($tiledLayer->getColumns() * $tiledLayer->getRows()) & 4294967295) ^ 2147483648) - 2147483648);
        my $randomColumn = 0;
        my $randomRow = 0;
        my $geographicMapCellPosition = undef;
        for (my $index = $total; (--$index < -2147483648 ? ($index = 2147483647) : $index) >= 0; ) {
            $randomColumn = $randomFactory->getAbsoluteNextInt($tiledLayer->getColumns());
            $randomRow = $randomFactory->getAbsoluteNextInt($tiledLayer->getRows());
            $geographicMapCellPosition = $basicGeographicMapCellPositionFactory->getAt($randomColumn, $randomRow);
            if ($self->isDropAllowedAt($geographicMapCellPosition)) {
                $self->{list}->add($geographicMapCellPosition);
            }
        }
}


# throws Exception
sub processTick {
    my ($self, $allBinaryLayerManager) = @_;
    return $self->SUPER::processTick(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayerManager'))) && __PACKAGE__->can('SUPER::processTick');
}

use java::lang::Object ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::game::layer::AllBinaryGameLayerManager ();
# lazy: use org::allbinary::game::layer::AllBinaryTiledLayer ();
# lazy: use org::allbinary::game::rand::MyRandomFactory ();
# lazy: use org::allbinary::layer::AllBinaryLayerManager ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::media::graphics::geography::map::BasicGeographicMapCellPositionFactory ();
# lazy: use org::allbinary::media::graphics::geography::map::GeographicMapCellPosition ();
# lazy: use org::allbinary::media::graphics::geography::map::BasicGeographicMap ();
use org::allbinary::media::graphics::geography::map::drop::BaseDropCellPositionGenerator ();

1;

