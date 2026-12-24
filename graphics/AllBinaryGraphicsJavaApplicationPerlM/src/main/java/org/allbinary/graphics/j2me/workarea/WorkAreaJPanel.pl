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

package org::allbinary::graphics::j2me::workarea::WorkAreaJPanel;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use Time::HiRes ();
use parent -norequire,'java::lang::Object','org::allbinary::graphics::j2me::workarea::WorkAreaJPanelInterface','org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEventListener';

our $document = undef;

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{canvasJPanelList} = undef unless exists $self->{canvasJPanelList};
    $self->{canvasHolderJPanel} = undef unless exists $self->{canvasHolderJPanel};
    $self->{name} = undef unless exists $self->{name};
    $self->{selectedFrame} = 0 unless exists $self->{selectedFrame};
    $self->{propertiesJPanel} = undef unless exists $self->{propertiesJPanel};
    $self->{workAreaJTreeJPanel} = undef unless exists $self->{workAreaJTreeJPanel};
    $self->{isPlaying} = 0;
    $self->{innerJPanel} = undef unless exists $self->{innerJPanel};
}

sub new {
    my ($class, @arguments) = @_;
    return _new4($class, @arguments) if scalar(@arguments) == 4;
    return _new2($class, @arguments) if scalar(@arguments) == 2;
    die "No constructor of WorkAreaJPanel takes " . scalar(@arguments) . " arguments";
}


sub _new4 {
    my ($class, $name, $dimension, $x, $y) = @_;
    @{$java::lang::Object::jpre{$class}}{'selectedFrame', 'isPlaying'} = (0, 0); my $self = $class->SUPER::new();
    _init_fields($self);
        try {
            $self->initComponents();
            $self->{name} = $name;
            $self->initMyComponents($dimension);
            $self->{workAreaJTreeJPanel} = ($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::workarea::WorkAreaJTreeJPanel'} // java::lang::Object::jload('org::allbinary::graphics::j2me::workarea::WorkAreaJTreeJPanel'))->new($self->{name});
            my $canvasJPanel = ($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::workarea::canvas::CanvasJPanel'} // java::lang::Object::jload('org::allbinary::graphics::j2me::workarea::canvas::CanvasJPanel'))->new($self->{workAreaJTreeJPanel}, $self->getSize(), $x, $y);
            $self->{canvasJPanelList}->add($canvasJPanel);
            $self->{selectedFrame} = 0;
            $self->{propertiesJPanel}->set($self->{workAreaJTreeJPanel});
            $self->{canvasHolderJPanel}->add($canvasJPanel);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            die $e;
            } else { die $jexception; }}
    return $self;
}


sub _new2 {
    my ($class, $workAreaDom, $dimension) = @_;
    @{$java::lang::Object::jpre{$class}}{'selectedFrame', 'isPlaying'} = (0, 0); my $self = $class->SUPER::new();
    _init_fields($self);
        try {
            $self->initComponents();
            $self->{name} = $workAreaDom->getName();
            $self->initMyComponents($dimension);
            my $canvasNodeList = $workAreaDom->getCanvasNodes();
            my $numberOfFrames = $canvasNodeList->size();
            for (my $index = 0; $index < $numberOfFrames; $index++) {
                my $node = $canvasNodeList->get($index);
                my $canvasJPanel = ($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::workarea::canvas::CanvasJPanel'} // java::lang::Object::jload('org::allbinary::graphics::j2me::workarea::canvas::CanvasJPanel'))->new(do { my $jc = $self->{workAreaJTreeJPanel}; $jc }, $self->getSize(), ($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::workarea::canvas::CanvasDom'} // java::lang::Object::jload('org::allbinary::graphics::j2me::workarea::canvas::CanvasDom'))->_new1_1($node));
                $self->{canvasJPanelList}->add($canvasJPanel);
            }
            $self->{selectedFrame} = 0;
            $self->{canvasHolderJPanel}->add($self->getCurrentFrame());
            $self->{propertiesJPanel}->set($self->{workAreaJTreeJPanel});
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if ('org::allbinary::log::LOGGING'->contains(($org::allbinary::log::LOGGING::LOADINGERROR // java::lang::Object::jstatic('org::allbinary::log::LOGGING', 'LOADINGERROR')))) {
                $self->{logUtil}->put("Constructor Error", $self, "WorkAreaJPanel", $e);
            }
            die $e;
            } else { die $jexception; }}
    return $self;
}


sub initMyComponents {
    my ($self, $dimension) = @_;
    return $self->SUPER::initMyComponents(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::initMyComponents');
        $self->{workAreaJTreeJPanel} = ($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::workarea::WorkAreaJTreeJPanel'} // java::lang::Object::jload('org::allbinary::graphics::j2me::workarea::WorkAreaJTreeJPanel'))->new($self->{name});
        $self->{canvasHolderJPanel} = 'javax::swing::JPanel'->new();
        $self->{canvasHolderJPanel}->setSize($dimension);
        $self->{canvasHolderJPanel}->setLayout('java::awt::GridLayout'->new(1, 1));
        $self->setSize($dimension);
        $self->{canvasJPanelList} = 'java::util::LinkedList'->new();
        my $gridBagLayout = 'java::awt::GridBagLayout'->new();
        my $gridBagConstraints = 'java::awt::GridBagConstraints'->new();
        $self->{innerJPanel}->setLayout($gridBagLayout);
        $gridBagConstraints->{gridx} = 0;
        $gridBagConstraints->{gridy} = 0;
        $gridBagConstraints->{gridwidth} = 1;
        $gridBagConstraints->{fill} = ($java::awt::GridBagConstraints::BOTH // java::lang::Object::jstatic('java::awt::GridBagConstraints', 'BOTH'));
        $gridBagConstraints->{weightx} = .05;
        $gridBagConstraints->{weighty} = .05;
        my $toolJPanel = ($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::workarea::tools::ToolJPanel'} // java::lang::Object::jload('org::allbinary::graphics::j2me::workarea::tools::ToolJPanel'))->new();
        $gridBagLayout->setConstraints($toolJPanel, $gridBagConstraints);
        $self->{innerJPanel}->add($toolJPanel);
        $gridBagConstraints = 'java::awt::GridBagConstraints'->new();
        $gridBagConstraints->{gridx} = 1;
        $gridBagConstraints->{gridy} = 0;
        $gridBagConstraints->{gridwidth} = 6;
        $gridBagConstraints->{fill} = ($java::awt::GridBagConstraints::BOTH // java::lang::Object::jstatic('java::awt::GridBagConstraints', 'BOTH'));
        $gridBagConstraints->{weightx} = 1;
        $gridBagConstraints->{weighty} = 1;
        $gridBagLayout->setConstraints($self->{canvasHolderJPanel}, $gridBagConstraints);
        $self->{innerJPanel}->add($self->{canvasHolderJPanel});
        $gridBagConstraints = 'java::awt::GridBagConstraints'->new();
        $gridBagConstraints->{gridx} = 8;
        $gridBagConstraints->{gridy} = 0;
        $gridBagConstraints->{gridwidth} = ($java::awt::GridBagConstraints::REMAINDER // java::lang::Object::jstatic('java::awt::GridBagConstraints', 'REMAINDER'));
        $gridBagConstraints->{fill} = ($java::awt::GridBagConstraints::BOTH // java::lang::Object::jstatic('java::awt::GridBagConstraints', 'BOTH'));
        $gridBagConstraints->{weightx} = .1;
        $gridBagConstraints->{weighty} = .1;
        $self->{propertiesJPanel} = ($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::workarea::properties::PropertiesJPanel'} // java::lang::Object::jload('org::allbinary::graphics::j2me::workarea::properties::PropertiesJPanel'))->new();
        $gridBagLayout->setConstraints($self->{propertiesJPanel}, $gridBagConstraints);
        $self->{innerJPanel}->add($self->{propertiesJPanel});
        ($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEventService'} // java::lang::Object::jload('org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEventService'))->addListener($self);
}


sub getCanvasHashMap {
    my ($self) = @_;
    return $self->SUPER::getCanvasHashMap(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getCanvasHashMap');
        my $canvasJPanelHashMap = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
        my $size = $self->{canvasJPanelList}->size();
        for (my $index = 0; $index < $size; $index++) {
            my $canvasJPanel = $self->{canvasJPanelList}->get($index);
            $canvasJPanelHashMap->put($canvasJPanel->getTreeNode(), $index);
        }
        return $canvasJPanelHashMap;
}


sub play {
    my ($self) = @_;
    return $self->SUPER::play(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::play');
        $self->{isPlaying} = 1;
}


sub stop {
    my ($self) = @_;
    return $self->SUPER::stop(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::stop');
        $self->{isPlaying} = 0;
}


sub isPlaying {
    my ($self) = @_;
    return $self->SUPER::isPlaying(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isPlaying');
        return $self->{isPlaying};
}


sub getName {
    my ($self) = @_;
    return $self->SUPER::getName(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getName');
        return $self->{name};
}


sub setName {
    my ($self, $value) = @_;
    return $self->SUPER::setName(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setName');
        $self->{name} = $value;
}


sub disableCanvas {
    my ($self) = @_;
    return $self->SUPER::disableCanvas(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::disableCanvas');
        $self->{canvasHolderJPanel}->removeAll();
}


sub enableCanvas {
    my ($self) = @_;
    return $self->SUPER::enableCanvas(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::enableCanvas');
        $self->{canvasHolderJPanel}->add($self->getCurrentFrame());
}


sub deselect {
    my ($self) = @_;
    return $self->SUPER::deselect(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::deselect');
        $self->SUPER::setVisible(0);
}


sub select_j0 {
    my ($self) = @_;
        $self->SUPER::setVisible(1);
        if ($self->{canvasHolderJPanel}->getComponentCount() == 1) {
            my $component = $self->{canvasHolderJPanel}->getComponent(0);
            if (defined($component)) {
                $component->repaint();
            }
        }
}


sub changeZoom {
    my ($self, $factor) = @_;
    return $self->SUPER::changeZoom(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::changeZoom');
        my $size = $self->{canvasJPanelList}->size();
        for (my $index = 0; $index < $size; $index++) {
            my $canvasJPanel = $self->{canvasJPanelList}->get($index);
            $canvasJPanel->getGrid()->setZoom((((($canvasJPanel->getGrid()->getZoom() + $factor) & 4294967295) ^ 2147483648) - 2147483648));
        }
}


sub getCurrentFrame {
    my ($self) = @_;
    return $self->SUPER::getCurrentFrame(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getCurrentFrame');
        return $self->{canvasJPanelList}->get($self->{selectedFrame});
}


sub initDuplicate {
    my ($self, $newCanvasJPanel) = @_;
    return $self->SUPER::initDuplicate(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::graphics::j2me::workarea::canvas::CanvasJPanel'))) && __PACKAGE__->can('SUPER::initDuplicate');
        if (defined($newCanvasJPanel)) {
            $self->{canvasJPanelList}->add($newCanvasJPanel);
            $self->select_jsig_INT((((($self->{canvasJPanelList}->size() - 1) & 4294967295) ^ 2147483648) - 2147483648));
        }
}


# throws Exception
sub duplicate_j1_1 {
    my ($self, $treeNode) = @_;
        my $canvasJPanelHashMap = $self->getCanvasHashMap();
        if ($canvasJPanelHashMap->containsKey($treeNode)) {
            my $frameInteger = $canvasJPanelHashMap->get($treeNode);
            my $canvasJPanel = $self->{canvasJPanelList}->get(int($frameInteger // java::lang::Object::jnpe()));
            $self->initDuplicate($canvasJPanel->duplicate());
        }
}
BEGIN { *duplicate_jsig_MutableTreeNode = \&duplicate_j1_1; }


# throws Exception
sub autoRotate {
    my ($self, $increments, $totalAngle) = @_;
    return $self->SUPER::autoRotate(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::autoRotate');
        my $incrementAngle = (((((int($totalAngle / $increments)) & 4294967295) ^ 2147483648) - 2147483648));
        for (my $index = 1; $index < $increments; $index++) {
            my $canvasJPanel = $self->getCurrentFrame();
            my $newCanvasJPanel = $canvasJPanel->duplicate();
            $newCanvasJPanel->setAngle((((($incrementAngle * $index) & 4294967295) ^ 2147483648) - 2147483648));
            $self->initDuplicate($newCanvasJPanel);
        }
}


sub explodeAll {
    my ($self) = @_;
    return $self->SUPER::explodeAll(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::explodeAll');
        my $canvasJPanel = $self->getCurrentFrame();
        $canvasJPanel->explodeAll();
}


# throws Exception
sub autoExplode_j2 {
    my ($self, $numberOfFrames, $explodeType) = @_;
        for (my $index = 1; $index < $numberOfFrames; $index++) {
            my $canvasJPanel = $self->getCurrentFrame();
            my $newCanvasJPanel = $canvasJPanel->duplicate();
            $newCanvasJPanel->explode((((($index + 1) & 4294967295) ^ 2147483648) - 2147483648), $explodeType);
            $self->initDuplicate($newCanvasJPanel);
        }
}


# throws Exception
sub autoMirror {
    my ($self) = @_;
    return $self->SUPER::autoMirror(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::autoMirror');
        my $canvasJPanel = $self->getCurrentFrame();
        my $newCanvasJPanel = $canvasJPanel->duplicate();
        $newCanvasJPanel->mirror();
        $self->initDuplicate($newCanvasJPanel);
}


sub select_j1_1 {
    my ($self, $index) = @_;
        if ($index < $self->{canvasJPanelList}->size()) {
            my $canvasJPanel = $self->{canvasJPanelList}->get($index);
            if (defined($canvasJPanel)) {
                $self->{canvasHolderJPanel}->removeAll();
                $self->{canvasHolderJPanel}->add($canvasJPanel);
                $self->{selectedFrame} = $index;
                $canvasJPanel->changed();
                $self->{canvasHolderJPanel}->repaint();
                $canvasJPanel->repaint();
            }
        }
}
BEGIN { *select_jsig_INT = \&select_j1_1; }


sub select_j1_2 {
    my ($self, $treeNode) = @_;
        my $canvasJPanelHashMap = $self->getCanvasHashMap();
        my $frameInteger = $canvasJPanelHashMap->get($treeNode);
        if (defined($frameInteger)) {
            $self->select_jsig_INT(int($frameInteger // java::lang::Object::jnpe()));
        }
}
BEGIN { *select_jsig_MutableTreeNode = \&select_j1_2; }


sub getDocument {
    my ($class) = @_;
        return $org::allbinary::graphics::j2me::workarea::WorkAreaJPanel::document;
}


# throws Exception
sub toDocument {
    my ($self) = @_;
    return $self->SUPER::toDocument(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toDocument');
        $org::allbinary::graphics::j2me::workarea::WorkAreaJPanel::document = ($java::lang::Object::jloaded{'org::allbinary::dom::DomHelper'} // java::lang::Object::jload('org::allbinary::dom::DomHelper'))->getInstance()->createDocument();
        my $workAreaNode = $org::allbinary::graphics::j2me::workarea::WorkAreaJPanel::document->createElement(($org::allbinary::graphics::j2me::workarea::WorkAreaDom::WORKAREA // java::lang::Object::jstatic('org::allbinary::graphics::j2me::workarea::WorkAreaDom', 'WORKAREA')));
        my $nameNode = $org::allbinary::graphics::j2me::workarea::WorkAreaJPanel::document->createElement(($org::allbinary::graphics::j2me::workarea::WorkAreaDom::NAME // java::lang::Object::jstatic('org::allbinary::graphics::j2me::workarea::WorkAreaDom', 'NAME')));
        my $nameTextNode = $org::allbinary::graphics::j2me::workarea::WorkAreaJPanel::document->createTextNode($self->{name});
        $nameNode->appendChild($nameTextNode);
        my $framesNode = $org::allbinary::graphics::j2me::workarea::WorkAreaJPanel::document->createElement(($org::allbinary::graphics::j2me::workarea::WorkAreaDom::FRAMES // java::lang::Object::jstatic('org::allbinary::graphics::j2me::workarea::WorkAreaDom', 'FRAMES')));
        my $size = $self->{canvasJPanelList}->size();
        for (my $index = 0; $index < $size; $index++) {
            my $canvasJPanel = $self->{canvasJPanelList}->get($index);
            $framesNode->appendChild($canvasJPanel->toDom());
        }
        $workAreaNode->appendChild($nameNode);
        $workAreaNode->appendChild($framesNode);
        $org::allbinary::graphics::j2me::workarea::WorkAreaJPanel::document->appendChild($workAreaNode);
        return $document;
}


sub initComponents {
    my ($self) = @_;
    return $self->SUPER::initComponents(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::initComponents');
        $self->{innerJPanel} = 'javax::swing::JPanel'->new();
        $self->setLayout('java::awt::GridLayout'->new(1, 1));
        $self->{innerJPanel}->addKeyListener(do {
            package org::allbinary::graphics::j2me::workarea::WorkAreaJPanel::AnonymousN73513 { our @ISA = ('java::lang::Object');
            

            sub keyTyped {
                my ($self, $evt) = @_;
                $self->{jouter}->innerJPanelKeyTyped($evt);
            }
            

            sub keyPressed {
                my ($self, $evt) = @_;
                $self->{jouter}->innerJPanelKeyPressed($evt);
            }
            

            sub keyReleased {
                my ($self, $evt) = @_;
                $self->{jouter}->innerJPanelKeyReleased($evt);
            }
            }
            my $anonymous = 'org::allbinary::graphics::j2me::workarea::WorkAreaJPanel::AnonymousN73513'->can('new') ? 'org::allbinary::graphics::j2me::workarea::WorkAreaJPanel::AnonymousN73513'->new() : bless({}, 'org::allbinary::graphics::j2me::workarea::WorkAreaJPanel::AnonymousN73513'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->add($self->{innerJPanel});
}


sub innerJPanelKeyReleased {
    my ($self, $evt) = @_;
    return $self->SUPER::innerJPanelKeyReleased(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::innerJPanelKeyReleased');
        ($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::StatusFactory'} // java::lang::Object::jload('org::allbinary::graphics::j2me::StatusFactory'))->getInstance()->setStatus("Key Pressed1");
}


sub innerJPanelKeyPressed {
    my ($self, $evt) = @_;
    return $self->SUPER::innerJPanelKeyPressed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::innerJPanelKeyPressed');
        ($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::StatusFactory'} // java::lang::Object::jload('org::allbinary::graphics::j2me::StatusFactory'))->getInstance()->setStatus("Key Pressed2");
}


sub innerJPanelKeyTyped {
    my ($self, $evt) = @_;
    return $self->SUPER::innerJPanelKeyTyped(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::innerJPanelKeyTyped');
        ($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::StatusFactory'} // java::lang::Object::jload('org::allbinary::graphics::j2me::StatusFactory'))->getInstance()->setStatus("Key Pressed3");
}


sub keyPressed {
    my ($self, $keyEvent) = @_;
    return $self->SUPER::keyPressed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::keyPressed');
        $self->getCurrentFrame()->keyPressed($keyEvent);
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
    return $self->SUPER::delete(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEvent'))) && __PACKAGE__->can('SUPER::delete');
        my $canvasJPanelHashMap = $self->getCanvasHashMap();
        if ($canvasJPanelHashMap->containsKey($evt->getTreeNode())) {
            $self->{canvasHolderJPanel}->removeAll();
            my $frameInt = $canvasJPanelHashMap->get($evt->getTreeNode());
            $self->{canvasJPanelList}->remove(int($frameInt // java::lang::Object::jnpe()));
            $self->select_jsig_INT(int($frameInt // java::lang::Object::jnpe()));
        }
}


# throws Exception
sub duplicate_j1_2 {
    my ($self, $evt) = @_;
        $self->duplicate_jsig_MutableTreeNode($evt->getTreeNode());
}
BEGIN { *duplicate_jsig_MyCanvasEvent = \&duplicate_j1_2; }

sub duplicate {
    my ($invocant, @arguments) = @_;
    return duplicate_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return $invocant->SUPER::duplicate(@arguments) if __PACKAGE__->can('SUPER::duplicate');
    die "No method duplicate takes " . scalar(@arguments) . " arguments";
}

sub duplicate_j1 {
    my ($invocant, @arguments) = @_;
    return duplicate_j1_1($invocant, @arguments) if 1 && (!defined($arguments[0]) || (ref($arguments[0]) && ref($arguments[0]) ne 'ARRAY'));
    return duplicate_j1_2($invocant, @arguments);
}


sub select_j1_3 {
    my ($self, $evt) = @_;
        $self->select_jsig_MutableTreeNode($evt->getTreeNode());
        ($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::StatusFactory'} // java::lang::Object::jload('org::allbinary::graphics::j2me::StatusFactory'))->getInstance()->setStatus("Frame Selected");
}
BEGIN { *select_jsig_MyCanvasEvent = \&select_j1_3; }

sub select {
    my ($invocant, @arguments) = @_;
    return select_j0($invocant, @arguments) if scalar(@arguments) == 0;
    return select_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return $invocant->SUPER::select(@arguments) if __PACKAGE__->can('SUPER::select');
    die "No method select takes " . scalar(@arguments) . " arguments";
}

sub select_j1 {
    my ($invocant, @arguments) = @_;
    return select_j1_1($invocant, @arguments) if 1 && !ref($arguments[0]);
    return select_j1_2($invocant, @arguments) if 1 && (!defined($arguments[0]) || (ref($arguments[0]) && ref($arguments[0]) ne 'ARRAY'));
    return select_j1_3($invocant, @arguments);
}


sub rotate {
    my ($self, $evt) = @_;
    return $self->SUPER::rotate(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEvent'))) && __PACKAGE__->can('SUPER::rotate');
        my $canvasJPanelHashMap = $self->getCanvasHashMap();
        my $treeNode = $evt->getTreeNode();
        my $frameInt = $canvasJPanelHashMap->get($evt->getTreeNode());
        my $canvasJPanel = $self->{canvasJPanelList}->get(int($frameInt // java::lang::Object::jnpe()));
        if (defined($canvasJPanel)) {
            $canvasJPanel->addAngle($evt->getAngle());
            $self->select_jsig_INT(int($frameInt // java::lang::Object::jnpe()));
        }
        ($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::StatusFactory'} // java::lang::Object::jload('org::allbinary::graphics::j2me::StatusFactory'))->getInstance()->setStatus("Canvas Rotated");
}


sub explode {
    my ($self, $evt) = @_;
    return $self->SUPER::explode(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEvent'))) && __PACKAGE__->can('SUPER::explode');
        $self->explodeAll();
}


# throws Exception
sub autoExplode_j1 {
    my ($self, $evt) = @_;
        $self->autoExplode(10, 0);
}

sub autoExplode {
    my ($invocant, @arguments) = @_;
    return autoExplode_j2($invocant, @arguments) if scalar(@arguments) == 2;
    return autoExplode_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return $invocant->SUPER::autoExplode(@arguments) if __PACKAGE__->can('SUPER::autoExplode');
    die "No method autoExplode takes " . scalar(@arguments) . " arguments";
}


# throws Exception
sub center_j0 {
    my ($self) = @_;
        my $canvasJPanel = $self->getCurrentFrame();
        $canvasJPanel->center();
}


# throws Exception
sub center_j1 {
    my ($self, $evt) = @_;
        $self->center();
}

sub center {
    my ($invocant, @arguments) = @_;
    return center_j0($invocant, @arguments) if scalar(@arguments) == 0;
    return center_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return $invocant->SUPER::center(@arguments) if __PACKAGE__->can('SUPER::center');
    die "No method center takes " . scalar(@arguments) . " arguments";
}


sub run {
    my ($self) = @_;
    return $self->SUPER::run(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::run');
        try {
            while (1) {
                if ($self->isPlaying()) {
                    my $size = $self->{canvasJPanelList}->size();
                    for (my $index = 0; $index < $size; $index++) {
                        if (!($self->isPlaying())) {
                            last;
                        }
                        $self->select_jsig_INT($index);
                        'java::lang::Thread'->sleep(100);
                    }
                } else {
                    'java::lang::Thread'->sleep(500);
                }
                'java::lang::Thread'->sleep(250);
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            } else { die $jexception; }}
}

use java::lang::Object ();
# use java::awt::Component ();
# use java::awt::Dimension ();
# use java::awt::GridBagLayout ();
# use java::util::EventListener ();
use java::util::HashMap ();
# use java::util::LinkedList ();
# use javax::swing ();
# use javax::swing::tree::MutableTreeNode ();
# lazy: use org::allbinary::dom::DomHelper ();
# lazy: use org::allbinary::graphics::j2me::StatusFactory ();
# lazy: use org::allbinary::graphics::j2me::workarea::canvas::CanvasDom ();
# lazy: use org::allbinary::graphics::j2me::workarea::canvas::CanvasJPanel ();
# lazy: use org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEvent ();
use org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEventListener ();
# lazy: use org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEventService ();
# lazy: use org::allbinary::graphics::j2me::workarea::properties::PropertiesJPanel ();
# lazy: use org::allbinary::graphics::j2me::workarea::tools::ToolJPanel ();
use org::allbinary::log::LOGGING ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
# use java::awt::GridBagConstraints ();
# use java::awt::GridLayout ();
# use java::awt::event::KeyAdapter ();
# use java::awt::event::KeyEvent ();
# use javax::swing::JPanel ();
use org::allbinary::graphics::j2me::workarea::WorkAreaJPanelInterface ();
# lazy: use org::allbinary::graphics::j2me::workarea::WorkAreaJTreeJPanel ();
use org::allbinary::graphics::j2me::workarea::WorkAreaDom ();
use java::lang::Thread ();

1;

