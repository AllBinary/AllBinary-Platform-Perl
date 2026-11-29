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

package org::allbinary::game::layer::AllBinaryJ2METiledLayer;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::layer::AllBinaryTiledLayer';


sub _init_fields {
    my ($self) = @_;
    $self->{tiledLayerP} = undef unless exists $self->{tiledLayerP};
    $self->{debugColor} = undef unless exists $self->{debugColor};
    $self->{font2} = 'javax::microedition::lcdui::Font'->getFont(($javax::microedition::lcdui::Font::FACE_SYSTEM // java::lang::Object::jstatic('javax::microedition::lcdui::Font', 'FACE_SYSTEM')), ($javax::microedition::lcdui::Font::STYLE_PLAIN // java::lang::Object::jstatic('javax::microedition::lcdui::Font', 'STYLE_PLAIN')), 4);
}


sub new {
    my ($class, $dataId, $tiledLayer, $mapTwoDArray, $debugColor) = @_;
    my $self = $class->SUPER::new($dataId, $tiledLayer->getWidth(), $tiledLayer->getHeight(), $tiledLayer->getCellWidth(), $tiledLayer->getCellHeight());
    _init_fields($self);
        # super(...) made $self above
        $self->{tiledLayerP} = $tiledLayer;
        $self->{debugColor} = $debugColor;
        $self->setCells($mapTwoDArray);
    return $self;
}


sub paint {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
        $self->{tiledLayerP}->paint($graphics);
}


sub paintDebug {
    my ($self, $graphics) = @_;
    return $self->SUPER::paintDebug(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paintDebug');
        my $font = $graphics->getFont();
        $graphics->setFont($self->{font2});
        $graphics->setColor($self->{debugColor});
        my $x = $self->{tiledLayerP}->getX();
        my $y = $self->{tiledLayerP}->getY();
        my $firstColumn = 0;
        my $firstRow = 0;
        my $totalColumns = $self->{tiledLayerP}->getColumns();
        my $totalRows = $self->{tiledLayerP}->getRows();
        my $x0 = $x;
        my $tile = 0;
        my $tileHeight = $self->{tiledLayerP}->getCellHeight();
        my $tileWidth = $self->{tiledLayerP}->getCellWidth();
        my $commonSeps = 'org::allbinary::string::CommonSeps'->getInstance();
        my $stringMaker = 'org::allbinary::logic::string::StringMaker'->new();
        for (my $rowIndex = $firstRow; $rowIndex < $totalRows; $rowIndex++, $y += $tileHeight) {
            $x = $x0;
            for (my $columnIndex = $firstColumn; $columnIndex < $totalColumns; $columnIndex++, $x += $tileWidth) {
                $tile = $self->{tiledLayerP}->getCell($columnIndex, $rowIndex);
                if ($tile < 0) {
                    $tile = $self->{tiledLayerP}->getAnimatedTile($tile);
                }
                if ($tile == 0) {
                    next;
                }
                $tile--;
                $stringMaker->delete(0, java::lang::Object::jstring_call($stringMaker, 'length'));
                $graphics->drawString(java::lang::Object::jstring($stringMaker->appendint($columnIndex)->append($commonSeps->{COMMA})->appendint($rowIndex)->append($commonSeps->{COLON})->appendint($tile)), $x + 5, $y + 10, 0);
            }
        }
        $graphics->setFont($font);
}


sub moveDXY {
    my ($self, $dx, $dy) = @_;
    return $self->SUPER::moveDXY(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::moveDXY');
        $self->{tiledLayerP}->move($dx, $dy);
        $self->SUPER::moveDXY(-$dx, -$dy);
}


sub setPosition {
    my ($self, $x, $y, $z) = @_;
    return $self->SUPER::setPosition(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::setPosition');
        $self->{tiledLayerP}->setPosition($x, $y);
        $self->SUPER::setPosition(-$x, -$y, $z);
}


sub getTiledLayer {
    my ($self) = @_;
    return $self->SUPER::getTiledLayer(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTiledLayer');
        return $self->{tiledLayerP};
}


sub getCellWidth {
    my ($self) = @_;
    return $self->SUPER::getCellWidth(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getCellWidth');
        return unpack('l', pack('L', ($self->{tiledLayerP}->getCellWidth()) & 0xffffffff));
}


sub getCellHeight {
    my ($self) = @_;
    return $self->SUPER::getCellHeight(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getCellHeight');
        return unpack('l', pack('L', ($self->{tiledLayerP}->getCellHeight()) & 0xffffffff));
}


sub getCell {
    my ($self, $col, $row) = @_;
    return $self->SUPER::getCell(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::getCell');
        return unpack('l', pack('L', ($self->{tiledLayerP}->getCell($col, $row)) & 0xffffffff));
}


sub getColumns {
    my ($self) = @_;
    return $self->SUPER::getColumns(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getColumns');
        return unpack('l', pack('L', ($self->{tiledLayerP}->getColumns()) & 0xffffffff));
}


sub getRows {
    my ($self) = @_;
    return $self->SUPER::getRows(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getRows');
        return unpack('l', pack('L', ($self->{tiledLayerP}->getRows()) & 0xffffffff));
}


sub setCell {
    my ($self, $col, $row, $index) = @_;
    return $self->SUPER::setCell(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::setCell');
        $self->{tiledLayerP}->setCell($col, $row, $index);
}


sub getAnimatedTile {
    my ($self, $animationTileIndex) = @_;
    return $self->SUPER::getAnimatedTile(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getAnimatedTile');
        return unpack('l', pack('L', ($self->{tiledLayerP}->getAnimatedTile($animationTileIndex)) & 0xffffffff));
}

use java::lang::Object ();
use javax::microedition::lcdui::Font ();
use javax::microedition::lcdui::Graphics ();
use javax::microedition::lcdui::game::TiledLayer ();
use org::allbinary::string::CommonSeps ();
use org::allbinary::logic::string::StringMaker ();
use org::allbinary::game::layer::AllBinaryTiledLayer ();

1;

