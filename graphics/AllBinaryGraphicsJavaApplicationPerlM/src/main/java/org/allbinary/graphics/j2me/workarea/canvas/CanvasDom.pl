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

package org::allbinary::graphics::j2me::workarea::canvas::CanvasDom;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

our $FRAME = "frame";
our $ROTATE = "rotate";
our $SIZE = "size";
our $X = "X";
our $Y = "Y";
our $ZOOM = "zoom";
our $GRID = "grid";
our $ENABLED = "enabled";
our $POSSIBLE = "possible";
our $GRAPHICITEMS = "graphicItems";
our $REAL_SIZE = "realSize";

sub _init_fields {
    my ($self) = @_;
    $self->{graphicsStrings} = ($java::lang::Object::jloaded{'org::allbinary::graphics::GraphicsStrings'} // java::lang::Object::jload('org::allbinary::graphics::GraphicsStrings'))->getInstance();
    $self->{graphicItemHashMap} = undef unless exists $self->{graphicItemHashMap};
    $self->{angle} = 0.0 unless exists $self->{angle};
    $self->{dimension} = undef unless exists $self->{dimension};
    $self->{grid} = undef unless exists $self->{grid};
}

sub new {
    my ($class, @arguments) = @_;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    die "No constructor of CanvasDom takes " . scalar(@arguments) . " arguments";
}

sub _new1 {
    my ($class, @arguments) = @_;
    return _new1_1($class, @arguments) if 1 && (!defined($arguments[0]) || UNIVERSAL::isa($arguments[0], 'org::w3c::dom::Node'));
    return _new1_2($class, @arguments);
}


sub _new1_1 {
    my ($class, $canvasNode) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{grid} = ($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::workarea::canvas::Grid'} // java::lang::Object::jload('org::allbinary::graphics::j2me::workarea::canvas::Grid'))->new();
        do { my $jo = $self->{grid}; $jo->{grid} = ($java::lang::Object::jloaded{'org::allbinary::graphics::PointFactory'} // java::lang::Object::jload('org::allbinary::graphics::PointFactory'))->getInstance()->createXY(0, 0) };
        $self->{dimension} = ($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::workarea::canvas::IntegerDimension'} // java::lang::Object::jload('org::allbinary::graphics::j2me::workarea::canvas::IntegerDimension'))->new(0, 0);
        my $name = $canvasNode->getNodeName();
        if (($name cmp $org::allbinary::graphics::j2me::workarea::canvas::CanvasDom::FRAME) == 0) {
            $self->{graphicItemHashMap} = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
            my $angleNode = ($java::lang::Object::jloaded{'org::allbinary::dom::DomHelper'} // java::lang::Object::jload('org::allbinary::dom::DomHelper'))->getInstance()->searchNodeList_jsig_String_NodeList($org::allbinary::graphics::j2me::workarea::canvas::CanvasDom::ROTATE, $canvasNode->getChildNodes());
            my $angleTextNode = $angleNode->getFirstChild();
            my $angle = ($angleTextNode->getNodeValue() // java::lang::Object::jnpe());
            $self->setAngle($angle);
            my $sizeNode = ($java::lang::Object::jloaded{'org::allbinary::dom::DomHelper'} // java::lang::Object::jload('org::allbinary::dom::DomHelper'))->getInstance()->searchNodeList_jsig_String_NodeList($org::allbinary::graphics::j2me::workarea::canvas::CanvasDom::SIZE, $canvasNode->getChildNodes());
            my $xNode = ($java::lang::Object::jloaded{'org::allbinary::dom::DomHelper'} // java::lang::Object::jload('org::allbinary::dom::DomHelper'))->getInstance()->searchNodeList_jsig_String_NodeList($org::allbinary::graphics::j2me::workarea::canvas::CanvasDom::X, $sizeNode->getChildNodes());
            my $xTextNode = $xNode->getFirstChild();
            my $x = int($xTextNode->getNodeValue() // java::lang::Object::jnpe());
            my $yNode = ($java::lang::Object::jloaded{'org::allbinary::dom::DomHelper'} // java::lang::Object::jload('org::allbinary::dom::DomHelper'))->getInstance()->searchNodeList_jsig_String_NodeList($org::allbinary::graphics::j2me::workarea::canvas::CanvasDom::Y, $sizeNode->getChildNodes());
            my $yTextNode = $yNode->getFirstChild();
            my $y = int($yTextNode->getNodeValue() // java::lang::Object::jnpe());
            $self->setWorkArea($x, $y);
            my $zoomNode = ($java::lang::Object::jloaded{'org::allbinary::dom::DomHelper'} // java::lang::Object::jload('org::allbinary::dom::DomHelper'))->getInstance()->searchNodeList_jsig_String_NodeList($org::allbinary::graphics::j2me::workarea::canvas::CanvasDom::ZOOM, $canvasNode->getChildNodes());
            my $zoomTextNode = $zoomNode->getFirstChild();
            $self->{grid}->setZoom(int($zoomTextNode->getNodeValue() // java::lang::Object::jnpe()));
            my $gridNode = ($java::lang::Object::jloaded{'org::allbinary::dom::DomHelper'} // java::lang::Object::jload('org::allbinary::dom::DomHelper'))->getInstance()->searchNodeList_jsig_String_NodeList($org::allbinary::graphics::j2me::workarea::canvas::CanvasDom::GRID, $canvasNode->getChildNodes());
            my $gridSizeNode = ($java::lang::Object::jloaded{'org::allbinary::dom::DomHelper'} // java::lang::Object::jload('org::allbinary::dom::DomHelper'))->getInstance()->searchNodeList_jsig_String_NodeList($org::allbinary::graphics::j2me::workarea::canvas::CanvasDom::SIZE, $gridNode->getChildNodes());
            my $gridXNode = ($java::lang::Object::jloaded{'org::allbinary::dom::DomHelper'} // java::lang::Object::jload('org::allbinary::dom::DomHelper'))->getInstance()->searchNodeList_jsig_String_NodeList($org::allbinary::graphics::j2me::workarea::canvas::CanvasDom::X, $gridSizeNode->getChildNodes());
            my $gridXTextNode = $gridXNode->getFirstChild();
            my $gridX = int($gridXTextNode->getNodeValue() // java::lang::Object::jnpe());
            my $gridYNode = ($java::lang::Object::jloaded{'org::allbinary::dom::DomHelper'} // java::lang::Object::jload('org::allbinary::dom::DomHelper'))->getInstance()->searchNodeList_jsig_String_NodeList($org::allbinary::graphics::j2me::workarea::canvas::CanvasDom::Y, $gridSizeNode->getChildNodes());
            my $gridYTextNode = $gridYNode->getFirstChild();
            my $gridY = int($gridYTextNode->getNodeValue() // java::lang::Object::jnpe());
            $self->setGrid($gridX, $gridY);
            my $enableNode = ($java::lang::Object::jloaded{'org::allbinary::dom::DomHelper'} // java::lang::Object::jload('org::allbinary::dom::DomHelper'))->getInstance()->searchNodeList_jsig_String_NodeList($org::allbinary::graphics::j2me::workarea::canvas::CanvasDom::ENABLED, $gridNode->getChildNodes());
            my $enableTextNode = $enableNode->getFirstChild();
            $self->{grid}->showGrid(($enableTextNode->getNodeValue() // java::lang::Object::jnpe()));
            my $possibleNode = ($java::lang::Object::jloaded{'org::allbinary::dom::DomHelper'} // java::lang::Object::jload('org::allbinary::dom::DomHelper'))->getInstance()->searchNodeList_jsig_String_NodeList($org::allbinary::graphics::j2me::workarea::canvas::CanvasDom::POSSIBLE, $gridNode->getChildNodes());
            my $possibleTextNode = $possibleNode->getFirstChild();
            do { my $jo = $self->{grid}; $jo->{isGridPossible} = ($possibleTextNode->getNodeValue() // java::lang::Object::jnpe()) };
            my $graphicItemNodeList = ($java::lang::Object::jloaded{'org::allbinary::dom::DomHelper'} // java::lang::Object::jload('org::allbinary::dom::DomHelper'))->getInstance()->getChildrenWithoutTextNodes($org::allbinary::graphics::j2me::workarea::canvas::CanvasDom::GRAPHICITEMS, $canvasNode->getChildNodes());
            if (defined($graphicItemNodeList)) {
                $self->{graphicItemHashMap} = ($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::workarea::tools::GraphicItemFactory'} // java::lang::Object::jload('org::allbinary::graphics::j2me::workarea::tools::GraphicItemFactory'))->getInstance()->getInstance_jsig_BasicArrayList($graphicItemNodeList);
            }
        } else {
            die java::lang::Throwable::jnew('java::lang::Exception', "Frame Element Not Found but Found: " . ($name // 'null'));
        }
    return $self;
}


sub _new1_2 {
    my ($class, $canvasJPanel) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{angle} = $canvasJPanel->getAngle();
        $self->{graphicItemHashMap} = $canvasJPanel->getGraphicItemHashMap();
        $self->{dimension} = $canvasJPanel->getCanvasDimension();
        $self->{grid} = ($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::workarea::canvas::Grid'} // java::lang::Object::jload('org::allbinary::graphics::j2me::workarea::canvas::Grid'))->new($canvasJPanel->getGrid());
        $self->{angle} = $canvasJPanel->getAngle();
    return $self;
}


sub getAngle {
    my ($self) = @_;
        return $self->{angle};
}


sub getGraphicItemHashMap {
    my ($self) = @_;
        return $self->{graphicItemHashMap};
}


sub setAngle {
    my ($self, $angle) = @_;
        $self->{angle} = $angle;
}


# throws Exception
sub setWorkArea {
    my ($self, $x, $y) = @_;
        $self->setDimension(($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::workarea::canvas::IntegerDimension'} // java::lang::Object::jload('org::allbinary::graphics::j2me::workarea::canvas::IntegerDimension'))->new($x, $y));
}


# throws Exception
sub setGrid {
    my ($self, $gridX, $gridY) = @_;
        do { my $jo = $self->{grid}; $jo->{grid} = ($java::lang::Object::jloaded{'org::allbinary::graphics::PointFactory'} // java::lang::Object::jload('org::allbinary::graphics::PointFactory'))->getInstance()->createXY($gridX, $gridY) };
}


sub getPointNode {
    my ($self, $point, $pointName) = @_;
        my $document = ($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::workarea::WorkAreaJPanel'} // java::lang::Object::jload('org::allbinary::graphics::j2me::workarea::WorkAreaJPanel'))->getDocument();
        my $pointNode = $document->createElement($pointName);
        my $xNode = $document->createElement($org::allbinary::graphics::j2me::workarea::canvas::CanvasDom::X);
        my $xTextNode = $document->createTextNode(("" . ($point->getX())));
        $xNode->appendChild($xTextNode);
        my $yNode = $document->createElement($org::allbinary::graphics::j2me::workarea::canvas::CanvasDom::Y);
        my $yTextNode = $document->createTextNode(("" . ($point->getY())));
        $yNode->appendChild($yTextNode);
        $pointNode->appendChild($xNode);
        $pointNode->appendChild($yNode);
        return $pointNode;
}


# throws Exception
sub toDom {
    my ($self) = @_;
        my $document = ($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::workarea::WorkAreaJPanel'} // java::lang::Object::jload('org::allbinary::graphics::j2me::workarea::WorkAreaJPanel'))->getDocument();
        my $frameNode = $document->createElement($org::allbinary::graphics::j2me::workarea::canvas::CanvasDom::FRAME);
        my $angleNode = $document->createElement($org::allbinary::graphics::j2me::workarea::canvas::CanvasDom::ROTATE);
        my $angleTextNode = $document->createTextNode(("" . ($self->getAngle())));
        $angleNode->appendChild($angleTextNode);
        my $sizeNode = $self->getPointNode(($java::lang::Object::jloaded{'org::allbinary::graphics::PointFactory'} // java::lang::Object::jload('org::allbinary::graphics::PointFactory'))->getInstance()->createXY($self->getDimension()->getWidth(), $self->getDimension()->getHeight()), $org::allbinary::graphics::j2me::workarea::canvas::CanvasDom::SIZE);
        my $zoomNode = $document->createElement($org::allbinary::graphics::j2me::workarea::canvas::CanvasDom::ZOOM);
        my $zoomTextNode = $document->createTextNode(("" . ($self->getGrid()->getZoom())));
        $zoomNode->appendChild($zoomTextNode);
        my $gridNode = $document->createElement($org::allbinary::graphics::j2me::workarea::canvas::CanvasDom::GRID);
        my $gridSizeNode = $self->getPointNode($self->getGrid()->{grid}, $org::allbinary::graphics::j2me::workarea::canvas::CanvasDom::SIZE);
        $gridNode->appendChild($gridSizeNode);
        my $enableNode = $document->createElement($org::allbinary::graphics::j2me::workarea::canvas::CanvasDom::ENABLED);
        my $enableTextNode = $document->createTextNode(($self->getGrid()->isGridOn() ? "true" : "false"));
        $enableNode->appendChild($enableTextNode);
        $gridNode->appendChild($enableNode);
        my $possibleNode = $document->createElement($org::allbinary::graphics::j2me::workarea::canvas::CanvasDom::POSSIBLE);
        my $possibleTextNode = $document->createTextNode(($self->getGrid()->isGridPossible() ? "true" : "false"));
        $possibleNode->appendChild($possibleTextNode);
        $gridNode->appendChild($possibleNode);
        my $realSizeNode = $document->createElement($REAL_SIZE);
        my $vectorCenterGenerator = ($java::lang::Object::jloaded{'org::allbinary::animation::vector::VectorCenterGenerator'} // java::lang::Object::jload('org::allbinary::animation::vector::VectorCenterGenerator'))->new();
        $vectorCenterGenerator->calculate($self->getGraphicItemHashMap());
        my $widthNode = $document->createElement($self->{graphicsStrings}->{WIDTH});
        my $widthTextNode = $document->createTextNode(("" . ($vectorCenterGenerator->getWidth())));
        $widthNode->appendChild($widthTextNode);
        $realSizeNode->appendChild($widthNode);
        my $heightNode = $document->createElement($self->{graphicsStrings}->{HEIGHT});
        my $heightTextNode = $document->createTextNode(("" . ($vectorCenterGenerator->getHeight())));
        $heightNode->appendChild($heightTextNode);
        $realSizeNode->appendChild($heightNode);
        $frameNode->appendChild($angleNode);
        $frameNode->appendChild($sizeNode);
        $frameNode->appendChild($zoomNode);
        $frameNode->appendChild($gridNode);
        $frameNode->appendChild($realSizeNode);
        my $graphicItemNode = $document->createElement($org::allbinary::graphics::j2me::workarea::canvas::CanvasDom::GRAPHICITEMS);
        my $graphicItemArray = $self->getGraphicItemHashMap()->keySet()->toArray();
        my $size = scalar(@{$graphicItemArray});
        for (my $index = 0; $index < $size; $index++) {
            my $item = $self->{graphicItemHashMap}->get($graphicItemArray->[$index]);
            if (($item->getName() // "\x{110000}") eq (($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::workarea::tools::LinesGraphicItem'} // java::lang::Object::jload('org::allbinary::graphics::j2me::workarea::tools::LinesGraphicItem'))->getStaticName() // "\x{110000}")) {
                if ($item->isValid()) {
                    $graphicItemNode->appendChild($item->toDom($self));
                }
            }
        }
        $frameNode->appendChild($graphicItemNode);
        return $frameNode;
}


sub getDimension {
    my ($self) = @_;
        return $self->{dimension};
}


sub setDimension {
    my ($self, $dimension) = @_;
        $self->{dimension} = $dimension;
}


sub getGrid {
    my ($self) = @_;
        return $self->{grid};
}

use java::lang::Object ();
use java::util::HashMap ();
# lazy: use org::allbinary::animation::vector::VectorCenterGenerator ();
# lazy: use org::allbinary::dom::DomHelper ();
# lazy: use org::allbinary::graphics::GPoint ();
# lazy: use org::allbinary::graphics::GraphicsStrings ();
# lazy: use org::allbinary::graphics::PointFactory ();
# lazy: use org::allbinary::graphics::j2me::workarea::WorkAreaJPanel ();
# lazy: use org::allbinary::graphics::j2me::workarea::tools::GraphicItemFactory ();
# lazy: use org::allbinary::graphics::j2me::workarea::tools::GraphicItemInterface ();
# lazy: use org::allbinary::graphics::j2me::workarea::tools::LinesGraphicItem ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::w3c::dom::Node ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::allbinary::graphics::j2me::workarea::canvas::Grid ();
# lazy: use org::allbinary::graphics::j2me::workarea::canvas::IntegerDimension ();

1;

