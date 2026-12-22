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

package org::allbinary::input::automation::module::generic::configuration::profile::actions::script::GenericProfileActionScriptJPanel;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use Scalar::Util ();
use parent -norequire,'java::lang::Object','org::allbinary::input::automation::actions::script::JTreeInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{defaultMutableTreeNode} = 'javax::swing::tree::DefaultMutableTreeNode'->new("Root");
    $self->{genericProfileActionScript} = undef unless exists $self->{genericProfileActionScript};
    $self->{actionScriptJTree} = undef unless exists $self->{actionScriptJTree};
    $self->{jScrollPane1} = undef unless exists $self->{jScrollPane1};
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, $self->{commonStrings}->{CONSTRUCTOR});
        $self->initComponents();
    return $self;
}


sub updateJTree {
    my ($self) = @_;
    return $self->SUPER::updateJTree(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::updateJTree');
        my $defaultTreeModel = 'javax::swing::tree::DefaultTreeModel'->new($self->getGenericProfileActionScript());
        $self->getActionScriptJTree()->setModel($defaultTreeModel);
        $self->repaint();
        $self->{logUtil}->putF("Updated UI", $self, "updateJTree");
}


sub getGenericProfileActionScript {
    my ($self) = @_;
    return $self->SUPER::getGenericProfileActionScript(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getGenericProfileActionScript');
        return $self->{genericProfileActionScript};
}


sub setGenericProfileActionScript {
    my ($self, $genericProfileActionScript) = @_;
    return $self->SUPER::setGenericProfileActionScript(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setGenericProfileActionScript');
        $self->{genericProfileActionScript} = $genericProfileActionScript;
}


sub getActionScriptJTree {
    my ($self) = @_;
    return $self->SUPER::getActionScriptJTree(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getActionScriptJTree');
        return $self->{actionScriptJTree};
}


sub setActionScriptJTree {
    my ($self, $actionScriptJTree) = @_;
    return $self->SUPER::setActionScriptJTree(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setActionScriptJTree');
        $self->{actionScriptJTree} = $actionScriptJTree;
}


sub initComponents {
    my ($self) = @_;
    return $self->SUPER::initComponents(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::initComponents');
        $self->{jScrollPane1} = 'javax::swing::JScrollPane'->new();
        $self->{actionScriptJTree} = 'javax::swing::JTree'->new();
        $self->setLayout('java::awt::GridLayout'->new(1, 0));
        $self->{actionScriptJTree}->setPreferredSize('java::awt::Dimension'->new(500, 500));
        $self->{actionScriptJTree}->addMouseListener(do {
            package org::allbinary::input::automation::module::generic::configuration::profile::actions::script::GenericProfileActionScriptJPanel::AnonymousN66909 { our @ISA = ('java::awt::event::MouseAdapter', 'java::lang::Object');
            

            sub mouseClicked {
                my ($self, $evt) = @_;
                $self->{jouter}->actionScriptJTreeMouseClicked($evt);
            }
            

            sub mouseReleased {
                my ($self, $evt) = @_;
                $self->{jouter}->actionScriptJTreeMouseReleased($evt);
            }
            }
            my $anonymous = 'org::allbinary::input::automation::module::generic::configuration::profile::actions::script::GenericProfileActionScriptJPanel::AnonymousN66909'->can('new') ? 'org::allbinary::input::automation::module::generic::configuration::profile::actions::script::GenericProfileActionScriptJPanel::AnonymousN66909'->new() : bless({}, 'org::allbinary::input::automation::module::generic::configuration::profile::actions::script::GenericProfileActionScriptJPanel::AnonymousN66909'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->{jScrollPane1}->setViewportView($self->{actionScriptJTree});
        $self->add($self->{jScrollPane1});
}


sub actionScriptJTreeMouseReleased {
    my ($self, $evt) = @_;
    return $self->SUPER::actionScriptJTreeMouseReleased(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::actionScriptJTreeMouseReleased');
        my $button = $evt->getButton();
        if ($button == ($java::awt::event::MouseEvent::BUTTON3 // java::lang::Object::jstatic('java::awt::event::MouseEvent', 'BUTTON3'))) {
            my $treePath = $self->getActionScriptJTree()->getSelectionPath();
            if (defined($treePath)) {
                my $anyType = $treePath->getLastPathComponent();
                if ((Scalar::Util::blessed($anyType) && $anyType->isa('org::allbinary::input::automation::actions::script::condition::CustomTreeNodeInterface'))) {
                    my $customTreeNodeInterface = $anyType;
                    my $jPopupMenu = $customTreeNodeInterface->getJPopupMenu();
                    $jPopupMenu->show($evt->getSource(), $evt->getX(), $evt->getY());
                }
            }
        }
}


sub actionScriptJTreeMouseClicked {
    my ($self, $evt) = @_;
    return $self->SUPER::actionScriptJTreeMouseClicked(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::actionScriptJTreeMouseClicked');
}

use java::lang::Object ();
# use java::awt::event::MouseEvent ();
# use javax::swing::JPopupMenu ();
# use javax::swing::JComponent ();
# use javax::swing::tree::DefaultMutableTreeNode ();
# use javax::swing::tree::DefaultTreeModel ();
# use javax::swing::tree::TreePath ();
use org::allbinary::input::automation::actions::script::JTreeInterface ();
# lazy: use org::allbinary::input::automation::actions::script::condition::CustomTreeNodeInterface ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# use java::awt::Dimension ();
# use java::awt::GridLayout ();
# use java::awt::event::MouseAdapter ();
# use javax::swing::JPanel ();
# use javax::swing::JScrollPane ();
# use javax::swing::JTree ();

1;

