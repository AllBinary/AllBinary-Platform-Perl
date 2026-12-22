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

package org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionJPanel;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{genericProfileAction} = undef unless exists $self->{genericProfileAction};
    $self->{genericProfileActionScriptJPanel} = undef unless exists $self->{genericProfileActionScriptJPanel};
    $self->{blankProfileActionScriptJPanel} = undef unless exists $self->{blankProfileActionScriptJPanel};
    $self->{genericProfileActionScriptJScrollPane} = undef unless exists $self->{genericProfileActionScriptJScrollPane};
    $self->{ifJLabel} = undef unless exists $self->{ifJLabel};
    $self->{newAlwaysJButton} = undef unless exists $self->{newAlwaysJButton};
    $self->{newColorAtJButton} = undef unless exists $self->{newColorAtJButton};
    $self->{newTimeIntervalJButton} = undef unless exists $self->{newTimeIntervalJButton};
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->initComponents();
    return $self;
}


sub updateProfileActionUI {
    my ($self) = @_;
    return $self->SUPER::updateProfileActionUI(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::updateProfileActionUI');
        $self->{blankProfileActionScriptJPanel}->removeAll();
        my $genericProfileActionScriptJPanel = ($java::lang::Object::jloaded{'org::allbinary::input::automation::module::generic::configuration::profile::actions::script::GenericProfileActionScriptJPanel'} // java::lang::Object::jload('org::allbinary::input::automation::module::generic::configuration::profile::actions::script::GenericProfileActionScriptJPanel'))->new();
        ($java::lang::Object::jloaded{'org::allbinary::input::automation::actions::script::JTreeInterfaceFactory'} // java::lang::Object::jload('org::allbinary::input::automation::actions::script::JTreeInterfaceFactory'))->getInstance()->set($genericProfileActionScriptJPanel);
        $self->setGenericProfileActionScriptJPanel($genericProfileActionScriptJPanel);
        $self->getGenericProfileActionScriptJPanel()->setGenericProfileActionScript($self->getGenericProfileAction()->getGenericProfileActionScript());
        $self->getGenericProfileActionScriptJPanel()->updateJTree();
        my $layout = $self->{blankProfileActionScriptJPanel}->getLayout();
        $layout->setHorizontalGroup($layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGap(0, 395, 32767)->addComponent($self->getGenericProfileActionScriptJPanel(), ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE'))));
        $layout->setVerticalGroup($layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGap(0, 256, 32767)->addComponent($self->getGenericProfileActionScriptJPanel(), ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE'))));
        $self->{logUtil}->putF("Updated UI", $self, "updateUI");
}


sub getGenericProfileAction {
    my ($self) = @_;
    return $self->SUPER::getGenericProfileAction(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getGenericProfileAction');
        return $self->{genericProfileAction};
}


sub setGenericProfileAction {
    my ($self, $genericProfileAction) = @_;
    return $self->SUPER::setGenericProfileAction(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setGenericProfileAction');
        $self->{genericProfileAction} = $genericProfileAction;
}


sub getGenericProfileActionScriptJPanel {
    my ($self) = @_;
    return $self->SUPER::getGenericProfileActionScriptJPanel(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getGenericProfileActionScriptJPanel');
        return $self->{genericProfileActionScriptJPanel};
}


sub setGenericProfileActionScriptJPanel {
    my ($self, $genericProfileActionScriptJPanel) = @_;
    return $self->SUPER::setGenericProfileActionScriptJPanel(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::input::automation::module::generic::configuration::profile::actions::script::GenericProfileActionScriptJPanel'))) && __PACKAGE__->can('SUPER::setGenericProfileActionScriptJPanel');
        $self->{genericProfileActionScriptJPanel} = $genericProfileActionScriptJPanel;
}


sub initComponents {
    my ($self) = @_;
    return $self->SUPER::initComponents(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::initComponents');
        $self->{genericProfileActionScriptJScrollPane} = 'javax::swing::JScrollPane'->new();
        $self->{blankProfileActionScriptJPanel} = 'javax::swing::JPanel'->new();
        $self->{ifJLabel} = 'javax::swing::JLabel'->new();
        $self->{newColorAtJButton} = 'javax::swing::JButton'->new();
        $self->{newTimeIntervalJButton} = 'javax::swing::JButton'->new();
        $self->{newAlwaysJButton} = 'javax::swing::JButton'->new();
        $self->setMinimumSize('java::awt::Dimension'->new(440, 275));
        $self->setPreferredSize('java::awt::Dimension'->new(440, 275));
        $self->{genericProfileActionScriptJScrollPane}->setPreferredSize('java::awt::Dimension'->new(474, 270));
        $self->{blankProfileActionScriptJPanel}->setMinimumSize('java::awt::Dimension'->new(400, 200));
        my $blankProfileActionScriptJPanelLayout = 'javax::swing::GroupLayout'->new($self->{blankProfileActionScriptJPanel});
        $self->{blankProfileActionScriptJPanel}->setLayout($blankProfileActionScriptJPanelLayout);
        $blankProfileActionScriptJPanelLayout->setHorizontalGroup($blankProfileActionScriptJPanelLayout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGap(0, 9996, 32767));
        $blankProfileActionScriptJPanelLayout->setVerticalGroup($blankProfileActionScriptJPanelLayout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGap(0, 9967, 32767));
        $self->{genericProfileActionScriptJScrollPane}->setViewportView($self->{blankProfileActionScriptJPanel});
        $self->{ifJLabel}->setText("Conditions:");
        $self->{newColorAtJButton}->setText("Color Range At");
        $self->{newColorAtJButton}->addActionListener(do {
            package org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionJPanel::AnonymousN67962 { our @ISA = ('java::awt::event::ActionListener', 'java::lang::Object');
            

            sub actionPerformed {
                my ($self, $evt) = @_;
                $self->{jouter}->newColorAtJButtonActionPerformed($evt);
            }
            }
            my $anonymous = 'org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionJPanel::AnonymousN67962'->can('new') ? 'org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionJPanel::AnonymousN67962'->new() : bless({}, 'org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionJPanel::AnonymousN67962'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->{newTimeIntervalJButton}->setText("Time Interval");
        $self->{newTimeIntervalJButton}->addActionListener(do {
            package org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionJPanel::AnonymousN68101 { our @ISA = ('java::awt::event::ActionListener', 'java::lang::Object');
            

            sub actionPerformed {
                my ($self, $evt) = @_;
                $self->{jouter}->newTimeIntervalJButtonActionPerformed($evt);
            }
            }
            my $anonymous = 'org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionJPanel::AnonymousN68101'->can('new') ? 'org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionJPanel::AnonymousN68101'->new() : bless({}, 'org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionJPanel::AnonymousN68101'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->{newAlwaysJButton}->setText("Always On/Off");
        $self->{newAlwaysJButton}->addActionListener(do {
            package org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionJPanel::AnonymousN68240 { our @ISA = ('java::awt::event::ActionListener', 'java::lang::Object');
            

            sub actionPerformed {
                my ($self, $evt) = @_;
                $self->{jouter}->newAlwaysJButtonActionPerformed($evt);
            }
            }
            my $anonymous = 'org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionJPanel::AnonymousN68240'->can('new') ? 'org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionJPanel::AnonymousN68240'->new() : bless({}, 'org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionJPanel::AnonymousN68240'); $anonymous->{jouter} = $self; $anonymous
        });
        my $layout = 'javax::swing::GroupLayout'->new($self);
        $self->setLayout($layout);
        $layout->setHorizontalGroup($layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGroup($layout->createSequentialGroup()->addComponent($self->{ifJLabel})->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED})->addComponent($self->{newColorAtJButton})->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED})->addComponent($self->{newTimeIntervalJButton})->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED})->addComponent($self->{newAlwaysJButton})->addContainerGap(61, 32767))->addComponent($self->{genericProfileActionScriptJScrollPane}, ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), 440, 32767));
        $layout->setVerticalGroup($layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGroup($layout->createSequentialGroup()->addGroup($layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{BASELINE})->addComponent($self->{ifJLabel}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), 14, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')))->addComponent($self->{newColorAtJButton})->addComponent($self->{newTimeIntervalJButton})->addComponent($self->{newAlwaysJButton}))->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED})->addComponent($self->{genericProfileActionScriptJScrollPane}, ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), 246, 32767)));
}


sub newTimeIntervalJButtonActionPerformed {
    my ($self, $evt) = @_;
    return $self->SUPER::newTimeIntervalJButtonActionPerformed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::newTimeIntervalJButtonActionPerformed');
        $self->{logUtil}->putF("New Time Interval Action Condition", $self, "newTimeIntervalJButtonActionPerformed");
        $self->getGenericProfileAction()->getGenericProfileActionScript()->addCondition(($java::lang::Object::jloaded{'org::allbinary::input::automation::actions::script::condition::TimeIntervalActionScriptCondition'} // java::lang::Object::jload('org::allbinary::input::automation::actions::script::condition::TimeIntervalActionScriptCondition'))->new());
        $self->updateProfileActionUI();
}


sub newAlwaysJButtonActionPerformed {
    my ($self, $evt) = @_;
    return $self->SUPER::newAlwaysJButtonActionPerformed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::newAlwaysJButtonActionPerformed');
        $self->{logUtil}->putF("New EveryTime Action Condition", $self, "newEveryTimeJButtonActionPerformed");
        $self->getGenericProfileAction()->getGenericProfileActionScript()->addCondition(($java::lang::Object::jloaded{'org::allbinary::input::automation::actions::script::condition::AlwaysActionScriptCondition'} // java::lang::Object::jload('org::allbinary::input::automation::actions::script::condition::AlwaysActionScriptCondition'))->new());
        $self->updateProfileActionUI();
}


sub newColorAtJButtonActionPerformed {
    my ($self, $evt) = @_;
    return $self->SUPER::newColorAtJButtonActionPerformed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::newColorAtJButtonActionPerformed');
        $self->{logUtil}->putF("New Color At Action Condition", $self, "newColorAtJButtonActionPerformed");
        $self->getGenericProfileAction()->getGenericProfileActionScript()->addCondition(($java::lang::Object::jloaded{'org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptCondition'} // java::lang::Object::jload('org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptCondition'))->new());
        $self->updateProfileActionUI();
}

use java::lang::Object ();
# lazy: use org::allbinary::input::automation::actions::script::JTreeInterfaceFactory ();
# lazy: use org::allbinary::input::automation::actions::script::condition::AlwaysActionScriptCondition ();
# lazy: use org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptCondition ();
# lazy: use org::allbinary::input::automation::actions::script::condition::ProfileActionScriptConditionInterface ();
# lazy: use org::allbinary::input::automation::actions::script::condition::TimeIntervalActionScriptCondition ();
# lazy: use org::allbinary::input::automation::module::generic::configuration::profile::actions::script::GenericProfileActionScriptJPanel ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# use java::awt::Dimension ();
# use java::awt::event::ActionEvent ();
# use java::awt::event::ActionListener ();
# use javax::swing::GroupLayout ();
# use javax::swing::JButton ();
# use javax::swing::JLabel ();
# use javax::swing::JPanel ();
# use javax::swing::JScrollPane ();
# use javax::swing::LayoutStyle ();

1;

