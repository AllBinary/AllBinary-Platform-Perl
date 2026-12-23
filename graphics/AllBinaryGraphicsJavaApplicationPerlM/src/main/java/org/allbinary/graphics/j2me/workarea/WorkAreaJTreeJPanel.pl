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

package org::allbinary::graphics::j2me::workarea::WorkAreaJTreeJPanel;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use Scalar::Util ();
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{rootTreeNode} = undef unless exists $self->{rootTreeNode};
    $self->{workAreaJTree} = undef unless exists $self->{workAreaJTree};
    $self->{highlightedBasicArrayList} = undef unless exists $self->{highlightedBasicArrayList};
    $self->{copyJMenuItem} = undef unless exists $self->{copyJMenuItem};
    $self->{deleteJMenuItem} = undef unless exists $self->{deleteJMenuItem};
    $self->{itemJPopupMenu} = undef unless exists $self->{itemJPopupMenu};
    $self->{itemJScrollPane1} = undef unless exists $self->{itemJScrollPane1};
    $self->{rotateJMenuItem} = undef unless exists $self->{rotateJMenuItem};
    $self->{workAreaPropertiesJPanel} = undef unless exists $self->{workAreaPropertiesJPanel};
}


sub new {
    my ($class, $workAreaName) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->initComponents();
        $self->{rootTreeNode} = 'javax::swing::tree::DefaultMutableTreeNode'->new($workAreaName);
        $self->{workAreaPropertiesJPanel}->removeAll();
        $self->updateTree();
        $self->{highlightedBasicArrayList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    return $self;
}


sub add {
    my ($self, $treeNode) = @_;
    return $self->SUPER::add(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::add');
        $self->{rootTreeNode}->add($treeNode);
}


sub updateTree {
    my ($self) = @_;
    return $self->SUPER::updateTree(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::updateTree');
        $self->{workAreaJTree} = 'javax::swing::JTree'->new($self->{rootTreeNode});
        $self->{workAreaJTree}->addMouseListener(do {
            package org::allbinary::graphics::j2me::workarea::WorkAreaJTreeJPanel::AnonymousN66826 { our @ISA = ('java::awt::event::MouseAdapter', 'java::lang::Object');
            

            sub mousePressed {
                my ($self, $evt) = @_;
                $self->{jouter}->workAreaJTreeMousePressed($evt);
            }
            }
            my $anonymous = 'org::allbinary::graphics::j2me::workarea::WorkAreaJTreeJPanel::AnonymousN66826'->can('new') ? 'org::allbinary::graphics::j2me::workarea::WorkAreaJTreeJPanel::AnonymousN66826'->new() : bless({}, 'org::allbinary::graphics::j2me::workarea::WorkAreaJTreeJPanel::AnonymousN66826'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->{workAreaPropertiesJPanel}->removeAll();
        $self->{workAreaPropertiesJPanel}->add($self->{workAreaJTree});
}


sub getNode_j1_1 {
    my ($self, $treePathArray) = @_;
        my $basicArrayList = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        if (defined($treePathArray)) {
            for (my $index = 0; $index < scalar(@{$treePathArray}); $index++) {
                $basicArrayList->add($self->getNode($treePathArray->[$index]));
            }
        }
        return $basicArrayList;
}
BEGIN { *getNode_jsig_TreePathArray = \&getNode_j1_1; }


sub getNode_j1_2 {
    my ($self, $treePath) = @_;
        if (defined($treePath)) {
            my $obj = $treePath->getPath();
            if (defined($obj)) {
                my $node = $obj->[scalar(@{$obj}) - 1];
                return $node;
            }
        }
        return undef;
}
BEGIN { *getNode_jsig_TreePath = \&getNode_j1_2; }

sub getNode {
    my ($invocant, @arguments) = @_;
    return getNode_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return $invocant->SUPER::getNode(@arguments) if __PACKAGE__->can('SUPER::getNode');
    die "No method getNode takes " . scalar(@arguments) . " arguments";
}

sub getNode_j1 {
    my ($invocant, @arguments) = @_;
    return getNode_j1_1($invocant, @arguments) if 1 && (!defined($arguments[0]) || ref($arguments[0]) eq 'ARRAY');
    return getNode_j1_2($invocant, @arguments);
}


# throws Exception
sub deselectAll {
    my ($self) = @_;
    return $self->SUPER::deselectAll(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::deselectAll');
        my $size = $self->{highlightedBasicArrayList}->size();
        $self->{logUtil}->putF("size: " . $size, $self, "deselectAll");
        for (my $index = 0; $index < $size; $index++) {
            my $node = $self->{highlightedBasicArrayList}->get($index);
            'org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEventService'->fire(($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEvent'} // java::lang::Object::jload('org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEvent'))->new(($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEventSource'} // java::lang::Object::jload('org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEventSource'))->new(($org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEventService::DESELECT // java::lang::Object::jstatic('org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEventService', 'DESELECT')), $node)));
        }
        $self->{highlightedBasicArrayList}->clear();
}


# throws Exception
sub selectGraphicItem {
    my ($self, $node) = @_;
    return $self->SUPER::selectGraphicItem(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::selectGraphicItem');
        $self->{highlightedBasicArrayList}->add($node);
        'org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEventService'->fire(($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEvent'} // java::lang::Object::jload('org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEvent'))->new(($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEventSource'} // java::lang::Object::jload('org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEventSource'))->new(($org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEventService::SELECT // java::lang::Object::jstatic('org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEventService', 'SELECT')), $node)));
}


# throws Exception
sub removeGraphicItem {
    my ($self, $node) = @_;
    return $self->SUPER::removeGraphicItem(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::removeGraphicItem');
        'org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEventService'->fire(($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEvent'} // java::lang::Object::jload('org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEvent'))->new(($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEventSource'} // java::lang::Object::jload('org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEventSource'))->new(($org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEventService::DELETE // java::lang::Object::jstatic('org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEventService', 'DELETE')), $node)));
}


# throws Exception
sub removeCanvas {
    my ($self, $node) = @_;
    return $self->SUPER::removeCanvas(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::removeCanvas');
        'org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEventService'->fire(($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEvent'} // java::lang::Object::jload('org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEvent'))->new(($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEventSource'} // java::lang::Object::jload('org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEventSource'))->new(($org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEventService::DELETE // java::lang::Object::jstatic('org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEventService', 'DELETE')), $node)));
}


# throws Exception
sub remove {
    my ($self, $treePath) = @_;
    return $self->SUPER::remove(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::remove');
        my $node = $self->getNode_jsig_TreePath($treePath);
        if (defined($node)) {
            if ((Scalar::Util::blessed($node->getUserObject()) && $node->getUserObject()->isa('org::allbinary::graphics::j2me::workarea::canvas::CanvasTreeLabel'))) {
                $self->removeCanvas($node);
            } else {
                $self->removeGraphicItem($node);
            }
        }
        my $parent = $node->getParent();
        $parent->remove($node);
}


# throws Exception
sub copy_j0 {
    my ($self) = @_;
        my $treePath = $self->{workAreaJTree}->getSelectionPath();
        $self->copy($treePath);
        $self->updateTree();
        $self->expand();
        $self->repaint();
}


# throws Exception
sub copy_j1 {
    my ($self, $treePath) = @_;
        my $node = $self->getNode_jsig_TreePath($treePath);
        if (defined($node)) {
            if ((Scalar::Util::blessed($node->getUserObject()) && $node->getUserObject()->isa('org::allbinary::graphics::j2me::workarea::canvas::CanvasTreeLabel'))) {
                'org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEventService'->fire(($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEvent'} // java::lang::Object::jload('org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEvent'))->new(($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEventSource'} // java::lang::Object::jload('org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEventSource'))->new(($org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEventService::DUPLICATE // java::lang::Object::jstatic('org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEventService', 'DUPLICATE')), $node)));
            } else {
                'org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEventService'->fire(($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEvent'} // java::lang::Object::jload('org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEvent'))->new(($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEventSource'} // java::lang::Object::jload('org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEventSource'))->new(($org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEventService::DUPLICATE // java::lang::Object::jstatic('org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEventService', 'DUPLICATE')), $node)));
            }
        }
}

sub copy {
    my ($invocant, @arguments) = @_;
    return copy_j0($invocant, @arguments) if scalar(@arguments) == 0;
    return copy_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return $invocant->SUPER::copy(@arguments) if __PACKAGE__->can('SUPER::copy');
    die "No method copy takes " . scalar(@arguments) . " arguments";
}


# throws Exception
sub rotate {
    my ($self, $treePath, $angle) = @_;
    return $self->SUPER::rotate(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::rotate');
        my $node = $self->getNode_jsig_TreePath($treePath);
        if (defined($node)) {
            if ((Scalar::Util::blessed($node->getUserObject()) && $node->getUserObject()->isa('org::allbinary::graphics::j2me::workarea::canvas::CanvasTreeLabel'))) {
                'org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEventService'->fire(($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEvent'} // java::lang::Object::jload('org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEvent'))->new(($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEventSource'} // java::lang::Object::jload('org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEventSource'))->new(($org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEventService::ROTATE // java::lang::Object::jstatic('org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEventService', 'ROTATE')), $angle, $node)));
            } else {
                'org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEventService'->fire(($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEvent'} // java::lang::Object::jload('org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEvent'))->new(($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEventSource'} // java::lang::Object::jload('org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEventSource'))->new(($org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEventService::ROTATE // java::lang::Object::jstatic('org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEventService', 'ROTATE')), $angle, $node)));
            }
        }
}


sub getRootTreeNode {
    my ($self) = @_;
    return $self->SUPER::getRootTreeNode(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getRootTreeNode');
        return $self->{rootTreeNode};
}


sub expand_j0 {
    my ($self) = @_;
        $self->{workAreaJTree}->expandRow(0);
        $self->{workAreaJTree}->expandRow(1);
}


sub expand_j1 {
    my ($self, $treePath) = @_;
        $self->{workAreaJTree}->expandPath($treePath);
}

sub expand {
    my ($invocant, @arguments) = @_;
    return expand_j0($invocant, @arguments) if scalar(@arguments) == 0;
    return expand_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return $invocant->SUPER::expand(@arguments) if __PACKAGE__->can('SUPER::expand');
    die "No method expand takes " . scalar(@arguments) . " arguments";
}


sub initComponents {
    my ($self) = @_;
    return $self->SUPER::initComponents(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::initComponents');
        $self->{itemJPopupMenu} = 'javax::swing::JPopupMenu'->new();
        $self->{deleteJMenuItem} = 'javax::swing::JMenuItem'->new();
        $self->{copyJMenuItem} = 'javax::swing::JMenuItem'->new();
        $self->{rotateJMenuItem} = 'javax::swing::JMenuItem'->new();
        $self->{itemJScrollPane1} = 'javax::swing::JScrollPane'->new();
        $self->{workAreaPropertiesJPanel} = 'javax::swing::JPanel'->new();
        $self->{itemJPopupMenu}->addPopupMenuListener(do {
            package org::allbinary::graphics::j2me::workarea::WorkAreaJTreeJPanel::AnonymousN69996 { our @ISA = ('javax::swing::event::PopupMenuListener', 'java::lang::Object');
            

            sub popupMenuCanceled {
                my ($self, $evt) = @_;
            }
            

            sub popupMenuWillBecomeInvisible {
                my ($self, $evt) = @_;
                $self->{jouter}->itemJPopupMenuPopupMenuWillBecomeInvisible($evt);
            }
            

            sub popupMenuWillBecomeVisible {
                my ($self, $evt) = @_;
                $self->{jouter}->itemJPopupMenuPopupMenuWillBecomeVisible($evt);
            }
            }
            my $anonymous = 'org::allbinary::graphics::j2me::workarea::WorkAreaJTreeJPanel::AnonymousN69996'->can('new') ? 'org::allbinary::graphics::j2me::workarea::WorkAreaJTreeJPanel::AnonymousN69996'->new() : bless({}, 'org::allbinary::graphics::j2me::workarea::WorkAreaJTreeJPanel::AnonymousN69996'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->{deleteJMenuItem}->setText("Delete");
        $self->{deleteJMenuItem}->addMouseListener(do {
            package org::allbinary::graphics::j2me::workarea::WorkAreaJTreeJPanel::AnonymousN70244 { our @ISA = ('java::awt::event::MouseAdapter', 'java::lang::Object');
            

            sub mousePressed {
                my ($self, $evt) = @_;
                $self->{jouter}->deleteJMenuItemMousePressed($evt);
            }
            }
            my $anonymous = 'org::allbinary::graphics::j2me::workarea::WorkAreaJTreeJPanel::AnonymousN70244'->can('new') ? 'org::allbinary::graphics::j2me::workarea::WorkAreaJTreeJPanel::AnonymousN70244'->new() : bless({}, 'org::allbinary::graphics::j2me::workarea::WorkAreaJTreeJPanel::AnonymousN70244'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->{itemJPopupMenu}->add($self->{deleteJMenuItem});
        $self->{copyJMenuItem}->setText("Copy");
        $self->{copyJMenuItem}->addMouseListener(do {
            package org::allbinary::graphics::j2me::workarea::WorkAreaJTreeJPanel::AnonymousN70420 { our @ISA = ('java::awt::event::MouseAdapter', 'java::lang::Object');
            

            sub mousePressed {
                my ($self, $evt) = @_;
                $self->{jouter}->copyJMenuItemMousePressed($evt);
            }
            }
            my $anonymous = 'org::allbinary::graphics::j2me::workarea::WorkAreaJTreeJPanel::AnonymousN70420'->can('new') ? 'org::allbinary::graphics::j2me::workarea::WorkAreaJTreeJPanel::AnonymousN70420'->new() : bless({}, 'org::allbinary::graphics::j2me::workarea::WorkAreaJTreeJPanel::AnonymousN70420'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->{itemJPopupMenu}->add($self->{copyJMenuItem});
        $self->{rotateJMenuItem}->setText("Rotate 45*");
        $self->{rotateJMenuItem}->addMouseListener(do {
            package org::allbinary::graphics::j2me::workarea::WorkAreaJTreeJPanel::AnonymousN70596 { our @ISA = ('java::awt::event::MouseAdapter', 'java::lang::Object');
            

            sub mousePressed {
                my ($self, $evt) = @_;
                $self->{jouter}->rotateJMenuItemMousePressed($evt);
            }
            }
            my $anonymous = 'org::allbinary::graphics::j2me::workarea::WorkAreaJTreeJPanel::AnonymousN70596'->can('new') ? 'org::allbinary::graphics::j2me::workarea::WorkAreaJTreeJPanel::AnonymousN70596'->new() : bless({}, 'org::allbinary::graphics::j2me::workarea::WorkAreaJTreeJPanel::AnonymousN70596'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->{itemJPopupMenu}->add($self->{rotateJMenuItem});
        $self->setLayout('java::awt::GridLayout'->new(1, 1));
        $self->{workAreaPropertiesJPanel}->addMouseListener(do {
            package org::allbinary::graphics::j2me::workarea::WorkAreaJTreeJPanel::AnonymousN70780 { our @ISA = ('java::awt::event::MouseAdapter', 'java::lang::Object');
            

            sub mousePressed {
                my ($self, $evt) = @_;
                $self->{jouter}->workAreaPropertiesJPanelMousePressed($evt);
            }
            }
            my $anonymous = 'org::allbinary::graphics::j2me::workarea::WorkAreaJTreeJPanel::AnonymousN70780'->can('new') ? 'org::allbinary::graphics::j2me::workarea::WorkAreaJTreeJPanel::AnonymousN70780'->new() : bless({}, 'org::allbinary::graphics::j2me::workarea::WorkAreaJTreeJPanel::AnonymousN70780'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->{workAreaPropertiesJPanel}->setLayout('java::awt::GridLayout'->new(1, 0));
        $self->{itemJScrollPane1}->setViewportView($self->{workAreaPropertiesJPanel});
        $self->add($self->{itemJScrollPane1});
}


sub rotateJMenuItemMousePressed {
    my ($self, $evt) = @_;
    return $self->SUPER::rotateJMenuItemMousePressed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::rotateJMenuItemMousePressed');
        try {
            my $treePath = $self->{workAreaJTree}->getSelectionPath();
            $self->rotate($treePath, 45);
            $self->updateTree();
            $self->expand();
            $self->repaint();
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "rotateJMenuItemMousePressed", $e);
            } else { die $jexception; }}
}


sub workAreaJTreeMousePressed {
    my ($self, $evt) = @_;
    return $self->SUPER::workAreaJTreeMousePressed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::workAreaJTreeMousePressed');
        try {
            my $selectedTreePathArray = $self->{workAreaJTree}->getSelectionPaths();
            my $list = $self->getNode_jsig_TreePathArray($selectedTreePathArray);
            if ($list->size() > 0) {
                if (java::lang::Object::jsame(($evt->getModifiers() & $evt->{BUTTON3_MASK}), $evt->{BUTTON3_MASK})
            ) {
                    for (my $index = 0; $index < scalar(@{$selectedTreePathArray}); $index++) {
                        my $defaultMutableTreeNode = $list->get($index);
                        if ((Scalar::Util::blessed($defaultMutableTreeNode->getUserObject()) && $defaultMutableTreeNode->getUserObject()->isa('org::allbinary::graphics::j2me::workarea::canvas::CanvasTreeLabel'))) {
                            $self->{itemJPopupMenu}->show($self, $evt->getX(), $evt->getY());
                        } else {
                            $self->{itemJPopupMenu}->show($self, $evt->getX(), $evt->getY());
                        }
                    }
                }
                if (java::lang::Object::jsame(($evt->getModifiers() & $evt->{BUTTON1_MASK}), $evt->{BUTTON1_MASK})
            ) {
                    $self->deselectAll();
                    for (my $index = 0; $index < scalar(@{$selectedTreePathArray}); $index++) {
                        my $defaultMutableTreeNode = $list->get($index);
                        if ((Scalar::Util::blessed($defaultMutableTreeNode->getUserObject()) && $defaultMutableTreeNode->getUserObject()->isa('org::allbinary::graphics::j2me::workarea::canvas::CanvasTreeLabel'))) {
                            'org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEventService'->fire(($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEvent'} // java::lang::Object::jload('org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEvent'))->new(($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEventSource'} // java::lang::Object::jload('org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEventSource'))->new(($org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEventService::SELECT // java::lang::Object::jstatic('org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEventService', 'SELECT')), $defaultMutableTreeNode)));
                        } else {
                            $self->selectGraphicItem($defaultMutableTreeNode);
                        }
                    }
                }
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "workAreaJTreeMousePressed", $e);
            } else { die $jexception; }}
}


sub itemJPopupMenuPopupMenuWillBecomeInvisible {
    my ($self, $evt) = @_;
    return $self->SUPER::itemJPopupMenuPopupMenuWillBecomeInvisible(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::itemJPopupMenuPopupMenuWillBecomeInvisible');
}


sub itemJPopupMenuPopupMenuWillBecomeVisible {
    my ($self, $evt) = @_;
    return $self->SUPER::itemJPopupMenuPopupMenuWillBecomeVisible(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::itemJPopupMenuPopupMenuWillBecomeVisible');
}


sub copyJMenuItemMousePressed {
    my ($self, $evt) = @_;
    return $self->SUPER::copyJMenuItemMousePressed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::copyJMenuItemMousePressed');
        try {
            $self->copy();
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "copyJMenuItemMousePressed", $e);
            } else { die $jexception; }}
}


sub deleteJMenuItemMousePressed {
    my ($self, $evt) = @_;
    return $self->SUPER::deleteJMenuItemMousePressed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::deleteJMenuItemMousePressed');
        try {
            my $selectedTreePathArray = $self->{workAreaJTree}->getSelectionPaths();
            for (my $index = 0; $index < scalar(@{$selectedTreePathArray}); $index++) {
                my $treePath = $selectedTreePathArray->[$index];
                $self->remove($treePath);
                $self->updateTree();
                $self->expand();
                $self->repaint();
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "deleteJMenuItemMousePressed", $e);
            } else { die $jexception; }}
}


sub workAreaPropertiesJPanelMousePressed {
    my ($self, $evt) = @_;
    return $self->SUPER::workAreaPropertiesJPanelMousePressed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::workAreaPropertiesJPanelMousePressed');
}

use java::lang::Object ();
# use javax::swing::JTree ();
# use javax::swing::tree::DefaultMutableTreeNode ();
# use javax::swing::tree::MutableTreeNode ();
# use javax::swing::tree::TreePath ();
# lazy: use org::allbinary::graphics::j2me::workarea::canvas::CanvasTreeLabel ();
# lazy: use org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEvent ();
use org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEventService ();
# lazy: use org::allbinary::graphics::j2me::workarea::canvas::event::MyCanvasEventSource ();
# lazy: use org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEvent ();
use org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEventService ();
# lazy: use org::allbinary::graphics::j2me::workarea::tools::event::MyGraphicItemEventSource ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# use java::awt::GridLayout ();
# use java::awt::event::MouseAdapter ();
# use java::awt::event::MouseEvent ();
# use javax::swing::JMenuItem ();
# use javax::swing::JPanel ();
# use javax::swing::JPopupMenu ();
# use javax::swing::JScrollPane ();
# use javax::swing::event::PopupMenuEvent ();
# use javax::swing::event::PopupMenuListener ();

1;

