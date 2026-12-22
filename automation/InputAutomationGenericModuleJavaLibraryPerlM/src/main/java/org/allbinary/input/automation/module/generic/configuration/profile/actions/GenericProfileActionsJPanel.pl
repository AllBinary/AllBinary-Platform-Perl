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

package org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionsJPanel;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{genericProfileActions} = undef unless exists $self->{genericProfileActions};
    $self->{genericProfileActionJPanel} = undef unless exists $self->{genericProfileActionJPanel};
    $self->{blankGenericProfileActionJPanel} = undef unless exists $self->{blankGenericProfileActionJPanel};
    $self->{deleteActionJButton} = undef unless exists $self->{deleteActionJButton};
    $self->{genericProfileActionsJList} = undef unless exists $self->{genericProfileActionsJList};
    $self->{genericProfileActionsJPanel} = undef unless exists $self->{genericProfileActionsJPanel};
    $self->{genericProfileActionsJScrollPane} = undef unless exists $self->{genericProfileActionsJScrollPane};
    $self->{newActionJButton} = undef unless exists $self->{newActionJButton};
    $self->{newProfileActionJDialog} = undef unless exists $self->{newProfileActionJDialog};
    $self->{newProfileActionJLabel} = undef unless exists $self->{newProfileActionJLabel};
    $self->{newProfileActionJTextField} = undef unless exists $self->{newProfileActionJTextField};
    $self->{okNewProfileActionJButton} = undef unless exists $self->{okNewProfileActionJButton};
    $self->{saveJButton} = undef unless exists $self->{saveJButton};
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->initComponents();
    return $self;
}


sub initComponents {
    my ($self) = @_;
    return $self->SUPER::initComponents(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::initComponents');
        $self->{newProfileActionJDialog} = 'javax::swing::JDialog'->new();
        $self->{newProfileActionJLabel} = 'javax::swing::JLabel'->new();
        $self->{okNewProfileActionJButton} = 'javax::swing::JButton'->new();
        $self->{newProfileActionJTextField} = 'javax::swing::JTextField'->new();
        $self->{genericProfileActionsJPanel} = 'javax::swing::JPanel'->new();
        $self->{genericProfileActionsJScrollPane} = 'javax::swing::JScrollPane'->new();
        $self->{genericProfileActionsJList} = 'javax::swing::JList'->new();
        $self->{newActionJButton} = 'javax::swing::JButton'->new();
        $self->{deleteActionJButton} = 'javax::swing::JButton'->new();
        $self->{saveJButton} = 'javax::swing::JButton'->new();
        $self->{blankGenericProfileActionJPanel} = 'javax::swing::JPanel'->new();
        $self->{newProfileActionJDialog}->setMinimumSize('java::awt::Dimension'->new(250, 150));
        $self->{newProfileActionJDialog}->setResizable(0);
        $self->{newProfileActionJLabel}->setText("New Action Name");
        $self->{okNewProfileActionJButton}->setText("Ok");
        $self->{okNewProfileActionJButton}->addActionListener(do {
            package org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionsJPanel::AnonymousN66752 { our @ISA = ('java::awt::event::ActionListener', 'java::lang::Object');
            

            sub actionPerformed {
                my ($self, $evt) = @_;
                $self->{jouter}->okNewProfileActionJButtonActionPerformed($evt);
            }
            }
            my $anonymous = 'org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionsJPanel::AnonymousN66752'->can('new') ? 'org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionsJPanel::AnonymousN66752'->new() : bless({}, 'org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionsJPanel::AnonymousN66752'); $anonymous->{jouter} = $self; $anonymous
        });
        my $newProfileActionJDialogLayout = 'javax::swing::GroupLayout'->new($self->{newProfileActionJDialog}->getContentPane());
        $self->{newProfileActionJDialog}->getContentPane()->setLayout($newProfileActionJDialogLayout);
        $newProfileActionJDialogLayout->setHorizontalGroup($newProfileActionJDialogLayout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGroup($newProfileActionJDialogLayout->createSequentialGroup()->addGroup($newProfileActionJDialogLayout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGroup($newProfileActionJDialogLayout->createSequentialGroup()->addGap(93, 93, 93)->addComponent($self->{okNewProfileActionJButton}))->addGroup($newProfileActionJDialogLayout->createSequentialGroup()->addGap(75, 75, 75)->addComponent($self->{newProfileActionJLabel}))->addGroup($newProfileActionJDialogLayout->createSequentialGroup()->addGap(29, 29, 29)->addComponent($self->{newProfileActionJTextField}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), 178, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')))))->addContainerGap(34, 32767)));
        $newProfileActionJDialogLayout->setVerticalGroup($newProfileActionJDialogLayout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{TRAILING}, $newProfileActionJDialogLayout->createSequentialGroup()->addContainerGap()->addComponent($self->{newProfileActionJLabel})->addGap(21, 21, 21)->addComponent($self->{newProfileActionJTextField}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')))->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED}, 20, 32767)->addComponent($self->{okNewProfileActionJButton})->addContainerGap()));
        $self->{genericProfileActionsJPanel}->setPreferredSize('java::awt::Dimension'->new(10000, 10000));
        $self->{genericProfileActionsJList}->addListSelectionListener(do {
            package org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionsJPanel::AnonymousN67750 { our @ISA = ('javax::swing::event::ListSelectionListener', 'java::lang::Object');
            

            sub valueChanged {
                my ($self, $evt) = @_;
                $self->{jouter}->genericProfileActionsJListValueChanged($evt);
            }
            }
            my $anonymous = 'org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionsJPanel::AnonymousN67750'->can('new') ? 'org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionsJPanel::AnonymousN67750'->new() : bless({}, 'org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionsJPanel::AnonymousN67750'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->{genericProfileActionsJScrollPane}->setViewportView($self->{genericProfileActionsJList});
        $self->{newActionJButton}->setText("New");
        $self->{newActionJButton}->addActionListener(do {
            package org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionsJPanel::AnonymousN67926 { our @ISA = ('java::awt::event::ActionListener', 'java::lang::Object');
            

            sub actionPerformed {
                my ($self, $evt) = @_;
                $self->{jouter}->newActionJButtonActionPerformed($evt);
            }
            }
            my $anonymous = 'org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionsJPanel::AnonymousN67926'->can('new') ? 'org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionsJPanel::AnonymousN67926'->new() : bless({}, 'org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionsJPanel::AnonymousN67926'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->{deleteActionJButton}->setText("Delete");
        $self->{deleteActionJButton}->addActionListener(do {
            package org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionsJPanel::AnonymousN68065 { our @ISA = ('java::awt::event::ActionListener', 'java::lang::Object');
            

            sub actionPerformed {
                my ($self, $evt) = @_;
                $self->{jouter}->deleteActionJButtonActionPerformed($evt);
            }
            }
            my $anonymous = 'org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionsJPanel::AnonymousN68065'->can('new') ? 'org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionsJPanel::AnonymousN68065'->new() : bless({}, 'org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionsJPanel::AnonymousN68065'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->{saveJButton}->setText("Save");
        $self->{saveJButton}->addActionListener(do {
            package org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionsJPanel::AnonymousN68204 { our @ISA = ('java::awt::event::ActionListener', 'java::lang::Object');
            

            sub actionPerformed {
                my ($self, $evt) = @_;
                $self->{jouter}->saveJButtonActionPerformed($evt);
            }
            }
            my $anonymous = 'org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionsJPanel::AnonymousN68204'->can('new') ? 'org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionsJPanel::AnonymousN68204'->new() : bless({}, 'org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionsJPanel::AnonymousN68204'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->{blankGenericProfileActionJPanel}->setMinimumSize('java::awt::Dimension'->new(500, 300));
        my $blankGenericProfileActionJPanelLayout = 'javax::swing::GroupLayout'->new($self->{blankGenericProfileActionJPanel});
        $self->{blankGenericProfileActionJPanel}->setLayout($blankGenericProfileActionJPanelLayout);
        $blankGenericProfileActionJPanelLayout->setHorizontalGroup($blankGenericProfileActionJPanelLayout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGap(0, 500, 32767));
        $blankGenericProfileActionJPanelLayout->setVerticalGroup($blankGenericProfileActionJPanelLayout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGap(0, 296, 32767));
        my $genericProfileActionsJPanelLayout = 'javax::swing::GroupLayout'->new($self->{genericProfileActionsJPanel});
        $self->{genericProfileActionsJPanel}->setLayout($genericProfileActionsJPanelLayout);
        $genericProfileActionsJPanelLayout->setHorizontalGroup($genericProfileActionsJPanelLayout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGroup($genericProfileActionsJPanelLayout->createSequentialGroup()->addComponent($self->{genericProfileActionsJScrollPane}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), 95, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')))->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED})->addComponent($self->{blankGenericProfileActionJPanel}, ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), 32767))->addGroup($genericProfileActionsJPanelLayout->createSequentialGroup()->addComponent($self->{newActionJButton})->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED})->addComponent($self->{deleteActionJButton})->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED})->addComponent($self->{saveJButton})->addContainerGap()));
        $genericProfileActionsJPanelLayout->setVerticalGroup($genericProfileActionsJPanelLayout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGroup($genericProfileActionsJPanelLayout->createSequentialGroup()->addGroup($genericProfileActionsJPanelLayout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{BASELINE})->addComponent($self->{newActionJButton})->addComponent($self->{deleteActionJButton})->addComponent($self->{saveJButton}))->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED})->addGroup($genericProfileActionsJPanelLayout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING}, 0)->addComponent($self->{blankGenericProfileActionJPanel}, 0, 296, 32767)->addComponent($self->{genericProfileActionsJScrollPane}, ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), 296, 32767))->addContainerGap(($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), 32767)));
        my $layout = 'javax::swing::GroupLayout'->new($self);
        $self->setLayout($layout);
        $layout->setHorizontalGroup($layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGroup($layout->createSequentialGroup()->addComponent($self->{genericProfileActionsJPanel}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), 596, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')))->addContainerGap(($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), 32767)));
        $layout->setVerticalGroup($layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addComponent($self->{genericProfileActionsJPanel}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), 336, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE'))));
}


sub setModel {
    my ($self) = @_;
    return $self->SUPER::setModel(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::setModel');
        my $defaultListModelHelper = $self->getGenericProfileActions()->getDefaultListModelHelper();
        if ($defaultListModelHelper->getListModel()->getSize() > 0) {
            $self->{genericProfileActionsJList}->setModel($defaultListModelHelper->getListModel());
        }
}


sub saveJButtonActionPerformed {
    my ($self, $evt) = @_;
    return $self->SUPER::saveJButtonActionPerformed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::saveJButtonActionPerformed');
        try {
            $self->getGenericProfileActions()->save();
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "saveJButtonActionPerformed", $e);
            } else { die $jexception; }}
}


sub updateProfileActionUI {
    my ($self, $profileActionNameString) = @_;
    return $self->SUPER::updateProfileActionUI(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::updateProfileActionUI');
        $self->{blankGenericProfileActionJPanel}->removeAll();
        if (defined($profileActionNameString)) {
            my $genericProfileAction = $self->getGenericProfileActions()->getAction($profileActionNameString);
            $self->setGenericProfileActionJPanel(($java::lang::Object::jloaded{'org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionJPanel'} // java::lang::Object::jload('org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionJPanel'))->new());
            $self->getGenericProfileActionJPanel()->setGenericProfileAction($genericProfileAction);
            $self->getGenericProfileActionJPanel()->updateProfileActionUI();
            my $layout = $self->{blankGenericProfileActionJPanel}->getLayout();
            $layout->setHorizontalGroup($layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGap(0, 395, 32767)->addComponent($self->getGenericProfileActionJPanel(), ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE'))));
            $layout->setVerticalGroup($layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGap(0, 256, 32767)->addComponent($self->getGenericProfileActionJPanel(), ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE'))));
            $self->{logUtil}->putF("Setting Configuration Profile Actions JPanel", $self, "genericProfileActionsJListValueChanged");
        }
}


sub genericProfileActionsJListValueChanged {
    my ($self, $evt) = @_;
    return $self->SUPER::genericProfileActionsJListValueChanged(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::genericProfileActionsJListValueChanged');
        try {
            my $profileActionNameString = $self->{genericProfileActionsJList}->getSelectedValue();
            $self->updateProfileActionUI($profileActionNameString);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "genericProfileActionsJListValueChanged", $e);
            } else { die $jexception; }}
}


sub okNewProfileActionJButtonActionPerformed {
    my ($self, $evt) = @_;
    return $self->SUPER::okNewProfileActionJButtonActionPerformed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::okNewProfileActionJButtonActionPerformed');
        try {
            my $newActionName = $self->{newProfileActionJTextField}->getText();
            $self->getGenericProfileActions()->add($newActionName);
            $self->setModel();
            $self->{genericProfileActionsJList}->setSelectedValue($newActionName, 1);
            $self->{newProfileActionJDialog}->setVisible(0);
            $self->updateProfileActionUI($newActionName);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "okNewProfileActionJButtonActionPerformed", $e);
            } else { die $jexception; }}
}


sub deleteActionJButtonActionPerformed {
    my ($self, $evt) = @_;
    return $self->SUPER::deleteActionJButtonActionPerformed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::deleteActionJButtonActionPerformed');
        try {
            my $anyType = $self->{genericProfileActionsJList}->getSelectedValues();
            for (my $index = 0; $index < scalar(@{$anyType}); $index++) {
                my $nextSelectedValueString = $anyType->[$index];
                $self->getGenericProfileActions()->remove($nextSelectedValueString);
            }
            $self->selectFirstElement();
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "deleteActionJButtonActionPerformed", $e);
            } else { die $jexception; }}
}


# throws Exception
sub selectFirstElement {
    my ($self) = @_;
    return $self->SUPER::selectFirstElement(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::selectFirstElement');
        $self->setModel();
        if ($self->{genericProfileActionsJList}->getModel()->getSize() > 0) {
            $self->{genericProfileActionsJList}->setSelectedValue($self->{genericProfileActionsJList}->getModel()->getElementAt(0), 1);
            $self->updateProfileActionUI($self->{genericProfileActionsJList}->getModel()->getElementAt(0));
        } else {
            $self->{blankGenericProfileActionJPanel}->removeAll();
            $self->{blankGenericProfileActionJPanel}->repaint();
        }
}


sub getGenericProfileActionJPanel {
    my ($self) = @_;
    return $self->SUPER::getGenericProfileActionJPanel(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getGenericProfileActionJPanel');
        return $self->{genericProfileActionJPanel};
}


sub setGenericProfileActionJPanel {
    my ($self, $genericProfileActionJPanel) = @_;
    return $self->SUPER::setGenericProfileActionJPanel(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setGenericProfileActionJPanel');
        $self->{genericProfileActionJPanel} = $genericProfileActionJPanel;
}


sub getGenericProfileActions {
    my ($self) = @_;
    return $self->SUPER::getGenericProfileActions(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getGenericProfileActions');
        return $self->{genericProfileActions};
}


sub setGenericProfileActions {
    my ($self, $genericProfileActions) = @_;
    return $self->SUPER::setGenericProfileActions(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setGenericProfileActions');
        $self->{genericProfileActions} = $genericProfileActions;
}


sub newActionJButtonActionPerformed {
    my ($self, $evt) = @_;
    return $self->SUPER::newActionJButtonActionPerformed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::newActionJButtonActionPerformed');
        $self->{newProfileActionJDialog}->setVisible(1);
}

use java::lang::Object ();
# lazy: use org::allbinary::input::automation::module::DefaultListModelHelper ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# use java::awt::Dimension ();
# use java::awt::event::ActionEvent ();
# use java::awt::event::ActionListener ();
# use javax::swing::GroupLayout ();
# use javax::swing::JButton ();
# use javax::swing::JDialog ();
# use javax::swing::JLabel ();
# use javax::swing::JList ();
# use javax::swing::JPanel ();
# use javax::swing::JScrollPane ();
# use javax::swing::JTextField ();
# use javax::swing::LayoutStyle ();
# use javax::swing::event::ListSelectionEvent ();
# use javax::swing::event::ListSelectionListener ();
# lazy: use org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionJPanel ();

1;

