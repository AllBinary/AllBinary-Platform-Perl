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

package org::allbinary::graphics::j2me::workarea::tools::LinesGraphicItem;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use parent -norequire,'java::lang::Object','org::allbinary::graphics::j2me::workarea::tools::GraphicItemInterface';

our $RECT = "rect";
our $ARC = "arc";
our $STRING = "string";
our $CHAR = "char";
our $IMAGE = "image";
our $item = 0;
our $NAME = "Line Tool";

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{gameInputStrings} = ($java::lang::Object::jloaded{'org::allbinary::game::input::GameInputStrings'} // java::lang::Object::jload('org::allbinary::game::input::GameInputStrings'))->getInstance();
    $self->{treeNode} = undef unless exists $self->{treeNode};
    $self->{pointTreeNodeVector} = undef unless exists $self->{pointTreeNodeVector};
    $self->{currentMousePoint} = undef unless exists $self->{currentMousePoint};
    $self->{fulcrumPoint} = undef unless exists $self->{fulcrumPoint};
    $self->{active} = 0;
    $self->{theta} = 0.0;
    $self->{color} = 'java::awt::Color'->new(int(($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{WHITE} // java::lang::Object::jnpe()));
    $self->{points} = undef unless exists $self->{points};
}

sub new {
    my ($class, @arguments) = @_;
    return _new0($class, @arguments) if scalar(@arguments) == 0;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    die "No constructor of LinesGraphicItem takes " . scalar(@arguments) . " arguments";
}


sub _new0 {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{points} = ($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::workarea::tools::Points'} // java::lang::Object::jload('org::allbinary::graphics::j2me::workarea::tools::Points'))->new();
        try {
            $self->init();
            $self->{active} = 1;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{CONSTRUCTOR}, $e);
            } else { die $jexception; }}
    return $self;
}


sub _new1 {
    my ($class, $linesNode) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{points} = ($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::workarea::tools::Points'} // java::lang::Object::jload('org::allbinary::graphics::j2me::workarea::tools::Points'))->new();
        $self->init();
        $self->{active} = 0;
        my $lineNodes = ($java::lang::Object::jloaded{'org::allbinary::dom::DomHelper'} // java::lang::Object::jload('org::allbinary::dom::DomHelper'))->getInstance()->getWithoutTextNodes($linesNode->getChildNodes());
        my $numberOfLines = $lineNodes->size();
        for (my $index = 0; $index < $numberOfLines; $index++) {
            my $lineNode = $lineNodes->get($index);
            my $pointNodes = ($java::lang::Object::jloaded{'org::allbinary::dom::DomHelper'} // java::lang::Object::jload('org::allbinary::dom::DomHelper'))->getInstance()->getWithoutTextNodes($lineNode->getChildNodes());
            my $pointOneNode = ($java::lang::Object::jloaded{'org::allbinary::dom::DomHelper'} // java::lang::Object::jload('org::allbinary::dom::DomHelper'))->getInstance()->searchNodeList_jsig_String_BasicArrayList(($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::workarea::tools::PointsDomUtil'} // java::lang::Object::jload('org::allbinary::graphics::j2me::workarea::tools::PointsDomUtil'))->getInstance()->{POINTONE}, $pointNodes);
            $self->addPoint_jsig_NodeList($pointOneNode->getChildNodes());
            if ($index == (((($numberOfLines - 1) & 4294967295) ^ 2147483648) - 2147483648)) {
                my $pointTwoNode = ($java::lang::Object::jloaded{'org::allbinary::dom::DomHelper'} // java::lang::Object::jload('org::allbinary::dom::DomHelper'))->getInstance()->searchNodeList_jsig_String_BasicArrayList(($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::workarea::tools::PointsDomUtil'} // java::lang::Object::jload('org::allbinary::graphics::j2me::workarea::tools::PointsDomUtil'))->getInstance()->{POINTTWO}, $pointNodes);
                $self->addPoint_jsig_NodeList($pointTwoNode->getChildNodes());
            }
        }
        if ($numberOfLines == 0) {
            die java::lang::Throwable::jnew('java::lang::Exception', "Lines node does not contain a line");
        }
    return $self;
}


# throws Exception
sub init {
    my ($self) = @_;
        $self->{treeNode} = 'javax::swing::tree::DefaultMutableTreeNode'->new((($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::workarea::tools::PointsDomUtil'} // java::lang::Object::jload('org::allbinary::graphics::j2me::workarea::tools::PointsDomUtil'))->getInstance()->{LINES} // 'null') . ($org::allbinary::graphics::j2me::workarea::tools::LinesGraphicItem::item // 'null'));
        $org::allbinary::graphics::j2me::workarea::tools::LinesGraphicItem::item++;
        $self->{points}->init();
        $self->{pointTreeNodeVector} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        $self->{fulcrumPoint} = ($java::lang::Object::jloaded{'org::allbinary::graphics::PointFactory'} // java::lang::Object::jload('org::allbinary::graphics::PointFactory'))->getInstance()->createXY(0, 0);
}


# throws Exception
sub translate {
    my ($self, $x, $y) = @_;
        ($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::StatusFactory'} // java::lang::Object::jload('org::allbinary::graphics::j2me::StatusFactory'))->getInstance()->setStatus("Translating: " . ($self->{points}->getPoints() // 'null'));
        my $basicGraphicsPipeline = ($java::lang::Object::jloaded{'org::allbinary::graphics::pipeline::BasicGraphicsPipeline'} // java::lang::Object::jload('org::allbinary::graphics::pipeline::BasicGraphicsPipeline'))->new($self->{points}->getPoints());
        $basicGraphicsPipeline->translate($x, $y);
        $self->{points} = ($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::workarea::tools::Points'} // java::lang::Object::jload('org::allbinary::graphics::j2me::workarea::tools::Points'))->new();
        $self->{points}->addPoints($basicGraphicsPipeline->getMatrix());
}


sub setRotate {
    my ($self, $theta) = @_;
        while ($theta > 2 * 3.141592653589793) {
            $theta -= 2 * 3.141592653589793;
        }
        while ($theta < 0.0) {
            $theta += 2 * 3.141592653589793;
        }
        $self->{theta} = $theta;
}


sub addRotate {
    my ($self, $theta) = @_;
        $self->setRotate($self->{theta} + $theta);
}


sub setAngle {
    my ($self, $angle) = @_;
        $self->setRotate((($angle) * 3.14159265358979 / 180));
}


sub addAngle {
    my ($self, $angle) = @_;
        $self->setRotate($self->{theta} + (($angle) * 3.14159265358979 / 180));
}


sub getTreeNode {
    my ($self) = @_;
        return $self->{treeNode};
}


sub getName {
    my ($self) = @_;
        return $org::allbinary::graphics::j2me::workarea::tools::LinesGraphicItem::NAME;
}


sub getStaticName {
    my ($class) = @_;
        return $org::allbinary::graphics::j2me::workarea::tools::LinesGraphicItem::NAME;
}


# throws Exception
sub addPoint_j1_1 {
    my ($self, $pointNodes) = @_;
        my $list = ($java::lang::Object::jloaded{'org::allbinary::dom::DomHelper'} // java::lang::Object::jload('org::allbinary::dom::DomHelper'))->getInstance()->getWithoutTextNodes($pointNodes);
        my $xNode = ($java::lang::Object::jloaded{'org::allbinary::dom::DomHelper'} // java::lang::Object::jload('org::allbinary::dom::DomHelper'))->getInstance()->searchNodeList_jsig_String_BasicArrayList(($java::lang::Object::jloaded{'org::allbinary::math::PositionStrings'} // java::lang::Object::jload('org::allbinary::math::PositionStrings'))->getInstance()->{X}, $list);
        my $xTextNode = $xNode->getFirstChild();
        my $xInteger = $xTextNode->getNodeValue();
        my $yNode = ($java::lang::Object::jloaded{'org::allbinary::dom::DomHelper'} // java::lang::Object::jload('org::allbinary::dom::DomHelper'))->getInstance()->searchNodeList_jsig_String_BasicArrayList(($java::lang::Object::jloaded{'org::allbinary::math::PositionStrings'} // java::lang::Object::jload('org::allbinary::math::PositionStrings'))->getInstance()->{Y}, $list);
        my $yTextNode = $yNode->getFirstChild();
        my $yInteger = $yTextNode->getNodeValue();
        my $point = ($java::lang::Object::jloaded{'org::allbinary::graphics::PointFactory'} // java::lang::Object::jload('org::allbinary::graphics::PointFactory'))->getInstance()->createXY(int($xInteger // java::lang::Object::jnpe()), int($yInteger // java::lang::Object::jnpe()));
        $self->addPoint_jsig_GPoint($point);
}
BEGIN { *addPoint_jsig_NodeList = \&addPoint_j1_1; }


sub addPoint_j1_2 {
    my ($self, $point) = @_;
        $self->{points}->getPoints()->add($point);
        $self->{logUtil}->putF(java::lang::Object::jstring($point), $self, "addPoint");
        $self->{pointTreeNodeVector}->add('javax::swing::tree::DefaultMutableTreeNode'->new(java::lang::Object::jstring($point)));
        $self->{treeNode}->add($self->{pointTreeNodeVector}->get((((($self->{pointTreeNodeVector}->size() - 1) & 4294967295) ^ 2147483648) - 2147483648)));
}
BEGIN { *addPoint_jsig_GPoint = \&addPoint_j1_2; }

sub addPoint {
    my ($invocant, @arguments) = @_;
    return addPoint_j1($invocant, @arguments) if scalar(@arguments) == 1;
    die "No method addPoint takes " . scalar(@arguments) . " arguments";
}

sub addPoint_j1 {
    my ($invocant, @arguments) = @_;
    return addPoint_j1_1($invocant, @arguments) if 1 && (!defined($arguments[0]) || UNIVERSAL::isa($arguments[0], 'org::w3c::dom::NodeList'));
    return addPoint_j1_2($invocant, @arguments);
}


sub removePoint {
    my ($self) = @_;
        my $point = undef;
        if ($self->{points}->getSize() > 0) {
            my $lastPoint = (((($self->{points}->getSize() - 1) & 4294967295) ^ 2147483648) - 2147483648);
            $point = $self->{points}->getPoints()->removeAt($lastPoint);
            my $index = (((($self->{pointTreeNodeVector}->size() - 1) & 4294967295) ^ 2147483648) - 2147483648);
            if ($index > 0) {
                $self->{treeNode}->remove($self->{pointTreeNodeVector}->get($index));
                $self->{pointTreeNodeVector}->remove($index);
            }
        }
        return $point;
}


sub isActive {
    my ($self) = @_;
        return $self->{active};
}


sub deactivate {
    my ($self) = @_;
        $self->{active} = 0;
}


sub activate {
    my ($self) = @_;
        $self->{active} = 1;
}


# throws Exception
sub duplicatePoints {
    my ($self, $list) = @_;
        my $size = $list->size();
        for (my $index = 0; $index < $size; $index++) {
            my $point = $list->get($index);
            if (defined($point)) {
                $self->{points}->getPoints()->add(($java::lang::Object::jloaded{'org::allbinary::graphics::PointFactory'} // java::lang::Object::jload('org::allbinary::graphics::PointFactory'))->getInstance()->createXY($point->getX(), $point->getY()));
                $self->{pointTreeNodeVector}->add('javax::swing::tree::DefaultMutableTreeNode'->new(java::lang::Object::jstring($point)));
                $self->{treeNode}->add($self->{pointTreeNodeVector}->get((((($self->{pointTreeNodeVector}->size() - 1) & 4294967295) ^ 2147483648) - 2147483648)));
            }
        }
}


# throws Exception
sub duplicate {
    my ($self) = @_;
        my $linesGraphicItem = 'org::allbinary::graphics::j2me::workarea::tools::LinesGraphicItem'->new();
        $linesGraphicItem->duplicatePoints($self->{points}->getPoints());
        $linesGraphicItem->deactivate();
        return $linesGraphicItem;
}


sub getAngle {
    my ($self) = @_;
        return (($self->{theta}) * 180 / 3.14159265358979);
}


sub setFulcrumPoint {
    my ($self, $point) = @_;
        $self->{fulcrumPoint} = $point;
}


sub paint {
    my ($self, $g, $canvasAngle, $dimension, $x, $y) = @_;
        try {
            my $graphics = $g;
            $graphics->setColor($self->getColor());
            $graphics->setStroke('java::awt::BasicStroke'->new($x));
            if ($self->isActive() && defined($self->{currentMousePoint})) {
                $self->{points}->getPoints()->add($self->{currentMousePoint});
            }
            my $tempPointVector = ($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::workarea::tools::PointsUtil'} // java::lang::Object::jload('org::allbinary::graphics::j2me::workarea::tools::PointsUtil'))->getInstance()->doTransforms($self->{points}->getPoints(), $canvasAngle, ($java::lang::Object::jloaded{'org::allbinary::graphics::PointFactory'} // java::lang::Object::jload('org::allbinary::graphics::PointFactory'))->getInstance()->createXY($dimension->getWidth(), $dimension->getHeight()));
            if ($self->isActive() && defined($self->{currentMousePoint})) {
                $self->{currentMousePoint} = $self->{points}->getPoints()->removeAt((((($self->{points}->getSize() - 1) & 4294967295) ^ 2147483648) - 2147483648));
            }
            my $size = $tempPointVector->size();
            my $firstPoint = undef;
            if ($size > 0) {
                $firstPoint = $tempPointVector->get(0);
            }
            for (my $index = 1; $index < $size; $index++) {
                my $secondPoint = $tempPointVector->get($index);
                $graphics->drawLine(((((((((($firstPoint->getX() * $x) & 4294967295) ^ 2147483648) - 2147483648)) - (int($x / 4))) & 4294967295) ^ 2147483648) - 2147483648), ((((((((($firstPoint->getY() * $y) & 4294967295) ^ 2147483648) - 2147483648)) - (int($y / 4))) & 4294967295) ^ 2147483648) - 2147483648), ((((((((($secondPoint->getX() * $x) & 4294967295) ^ 2147483648) - 2147483648)) - (int($x / 4))) & 4294967295) ^ 2147483648) - 2147483648), ((((((((($secondPoint->getY() * $y) & 4294967295) ^ 2147483648) - 2147483648)) - (int($y / 4))) & 4294967295) ^ 2147483648) - 2147483648));
                $firstPoint = $secondPoint;
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "mouseMoved", $e);
            } else { die $jexception; }}
}


# throws Exception
sub toDom {
    my ($self, $canvasDom) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::workarea::tools::PointsDomUtil'} // java::lang::Object::jload('org::allbinary::graphics::j2me::workarea::tools::PointsDomUtil'))->getInstance()->toDom($canvasDom, $self->{points}->getPoints());
}


sub isValid {
    my ($self) = @_;
        return $self->{points}->isValid();
}


sub getPointsInterface {
    my ($self) = @_;
        return $self->{points};
}


sub setPointsInterface {
    my ($self, $points) = @_;
        $self->{points} = $points;
}


sub getColor {
    my ($self) = @_;
        return $self->{color};
}


sub setColor {
    my ($self, $color) = @_;
        $self->{color} = $color;
}


sub mouseClicked {
    my ($self, $mouseEvent, $x, $y) = @_;
        try {
            my $mousePoint = ($java::lang::Object::jloaded{'org::allbinary::graphics::PointFactory'} // java::lang::Object::jload('org::allbinary::graphics::PointFactory'))->getInstance()->createXY($mouseEvent->getPoint()->{x}, $mouseEvent->getPoint()->{y});
            if (java::lang::Object::jsame(($mouseEvent->getModifiers() & $mouseEvent->{BUTTON1_MASK}), $mouseEvent->{BUTTON1_MASK})
            ) {
                my $point = ($java::lang::Object::jloaded{'org::allbinary::graphics::PointFactory'} // java::lang::Object::jload('org::allbinary::graphics::PointFactory'))->getInstance()->createXY(((((int($mousePoint->getX() / $x)) & 4294967295) ^ 2147483648) - 2147483648), ((((int($mousePoint->getY() / $y)) & 4294967295) ^ 2147483648) - 2147483648));
                ($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::StatusFactory'} // java::lang::Object::jload('org::allbinary::graphics::j2me::StatusFactory'))->getInstance()->setStatus("Line Point Added: " . (java::lang::Object::jstring($point) // 'null'));
                $self->addPoint_jsig_GPoint($point);
            } elsif (java::lang::Object::jsame(($mouseEvent->getModifiers() & $mouseEvent->{BUTTON3_MASK}), $mouseEvent->{BUTTON3_MASK})
            ) {
                ($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::StatusFactory'} // java::lang::Object::jload('org::allbinary::graphics::j2me::StatusFactory'))->getInstance()->setStatus("Line Point Removed");
                $self->removePoint();
            }
            $self->{currentMousePoint} = $mousePoint;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "mouseMoved", $e);
            } else { die $jexception; }}
}


sub mouseEntered {
    my ($self, $mouseEvent) = @_;
}


sub mouseExited {
    my ($self, $mouseEvent) = @_;
}


sub mousePressed {
    my ($self, $mouseEvent, $xPixelsPerCell, $yPixelsPerCell) = @_;
}


sub mouseReleased {
    my ($self, $mouseEvent, $xPixelsPerCell, $yPixelsPerCell) = @_;
}


sub mouseDragged {
    my ($self, $mouseEvent, $xPixelsPerCell, $yPixelsPerCell) = @_;
}


sub mouseMoved {
    my ($self, $mouseEvent, $x, $y) = @_;
        try {
            my $mousePoint = ($java::lang::Object::jloaded{'org::allbinary::graphics::PointFactory'} // java::lang::Object::jload('org::allbinary::graphics::PointFactory'))->getInstance()->createXY($mouseEvent->getPoint()->{x}, $mouseEvent->getPoint()->{y});
            my $point = ($java::lang::Object::jloaded{'org::allbinary::graphics::PointFactory'} // java::lang::Object::jload('org::allbinary::graphics::PointFactory'))->getInstance()->createXY(((((int($mousePoint->getX() / $x)) & 4294967295) ^ 2147483648) - 2147483648), ((((int($mousePoint->getY() / $y)) & 4294967295) ^ 2147483648) - 2147483648));
            $self->{currentMousePoint} = $point;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "mouseMoved", $e);
            } else { die $jexception; }}
}


sub keyPressed {
    my ($self, $keyEvent) = @_;
        try {
            my $keyCode = $keyEvent->getKeyCode();
            if ($keyCode == $keyEvent->{VK_ESCAPE}) {
                ($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::StatusFactory'} // java::lang::Object::jload('org::allbinary::graphics::j2me::StatusFactory'))->getInstance()->setStatus("Deactivated");
                $self->deactivate();
            } elsif ($keyCode == $keyEvent->{VK_UP}) {
                $self->translate(0, -1);
            } elsif ($keyCode == $keyEvent->{VK_DOWN}) {
                $self->translate(0, 1);
            } elsif ($keyCode == $keyEvent->{VK_LEFT}) {
                $self->translate(-1, 0);
            } elsif ($keyCode == $keyEvent->{VK_RIGHT}) {
                $self->translate(1, 0);
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{gameInputStrings}->{KEY_PRESSED}, $e);
            } else { die $jexception; }}
}


sub keyReleased {
    my ($self, $keyEvent) = @_;
}


sub keyTyped {
    my ($self, $keyEvent) = @_;
}

use java::lang::Object ();
# use java::awt::Color ();
# use java::awt::Graphics2D ();
# use java::awt::BasicStroke ();
# use java::awt::Graphics ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# use javax::swing::tree::DefaultMutableTreeNode ();
# use javax::swing::tree::MutableTreeNode ();
# lazy: use org::allbinary::dom::DomHelper ();
# lazy: use org::allbinary::game::input::GameInputStrings ();
# lazy: use org::allbinary::graphics::GPoint ();
# lazy: use org::allbinary::graphics::PointFactory ();
# lazy: use org::allbinary::graphics::color::BasicColorFactory ();
# lazy: use org::allbinary::graphics::j2me::StatusFactory ();
# lazy: use org::allbinary::graphics::j2me::workarea::canvas::CanvasDom ();
# lazy: use org::allbinary::graphics::j2me::workarea::canvas::IntegerDimension ();
# lazy: use org::allbinary::graphics::pipeline::BasicGraphicsPipeline ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::math::PositionStrings ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::w3c::dom::Node ();
# lazy: use org::w3c::dom::NodeList ();
# use java::awt::event::KeyEvent ();
# use java::awt::event::MouseEvent ();
use org::allbinary::graphics::j2me::workarea::tools::GraphicItemInterface ();
# lazy: use org::allbinary::graphics::j2me::workarea::tools::Points ();
# lazy: use org::allbinary::graphics::j2me::workarea::tools::PointsDomUtil ();
# lazy: use org::allbinary::graphics::j2me::workarea::tools::PointsUtil ();

1;

