# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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

package org::allbinary::game::layer::AllBinaryTiledLayer;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use parent -norequire,'org::allbinary::layer::Layer','org::allbinary::layer::NamedInterface','org::allbinary::graphics::paint::PaintableInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{cellWidth} = 0 unless exists $self->{cellWidth};
    $self->{cellHeight} = 0 unless exists $self->{cellHeight};
    $self->{halfWidth} = 0 unless exists $self->{halfWidth};
    $self->{halfHeight} = 0 unless exists $self->{halfHeight};
    $self->{halfCellWidth} = 0 unless exists $self->{halfCellWidth};
    $self->{halfCellHeight} = 0 unless exists $self->{halfCellHeight};
    $self->{dataId} = undef unless exists $self->{dataId};
}


sub new {
    my ($class, $dataId, $width, $height, $cellWidth, $cellHeight) = @_;
    @{$java::lang::Object::jpre{$class}}{'cellWidth', 'cellHeight', 'halfWidth', 'halfHeight', 'halfCellWidth', 'halfCellHeight'} = (0, 0, 0, 0, 0, 0); my $self = $class->SUPER::new(0, 0);
    _init_fields($self);
        # super(...) made $self above
        $self->{dataId} = $dataId;
        $self->setLayerWidth($width);
        $self->setLayerHeight($height);
        $self->SUPER::setPosition(0, 0, 0);
        $self->{cellWidth} = $cellWidth;
        $self->{cellHeight} = $cellHeight;
        $self->{halfWidth} = (do { use integer; $self->getWidth() >> 1 });
        $self->{halfHeight} = (do { use integer; $self->getHeight() >> 1 });
        $self->{halfCellWidth} = (do { use integer; $cellWidth >> 1 });
        $self->{halfCellHeight} = (do { use integer; $cellHeight >> 1 });
    return $self;
}


sub setCells {
    my ($self, $mapTwoDArray) = @_;
    return $self->SUPER::setCells(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setCells');
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append("Start: r: ");
        $stringBuffer->appendint(scalar(@{$mapTwoDArray}));
        $stringBuffer->append(" c: ");
        $stringBuffer->appendint(scalar(@{$mapTwoDArray->[0]}));
        $stringBuffer->append(" rows: ");
        $stringBuffer->appendint($self->getRows());
        $stringBuffer->append(" columns: ");
        $stringBuffer->appendint($self->getColumns());
        $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "setCells");
        my $rows = $self->getRows();
        my $columns = $self->getColumns();
        for (my $col = 0; $col < $columns; $col++) {
            for (my $row = 0; $row < $rows; $row++) {
                $self->setCell($col, $row, $mapTwoDArray->[$row]->[$col]);
            }
        }
}


sub updateCells {
    my ($self, $mapTwoDArray, $fromTileId, $toTileId) = @_;
    return $self->SUPER::updateCells(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::updateCells');
        my $rows = $self->getRows();
        my $columns = $self->getColumns();
        for (my $col = 0; $col < $columns; $col++) {
            for (my $row = 0; $row < $rows; $row++) {
                if ($fromTileId == $mapTwoDArray->[$row]->[$col]) {
                    $mapTwoDArray->[$row]->[$col] = $toTileId;
                    $self->setCell($col, $row, $mapTwoDArray->[$row]->[$col]);
                }
            }
        }
}


sub getName {
    my ($self) = @_;
    return $self->SUPER::getName(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getName');
        return ref($self);
}


sub paint {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
}


sub paintThreed {
    my ($self, $graphics) = @_;
    return $self->SUPER::paintThreed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paintThreed');
}


sub getX2 {
    my ($self) = @_;
    return $self->SUPER::getX2(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getX2');
        return (((((0 + $self->{x}) + $self->getWidth()) & 4294967295) ^ 2147483648) - 2147483648);
}


sub getY2 {
    my ($self) = @_;
    return $self->SUPER::getY2(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getY2');
        return (((((0 + $self->{y}) + $self->getHeight()) & 4294967295) ^ 2147483648) - 2147483648);
}


sub getZ2 {
    my ($self) = @_;
    return $self->SUPER::getZ2(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getZ2');
        return (((((do { use integer; (0 + $self->{z}) + $self->getDepth() })) & 4294967295) ^ 2147483648) - 2147483648);
}


sub getCellWidth {
    my ($self) = @_;
    return $self->SUPER::getCellWidth(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getCellWidth');
        return $self->{cellWidth};
}


sub getCellHeight {
    my ($self) = @_;
    return $self->SUPER::getCellHeight(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getCellHeight');
        return $self->{cellHeight};
}


sub getCell {
    my ($self, $col, $row) = @_;
    return $self->SUPER::getCell(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::getCell');
        return -1;
}


sub getColumns {
    my ($self) = @_;
    return $self->SUPER::getColumns(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getColumns');
        return -1;
}


sub getRows {
    my ($self) = @_;
    return $self->SUPER::getRows(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getRows');
        return -1;
}


sub setCell {
    my ($self, $col, $row, $tileIndex) = @_;
    return $self->SUPER::setCell(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::setCell');
}


sub getHalfWidth {
    my ($self) = @_;
    return $self->SUPER::getHalfWidth(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getHalfWidth');
        return $self->{halfWidth};
}


sub getHalfHeight {
    my ($self) = @_;
    return $self->SUPER::getHalfHeight(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getHalfHeight');
        return $self->{halfHeight};
}


sub getDataId {
    my ($self) = @_;
    return $self->SUPER::getDataId(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getDataId');
        return $self->{dataId};
}


sub getHalfCellWidth {
    my ($self) = @_;
    return $self->SUPER::getHalfCellWidth(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getHalfCellWidth');
        return $self->{halfCellWidth};
}


sub getHalfCellHeight {
    my ($self) = @_;
    return $self->SUPER::getHalfCellHeight(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getHalfCellHeight');
        return $self->{halfCellHeight};
}


sub isOnTileLayer {
    my ($self, $column, $row) = @_;
    return $self->SUPER::isOnTileLayer(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::isOnTileLayer');
        if ($self->getColumns() > $column && $self->getRows() > $row && $row >= 0 && $column >= 0) {
            return 1;
        } else {
            return 0;
        }
}


sub getAnimatedTile {
    my ($self, $animationTileIndex) = @_;
    return $self->SUPER::getAnimatedTile(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getAnimatedTile');
        return $animationTileIndex;
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::graphics::paint::PaintableInterface ();
use org::allbinary::layer::Layer ();
use org::allbinary::layer::NamedInterface ();
# lazy: use org::allbinary::string::CommonStrings ();

1;

