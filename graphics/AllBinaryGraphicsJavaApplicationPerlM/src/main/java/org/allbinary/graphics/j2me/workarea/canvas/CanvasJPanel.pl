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

package org::allbinary::graphics::j2me::workarea::canvas::CanvasJPanel;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEventListener';

our $frame = 0;
tie our $gridColor, 'java::lang::LazyStatic', sub { 'java::awt::Color'->new(int('org::allbinary::graphics::color::BasicColorFactory'->getInstance()->{WHITE})) };
tie our $backgroundColor, 'java::lang::LazyStatic', sub { 'java::awt::Color'->new(int('org::allbinary::graphics::color::BasicColorFactory'->getInstance()->{CLEAR_COLOR})) };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = 'org::allbinary::logic::communication::log::LogUtil'->getInstance();
    $self->{guiLog} = 'org::allbinary::logic::communication::log::GuiLog'->getInstance();
    $self->{gameInputStrings} = 'org::allbinary::game::input::GameInputStrings'->getInstance();
    $self->{selectedTool} = undef;
    $self->{graphicItemHashMap} = undef unless exists $self->{graphicItemHashMap};
    $self->{canvasDimension} = undef unless exists $self->{canvasDimension};
    $self->{angle} = 0.0;
    $self->{canvasTreeNode} = undef unless exists $self->{canvasTreeNode};
    $self->{frameLabel} = undef unless exists $self->{frameLabel};
    $self->{workAreaJTreeJPanel} = undef unless exists $self->{workAreaJTreeJPanel};
    $self->{grid} = undef unless exists $self->{grid};
}

sub new {
    my ($class, @arguments) = @_;
    return _new4($class, @arguments) if scalar(@arguments) == 4;
    return _new3($class, @arguments) if scalar(@arguments) == 3;
    die "No constructor of CanvasJPanel takes " . scalar(@arguments) . " arguments";
}


sub _new4 {
    my ($class, $workAreaJTreeJPanel, $dimension, $x, $y) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{grid} = 'org::allbinary::graphics::j2me::workarea::canvas::Grid'->new();
        try {
            $self->{workAreaJTreeJPanel} = $workAreaJTreeJPanel;
            $self->initComponents();
            $self->initMyComponents();
            $self->setSize($dimension);
            $self->setCanvasSize($x, $y);
        } catch ($e) {
            if ('org::allbinary::log::LOGGING'->contains(($org::allbinary::log::LOGGING::GRAPHICSCREATION // java::lang::Object::jstatic('org::allbinary::log::LOGGING', 'GRAPHICSCREATION')))) {
                $self->{guiLog}->put("Constructor Error", $self, "contructor", $e);
            }
        }
    return $self;
}


sub _new3 {
    my ($class, $workAreaJTreeJPanel, $dimension, $canvasDom) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{grid} = 'org::allbinary::graphics::j2me::workarea::canvas::Grid'->new($canvasDom->getGrid());
        try {
            $self->{workAreaJTreeJPanel} = $workAreaJTreeJPanel;
            $self->initComponents();
            $self->initMyComponents();
            $self->setSize($dimension);
            $self->setCanvasSize($canvasDom->getDimension()->getWidth(), $canvasDom->getDimension()->getHeight());
            $self->{graphicItemHashMap} = $canvasDom->getGraphicItemHashMap();
            my $graphicItemArray = $self->{graphicItemHashMap}->keySet()->toArray();
            my $size = scalar(@{$graphicItemArray});
            for (my $index = 0; $index < $size; $index++) {
                my $graphicItemTreeNode = $graphicItemArray->[$index];
                $self->{canvasTreeNode}->add($graphicItemTreeNode);
            }
            $self->repaint();
            $self->setAngle($canvasDom->getAngle());
            $self->{workAreaJTreeJPanel}->updateTree();
            $self->{workAreaJTreeJPanel}->expand();
            $self->{workAreaJTreeJPanel}->repaint();
        } catch ($e) {
            if ('org::allbinary::log::LOGGING'->contains(($org::allbinary::log::LOGGING::GRAPHICSCREATION // java::lang::Object::jstatic('org::allbinary::log::LOGGING', 'GRAPHICSCREATION')))) {
                $self->{guiLog}->put("Constructor Error", $self, "contructor", $e);
            }
        }
    return $self;
}


# throws Exception
sub initMyComponents {
    my ($self) = @_;
    return $self->SUPER::initMyComponents(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::initMyComponents');
        $self->{frameLabel} = 'org::allbinary::graphics::j2me::workarea::canvas::CanvasTreeLabel'->new("FrameLabel" . java::lang::Object::jstring($org::allbinary::graphics::j2me::workarea::canvas::CanvasJPanel::frame));
        $self->{canvasTreeNode} = 'javax::swing::tree::DefaultMutableTreeNode'->new($self->{frameLabel});
        $org::allbinary::graphics::j2me::workarea::canvas::CanvasJPanel::frame++;
        $self->{workAreaJTreeJPanel}->add($self->getTreeNode());
        $self->{graphicItemHashMap} = 'org::allbinary::logic::StdUtil'->getInstance()->createHashMap();
        $self->{grid}->{grid} = 'org::allbinary::graphics::PointFactory'->getInstance()->createXY(0, 0);
        $self->setCanvasDimension('org::allbinary::graphics::j2me::workarea::canvas::IntegerDimension'->new(0, 0));
        $self->{selectedTool} = undef;
        $self->addKeyListener($self);
        $self->addMouseListener($self);
        $self->addMouseMotionListener($self);
        'org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEventService'->addListener($self);
}


sub getTreeNode {
    my ($self) = @_;
    return $self->SUPER::getTreeNode(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTreeNode');
        return $self->{canvasTreeNode};
}


sub initComponents {
    my ($self) = @_;
    return $self->SUPER::initComponents(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::initComponents');
        $self->setLayout('java::awt::GridLayout'->new(1, 1));
}


# throws Exception
sub setCanvasSize {
    my ($self, $x, $y) = @_;
    return $self->SUPER::setCanvasSize(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::setCanvasSize');
        $self->{grid}->{isGridPossible} = 1;
        if ($x <= 0) {
            $self->{grid}->{isGridPossible} = 0;
            die ("X Size Error: " . $x, $self, "setWorkAreaSize");
        }
        if ($y <= 0) {
            $self->{grid}->{isGridPossible} = 0;
            die ("Y Size Error: " . $y, $self, "setWorkAreaSize");
        }
        if ($x > $self->getWidth()) {
            $self->{grid}->{isGridPossible} = 0;
        }
        if ($y > $self->getHeight()) {
            $self->{grid}->{isGridPossible} = 0;
        }
        $self->setCanvasDimension('org::allbinary::graphics::j2me::workarea::canvas::IntegerDimension'->new($x, $y));
        $self->{grid}->{isChanged} = 1;
}


sub setGrid_j1 {
    my ($self, $point) = @_;
        $self->setGrid($point->getX(), $point->getY());
}


sub setGrid_j2 {
    my ($self, $xSize, $ySize) = @_;
        try {
            if ($xSize >= $self->getCanvasDimension()->getWidth() / 2 || $xSize < 1) {
                die ("X Size Error: " . $xSize . " WorkArea X: " . $self->getCanvasDimension()->getWidth(), $self, "setGrid");
            }
            if ($ySize >= $self->getCanvasDimension()->getHeight() / 2 || $ySize < 1) {
                die ("Y Size Error" . $ySize . " WorkArea Y: " . $self->getCanvasDimension()->getHeight(), $self, "setGrid");
            }
            $self->{grid}->{grid} = 'org::allbinary::graphics::PointFactory'->getInstance()->createXY($xSize, $ySize);
            $self->{grid}->{isChanged} = 1;
        } catch ($e) {
        }
}

sub setGrid {
    my ($invocant, @arguments) = @_;
    return setGrid_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return setGrid_j2($invocant, @arguments) if scalar(@arguments) == 2;
    return $invocant->SUPER::setGrid(@arguments) if __PACKAGE__->can('SUPER::setGrid');
    die "No method setGrid takes " . scalar(@arguments) . " arguments";
}


# throws Exception
sub setDefaultGrid {
    my ($self) = @_;
    return $self->SUPER::setDefaultGrid(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::setDefaultGrid');
        my $xPixelsPerWorkAreaPixel = $self->getWidth() / $self->getCanvasDimension()->getWidth();
        my $yPixelsPerWorkAreaPixel = $self->getHeight() / $self->getCanvasDimension()->getHeight();
        $self->setGrid(1, 1);
        $self->{grid}->{isChanged} = 1;
}


sub getAngle {
    my ($self) = @_;
    return $self->SUPER::getAngle(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getAngle');
        return $self->{angle};
}


sub setAngle {
    my ($self, $angle) = @_;
    return $self->SUPER::setAngle(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setAngle');
        $self->{angle} = $angle;
}


sub addAngle {
    my ($self, $angle) = @_;
    return $self->SUPER::addAngle(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::addAngle');
        $self->setAngle($self->{angle} + $angle);
}


sub explodeAll {
    my ($self) = @_;
    return $self->SUPER::explodeAll(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::explodeAll');
        my $newPoints = 'org::allbinary::util::BasicArrayListD'->new();
        my $graphicItemArray = $self->getGraphicItemHashMap()->keySet()->toArray();
        my $size = scalar(@{$graphicItemArray});
        for (my $index = 0; $index < $size; $index++) {
            my $graphicItemNode = $graphicItemArray->[$index];
            my $graphicItem = $self->getGraphicItemHashMap()->get($graphicItemNode);
            if ($graphicItem->getName() eq 'org::allbinary::graphics::j2me::workarea::tools::LinesGraphicItem'->getStaticName()) {
                while ($graphicItem->getPointsInterface()->getSize() > 2) {
                    my $newGraphicItem = 'org::allbinary::graphics::j2me::workarea::tools::GraphicItemFactory'->getInstance()->getInstance($graphicItem->getName())->getInstance($self);
                    my $pointOne = 'org::allbinary::graphics::GPoint'->getInstance($graphicItem->removePoint());
                    my $pointTwo = 'org::allbinary::graphics::GPoint'->getInstance($graphicItem->removePoint());
                    if (defined($pointOne) && defined($pointTwo)) {
                        $newGraphicItem->addPoint($pointOne);
                        $newGraphicItem->addPoint($pointTwo);
                    }
                    $newPoints->add($newGraphicItem);
                }
            }
        }
        my $size2 = $newPoints->size();
        for (my $index = 0; $index < $size2; $index++) {
            my $newGraphicItem = $newPoints->get($index);
            $self->{canvasTreeNode}->add($newGraphicItem->getTreeNode());
            $self->getGraphicItemHashMap()->put($newGraphicItem->getTreeNode(), $newGraphicItem);
        }
        $self->{workAreaJTreeJPanel}->updateTree();
        $self->{workAreaJTreeJPanel}->expand();
        $self->{workAreaJTreeJPanel}->repaint();
}


# throws Exception
sub explode {
    my ($self, $howMuch, $explosionType) = @_;
    return $self->SUPER::explode(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::explode');
        my $graphicItemArray = $self->getGraphicItemHashMap()->keySet()->toArray();
        my $size = scalar(@{$graphicItemArray});
        for (my $index = 0; $index < $size; $index++) {
            my $item = $self->getGraphicItemHashMap()->get($graphicItemArray->[$index]);
            my $basicArrayList = 'org::allbinary::animation::VectorExplosionGenerator'->getInstance()->createList($item->getPointsInterface()->getPoints(), $howMuch, 'org::allbinary::animation::VectorExplosionGenerator'->getInstance()->{RANDOM});
            my $newPoints = 'org::allbinary::graphics::j2me::workarea::tools::Points'->new();
            $newPoints->addPoints($basicArrayList);
            $item->setPointsInterface($newPoints);
            my $angleDelta = 'org::allbinary::graphics::pipeline::RandomRotationFactory'->getInstance()->getNextRandomAngle($howMuch);
            $item->setAngle($angleDelta);
        }
        $self->repaint();
}


# throws Exception
sub mirror {
    my ($self) = @_;
    return $self->SUPER::mirror(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::mirror');
        my $width = $self->getCanvasDimension()->getWidth();
        my $graphicItemArray = $self->getGraphicItemHashMap()->keySet()->toArray();
        my $size = scalar(@{$graphicItemArray});
        for (my $index = 0; $index < $size; $index++) {
            my $item = $self->getGraphicItemHashMap()->get($graphicItemArray->[$index]);
            my $basicArrayList = 'org::allbinary::animation::VectorMirrorGenerator'->getInstance()->getInstance($item->getPointsInterface()->getPoints(), $width);
            my $newPoints = 'org::allbinary::graphics::j2me::workarea::tools::Points'->new();
            $newPoints->addPoints($basicArrayList);
            $item->setPointsInterface($newPoints);
        }
        $self->repaint();
}


# throws Exception
sub center {
    my ($self) = @_;
    return $self->SUPER::center(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::center');
        'org::allbinary::animation::vector::VectorCenterGenerator'->new()->transform($self->getGraphicItemHashMap());
        $self->repaint();
}


sub setNewTool {
    my ($self) = @_;
    return $self->SUPER::setNewTool(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::setNewTool');
        try {
            'org::allbinary::graphics::j2me::StatusFactory'->getInstance()->setStatus("Tool Selected");
            $self->{selectedTool} = 'org::allbinary::graphics::j2me::workarea::tools::ToolFactory'->getInstance()->getSelectedToolFactory()->getInstance($self);
            my $newNode = $self->{selectedTool}->getTreeNode();
            $self->getGraphicItemHashMap()->put($newNode, $self->{selectedTool});
            $self->{canvasTreeNode}->add($newNode);
            if (!defined($self->getSelectedTool())) {
                die ("No Tool Selected", $self, "setSelectedTool");
            }
        } catch ($e) {
        }
}


# throws Exception
sub duplicateGraphicItem {
    my ($self, $graphicItem) = @_;
    return $self->SUPER::duplicateGraphicItem(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::graphics::j2me::workarea::tools::GraphicItemInterface'))) && __PACKAGE__->can('SUPER::duplicateGraphicItem');
        my $graphicItemClone = $graphicItem->duplicate();
        $self->getGraphicItemHashMap()->put($graphicItemClone->getTreeNode(), $graphicItemClone);
        $self->{canvasTreeNode}->add($graphicItemClone->getTreeNode());
}


# throws Exception
sub duplicateGraphicItemHashMap {
    my ($self, $hashMap) = @_;
    return $self->SUPER::duplicateGraphicItemHashMap(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::duplicateGraphicItemHashMap');
        my $mutableTreeNodeArray = $hashMap->keySet()->toArray();
        my $size = scalar(@{$mutableTreeNodeArray});
        for (my $index = 0; $index < $size; $index++) {
            my $treeNode = $mutableTreeNodeArray->[$index];
            my $graphicItem = $hashMap->get($treeNode);
            $self->duplicateGraphicItem($graphicItem);
        }
}


sub getGraphicItemHashMap {
    my ($self) = @_;
    return $self->SUPER::getGraphicItemHashMap(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getGraphicItemHashMap');
        return $self->{graphicItemHashMap};
}


sub getXPixelsPerWorkAreaPixel {
    my ($self) = @_;
    return $self->SUPER::getXPixelsPerWorkAreaPixel(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getXPixelsPerWorkAreaPixel');
        my $x = $self->getGrid()->{grid}->getX() * ($self->getWidth() - 10) / $self->getCanvasDimension()->getWidth();
        if ($self->getGrid()->getZoom() == 1) {
            return 1;
        } else {
            return unpack('l', pack('L', ($x) & 0xffffffff));
        }
}


sub getYPixelsPerWorkAreaPixel {
    my ($self) = @_;
    return $self->SUPER::getYPixelsPerWorkAreaPixel(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getYPixelsPerWorkAreaPixel');
        my $y = $self->getGrid()->{grid}->getY() * ($self->getHeight() - 10) / $self->getCanvasDimension()->getHeight();
        if ($self->getGrid()->getZoom() == 1) {
            return 1;
        } else {
            return unpack('l', pack('L', ($y) & 0xffffffff));
        }
}


sub getSelectedTool {
    my ($self) = @_;
    return $self->SUPER::getSelectedTool(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getSelectedTool');
        return $self->{selectedTool};
}


sub drawItems {
    my ($self, $graphics) = @_;
    return $self->SUPER::drawItems(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::drawItems');
        my $angleDouble = $self->{angle};
        my $graphicItemArray = $self->getGraphicItemHashMap()->keySet()->toArray();
        my $size = scalar(@{$graphicItemArray});
        for (my $index = 0; $index < $size; $index++) {
            my $item = $self->getGraphicItemHashMap()->get($graphicItemArray->[$index]);
            $item->paint($graphics, $angleDouble, $self->getCanvasDimension(), $self->getXPixelsPerWorkAreaPixel(), $self->getYPixelsPerWorkAreaPixel());
        }
}


sub drawGrid {
    my ($self, $graphics) = @_;
    return $self->SUPER::drawGrid(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::drawGrid');
        my $xAdjust = ($self->getWidth() % $self->getXPixelsPerWorkAreaPixel()) / 2;
        my $yAdjust = ($self->getHeight() % $self->getYPixelsPerWorkAreaPixel()) / 2;
        my $xLeft = $xAdjust;
        my $yUpper = $yAdjust;
        my $xRight = $self->getWidth() - $xAdjust;
        my $yLower = $self->getHeight() - $yAdjust;
        $graphics->setColor($org::allbinary::graphics::j2me::workarea::canvas::CanvasJPanel::gridColor);
        for (my $value = $yAdjust; $value <= $self->getHeight() - $yAdjust; $value += $self->getYPixelsPerWorkAreaPixel()) {
            $graphics->drawLine($xLeft, $value, $xRight, $value);
        }
        for (my $value = $xAdjust; $value <= $self->getWidth() - $xAdjust; $value += $self->getYPixelsPerWorkAreaPixel()) {
            $graphics->drawLine($value, $yUpper, $value, $yLower);
        }
}


sub paint {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
        try {
            if ($self->getGrid()->{isChanged}) {
                $graphics->setColor($org::allbinary::graphics::j2me::workarea::canvas::CanvasJPanel::backgroundColor);
                $graphics->fillRect(0, 0, $self->getWidth(), $self->getHeight());
                if ($self->getGrid()->getZoom() > 2 && $self->getGrid()->{isGridOn} && $self->getGrid()->{isGridPossible}) {
                    $self->setDefaultGrid();
                    $self->drawGrid($graphics);
                }
                $self->drawItems($graphics);
                $graphics->drawString(java::lang::Object::jstring($self->getAngle()), $self->getWidth() - 75, $self->getHeight() - 15);
                $self->{grid}->{isChanged} = 0;
            }
        } catch ($e) {
        }
}


sub repaint {
    my ($self) = @_;
    return $self->SUPER::repaint(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::repaint');
        if (defined($self->{grid})) {
            $self->{grid}->{isChanged} = 1;
        }
        $self->SUPER::repaint();
}


# throws Exception
sub toDom {
    my ($self) = @_;
    return $self->SUPER::toDom(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toDom');
        return 'org::allbinary::graphics::j2me::workarea::canvas::CanvasDom'->new($self)->toDom();
}


sub changed {
    my ($self) = @_;
    return $self->SUPER::changed(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::changed');
        $self->{grid}->{isChanged} = 1;
}


sub mouseClicked {
    my ($self, $mouseEvent) = @_;
    return $self->SUPER::mouseClicked(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::mouseClicked');
        'org::allbinary::graphics::j2me::StatusFactory'->getInstance()->setStatusNoLog('org::allbinary::graphics::j2me::workarea::tools::MouseStrings'->getInstance()->{MOUSE_CLICKED_LABEL} + $self->logMouseEvent($mouseEvent));
        if (defined($self->getSelectedTool()) && $self->getSelectedTool()->isActive()) {
            my $graphicItem = $self->getSelectedTool();
            $graphicItem->mouseClicked($mouseEvent, $self->getXPixelsPerWorkAreaPixel(), $self->getYPixelsPerWorkAreaPixel());
        } else {
            $self->setNewTool();
            my $graphicItem = $self->getSelectedTool();
            if (defined($graphicItem)) {
                $graphicItem->mouseClicked($mouseEvent, $self->getXPixelsPerWorkAreaPixel(), $self->getYPixelsPerWorkAreaPixel());
            }
        }
        $self->{grid}->{isChanged} = 1;
        $self->repaint();
        $self->{workAreaJTreeJPanel}->updateTree();
        $self->{workAreaJTreeJPanel}->expand();
        $self->{workAreaJTreeJPanel}->repaint();
}


sub mouseEntered {
    my ($self, $mouseEvent) = @_;
    return $self->SUPER::mouseEntered(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::mouseEntered');
        'org::allbinary::graphics::j2me::StatusFactory'->getInstance()->setStatusNoLog($self->logMouseEvent($mouseEvent));
}


sub mouseExited {
    my ($self, $mouseEvent) = @_;
    return $self->SUPER::mouseExited(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::mouseExited');
        'org::allbinary::graphics::j2me::StatusFactory'->getInstance()->setStatusNoLog($self->logMouseEvent($mouseEvent));
}


sub mousePressed {
    my ($self, $mouseEvent) = @_;
    return $self->SUPER::mousePressed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::mousePressed');
        'org::allbinary::graphics::j2me::StatusFactory'->getInstance()->setStatusNoLog('org::allbinary::graphics::j2me::workarea::tools::MouseStrings'->getInstance()->{MOUSE_PRESSED_LABEL} + $self->logMouseEvent($mouseEvent));
        if (defined($self->getSelectedTool())) {
            my $graphicItem = $self->getSelectedTool();
            $graphicItem->mousePressed($mouseEvent, $self->getXPixelsPerWorkAreaPixel(), $self->getYPixelsPerWorkAreaPixel());
        }
        $self->requestFocus();
        $self->{grid}->{isChanged} = 1;
        $self->repaint();
}


sub mouseReleased {
    my ($self, $mouseEvent) = @_;
    return $self->SUPER::mouseReleased(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::mouseReleased');
        'org::allbinary::graphics::j2me::StatusFactory'->getInstance()->setStatusNoLog('org::allbinary::graphics::j2me::workarea::tools::MouseStrings'->getInstance()->{MOUSE_RELEASED_LABEL} + $self->logMouseEvent($mouseEvent));
        my $graphicItem = $self->getSelectedTool();
        if (defined($graphicItem)) {
            $graphicItem->mouseReleased($mouseEvent, $self->getXPixelsPerWorkAreaPixel(), $self->getYPixelsPerWorkAreaPixel());
        }
        $self->requestFocus();
        $self->{grid}->{isChanged} = 1;
        $self->repaint();
}


sub mouseDragged {
    my ($self, $mouseEvent) = @_;
    return $self->SUPER::mouseDragged(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::mouseDragged');
        'org::allbinary::graphics::j2me::StatusFactory'->getInstance()->setStatusNoLog('org::allbinary::graphics::j2me::workarea::tools::MouseStrings'->getInstance()->{MOUSE_DRAGGED_LABEL} + $self->logMouseEvent($mouseEvent));
        my $graphicItem = $self->getSelectedTool();
        if (defined($graphicItem)) {
            $graphicItem->mouseDragged($mouseEvent, $self->getXPixelsPerWorkAreaPixel(), $self->getYPixelsPerWorkAreaPixel());
        }
        $self->requestFocus();
        $self->{grid}->{isChanged} = 1;
        $self->repaint();
}


sub mouseMoved {
    my ($self, $mouseEvent) = @_;
    return $self->SUPER::mouseMoved(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::mouseMoved');
        'org::allbinary::graphics::j2me::StatusFactory'->getInstance()->setStatusNoLog('org::allbinary::graphics::j2me::workarea::tools::MouseStrings'->getInstance()->{MOUSE_MOVED_LABEL} + $self->logMouseEvent($mouseEvent));
        if (defined($self->getSelectedTool()) && $self->getSelectedTool()->isActive()) {
            my $graphicItem = $self->getSelectedTool();
            $graphicItem->mouseMoved($mouseEvent, $self->getXPixelsPerWorkAreaPixel(), $self->getYPixelsPerWorkAreaPixel());
        }
        $self->requestFocus();
        $self->{grid}->{isChanged} = 1;
        $self->repaint();
}


sub logMouseEvent {
    my ($self, $mouseEvent) = @_;
    return $self->SUPER::logMouseEvent(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::logMouseEvent');
        my $stringBuffer = 'org::allbinary::logic::string::StringMaker'->new();
        $stringBuffer->append('org::allbinary::math::PositionStrings'->getInstance()->{X_LABEL});
        $stringBuffer->appendint(int($mouseEvent->getX() / $self->getXPixelsPerWorkAreaPixel()));
        $stringBuffer->append('org::allbinary::string::CommonSeps'->getInstance()->{SPACE});
        $stringBuffer->append('org::allbinary::math::PositionStrings'->getInstance()->{Y_LABEL});
        $stringBuffer->appendint(int($mouseEvent->getY() / $self->getYPixelsPerWorkAreaPixel()));
        return java::lang::Object::jstring($stringBuffer);
}


sub keyPressed {
    my ($self, $keyEvent) = @_;
    return $self->SUPER::keyPressed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::keyPressed');
        'org::allbinary::graphics::j2me::StatusFactory'->getInstance()->setStatus("Key Pressed");
        try {
            my $graphicItemArray = $self->{graphicItemHashMap}->keySet()->toArray();
            my $size = scalar(@{$graphicItemArray});
            for (my $index = 0; $index < $size; $index++) {
                my $graphicItemInterface = $self->{graphicItemHashMap}->get($graphicItemArray->[$index]);
                my $keyCode = $keyEvent->getKeyCode();
                if ($graphicItemInterface->isActive()) {
                    if ($keyCode == $keyEvent->{VK_UP}) {
                        $graphicItemInterface->translate(0, -1);
                    } elsif ($keyCode == $keyEvent->{VK_DOWN}) {
                        $graphicItemInterface->translate(0, 1);
                    } elsif ($keyCode == $keyEvent->{VK_LEFT}) {
                        $graphicItemInterface->translate(-1, 0);
                    } elsif ($keyCode == $keyEvent->{VK_RIGHT}) {
                        $graphicItemInterface->translate(1, 0);
                    }
                }
            }
        } catch ($e) {
            my $commonStrings = 'org::allbinary::string::CommonStrings'->getInstance();
            $self->{logUtil}->put($commonStrings->{EXCEPTION}, $self, $self->{gameInputStrings}->{KEY_PRESSED}, $e);
        }
        if (defined($self->getSelectedTool()) && $self->getSelectedTool()->isActive()) {
            'org::allbinary::graphics::j2me::StatusFactory'->getInstance()->setStatus("Key Pressed for Tool");
            my $graphicItem = $self->getSelectedTool();
            $graphicItem->keyPressed($keyEvent);
        } else {
            $self->setNewTool();
        }
        $self->{grid}->{isChanged} = 1;
        $self->repaint();
}


sub keyReleased {
    my ($self, $keyEvent) = @_;
    return $self->SUPER::keyReleased(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::keyReleased');
}


sub keyTyped {
    my ($self, $keyEvent) = @_;
    return $self->SUPER::keyTyped(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::keyTyped');
}


sub delete {
    my ($self, $evt) = @_;
    return $self->SUPER::delete(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEvent'))) && __PACKAGE__->can('SUPER::delete');
        $self->getGraphicItemHashMap()->remove($evt->getTreeNode());
        $self->{workAreaJTreeJPanel}->updateTree();
        $self->{workAreaJTreeJPanel}->expand();
        $self->{workAreaJTreeJPanel}->repaint();
}


sub deselect {
    my ($self, $evt) = @_;
    return $self->SUPER::deselect(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEvent'))) && __PACKAGE__->can('SUPER::deselect');
        my $graphicItemInterface = $self->getGraphicItemHashMap()->get($evt->getTreeNode());
        if (defined($graphicItemInterface)) {
            $graphicItemInterface->setColor(($java::awt::Color::WHITE // java::lang::Object::jstatic('java::awt::Color', 'WHITE')));
            $graphicItemInterface->deactivate();
            $self->{workAreaJTreeJPanel}->repaint();
        }
}


sub highlight {
    my ($self, $evt) = @_;
    return $self->SUPER::highlight(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEvent'))) && __PACKAGE__->can('SUPER::highlight');
        my $graphicItemInterface = $self->getGraphicItemHashMap()->get($evt->getTreeNode());
        if (defined($graphicItemInterface)) {
            $graphicItemInterface->setColor(($java::awt::Color::YELLOW // java::lang::Object::jstatic('java::awt::Color', 'YELLOW')));
            $graphicItemInterface->activate();
            $self->{workAreaJTreeJPanel}->repaint();
        }
}


# throws Exception
sub duplicate_j0 {
    my ($self) = @_;
        my $newCanvasJPanel = 'org::allbinary::graphics::j2me::workarea::canvas::CanvasJPanel'->new($self->{workAreaJTreeJPanel}, $self->getSize(), $self->getCanvasDimension()->getWidth(), $self->getCanvasDimension()->getHeight());
        $newCanvasJPanel->setGrid($self->getGrid()->getGrid());
        $newCanvasJPanel->setAngle($self->getAngle());
        $newCanvasJPanel->duplicateGraphicItemHashMap($self->getGraphicItemHashMap());
        $self->{workAreaJTreeJPanel}->updateTree();
        $self->{workAreaJTreeJPanel}->expand();
        $self->{workAreaJTreeJPanel}->repaint();
        return $newCanvasJPanel;
}


# throws Exception
sub duplicate_j1 {
    my ($self, $event) = @_;
        my $treeNode = $event->getTreeNode();
        my $graphicItem = $self->getGraphicItemHashMap()->get($treeNode);
        if (defined($graphicItem)) {
            $self->duplicateGraphicItem($graphicItem);
            $self->{workAreaJTreeJPanel}->updateTree();
            $self->{workAreaJTreeJPanel}->expand();
            $self->{workAreaJTreeJPanel}->repaint();
        }
}

sub duplicate {
    my ($invocant, @arguments) = @_;
    return duplicate_j0($invocant, @arguments) if scalar(@arguments) == 0;
    return duplicate_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return $invocant->SUPER::duplicate(@arguments) if __PACKAGE__->can('SUPER::duplicate');
    die "No method duplicate takes " . scalar(@arguments) . " arguments";
}


sub rotate {
    my ($self, $event) = @_;
    return $self->SUPER::rotate(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEvent'))) && __PACKAGE__->can('SUPER::rotate');
        my $treeNode = $event->getTreeNode();
        my $graphicItem = $self->getGraphicItemHashMap()->get($treeNode);
        if (defined($graphicItem)) {
            $graphicItem->addAngle($event->getAngle());
        }
}


sub getCanvasDimension {
    my ($self) = @_;
    return $self->SUPER::getCanvasDimension(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getCanvasDimension');
        return $self->{canvasDimension};
}


sub setCanvasDimension {
    my ($self, $canvasDimension) = @_;
    return $self->SUPER::setCanvasDimension(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setCanvasDimension');
        $self->{canvasDimension} = $canvasDimension;
}


sub getGrid {
    my ($self) = @_;
    return $self->SUPER::getGrid(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getGrid');
        return $self->{grid};
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# use java::awt::Color ();
# use java::awt::Dimension ();
# use java::awt::Graphics ();
use java::util::HashMap ();
# use javax::swing::tree::DefaultMutableTreeNode ();
# use javax::swing::tree::MutableTreeNode ();
use org::allbinary::animation::VectorExplosionGenerator ();
use org::allbinary::animation::VectorMirrorGenerator ();
use org::allbinary::animation::vector::VectorCenterGenerator ();
use org::allbinary::game::input::GameInputStrings ();
use org::allbinary::graphics::GPoint ();
use org::allbinary::graphics::PointFactory ();
use org::allbinary::graphics::color::BasicColorFactory ();
use org::allbinary::graphics::j2me::GraphicsException ();
use org::allbinary::graphics::j2me::StatusFactory ();
use org::allbinary::graphics::j2me::workarea::WorkAreaJTreeJPanel ();
use org::allbinary::graphics::j2me::workarea::tools::GraphicItemFactory ();
use org::allbinary::graphics::j2me::workarea::tools::GraphicItemInterface ();
use org::allbinary::graphics::j2me::workarea::tools::LinesGraphicItem ();
use org::allbinary::graphics::j2me::workarea::tools::MouseStrings ();
use org::allbinary::graphics::j2me::workarea::tools::Points ();
use org::allbinary::graphics::j2me::workarea::tools::ToolFactory ();
use org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEvent ();
use org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEventListener ();
use org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEventService ();
use org::allbinary::graphics::pipeline::RandomRotationFactory ();
use org::allbinary::log::LOGGING ();
use org::allbinary::logic::StdUtil ();
use org::allbinary::logic::communication::log::GuiLog ();
use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::logic::string::StringMaker ();
use org::allbinary::math::PositionStrings ();
use org::allbinary::string::CommonSeps ();
use org::allbinary::string::CommonStrings ();
use org::allbinary::util::BasicArrayList ();
use org::allbinary::util::BasicArrayListD ();
use org::w3c::dom::Node ();
# use java::awt::GridLayout ();
# use java::awt::event::KeyEvent ();
# use java::awt::event::KeyListener ();
# use java::awt::event::MouseEvent ();
# use java::awt::event::MouseListener ();
# use java::awt::event::MouseMotionListener ();
# use javax::swing::JPanel ();
use org::allbinary::graphics::j2me::workarea::canvas::Grid ();
use org::allbinary::graphics::j2me::workarea::canvas::CanvasTreeLabel ();
use org::allbinary::graphics::j2me::workarea::canvas::IntegerDimension ();
use org::allbinary::graphics::j2me::workarea::canvas::CanvasDom ();

1;

