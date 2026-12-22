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

package org::allbinary::input::automation::actions::script::condition::AlwaysActionScriptConditionJPanel;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{alwaysActionScriptConditionInterface} = undef unless exists $self->{alwaysActionScriptConditionInterface};
    $self->{alwaysActionJButton} = undef unless exists $self->{alwaysActionJButton};
    $self->{alwaysActionJDialog} = undef unless exists $self->{alwaysActionJDialog};
    $self->{alwaysJComboBox} = undef unless exists $self->{alwaysJComboBox};
    $self->{jLabel1} = undef unless exists $self->{jLabel1};
    $self->{jLabel2} = undef unless exists $self->{jLabel2};
    $self->{okJButton} = undef unless exists $self->{okJButton};
    $self->{titleJLabel} = undef unless exists $self->{titleJLabel};
}


sub new {
    my ($class, $alwaysActionScriptConditionInterface) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, $self->{commonStrings}->{CONSTRUCTOR});
        $self->initComponents();
        $self->{alwaysActionScriptConditionInterface} = $alwaysActionScriptConditionInterface;
        $self->set();
    return $self;
}


sub set {
    my ($self) = @_;
    return $self->SUPER::set(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::set');
        if ($self->{alwaysActionScriptConditionInterface}->isIsOn()) {
            $self->{alwaysJComboBox}->setSelectedIndex(0);
        } else {
            $self->{alwaysJComboBox}->setSelectedIndex(1);
        }
        $self->{alwaysActionScriptConditionInterface}->log();
}


sub update {
    my ($self) = @_;
    return $self->SUPER::update(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::update');
        if ($self->{alwaysJComboBox}->getSelectedIndex() == 0) {
            $self->{alwaysActionScriptConditionInterface}->setIsOn(1);
        } else {
            $self->{alwaysActionScriptConditionInterface}->setIsOn(0);
        }
        $self->{alwaysActionScriptConditionInterface}->log();
}


sub getAlwaysActionJDialog {
    my ($self) = @_;
    return $self->SUPER::getAlwaysActionJDialog(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getAlwaysActionJDialog');
        return $self->{alwaysActionJDialog};
}


sub setAlwaysActionJDialog {
    my ($self, $alwaysActionJDialog) = @_;
    return $self->SUPER::setAlwaysActionJDialog(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setAlwaysActionJDialog');
        $self->{alwaysActionJDialog} = $alwaysActionJDialog;
}


sub initComponents {
    my ($self) = @_;
    return $self->SUPER::initComponents(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::initComponents');
        $self->{alwaysActionJDialog} = 'javax::swing::JDialog'->new();
        $self->{titleJLabel} = 'javax::swing::JLabel'->new();
        $self->{okJButton} = 'javax::swing::JButton'->new();
        $self->{jLabel2} = 'javax::swing::JLabel'->new();
        $self->{alwaysJComboBox} = 'javax::swing::JComboBox'->new();
        $self->{alwaysActionJButton} = 'javax::swing::JButton'->new();
        $self->{jLabel1} = 'javax::swing::JLabel'->new();
        $self->{alwaysActionJDialog}->setMinimumSize('java::awt::Dimension'->new(250, 150));
        $self->{titleJLabel}->setText("Always Condition Options");
        $self->{okJButton}->setText("OK");
        $self->{okJButton}->addActionListener(do {
            package org::allbinary::input::automation::actions::script::condition::AlwaysActionScriptConditionJPanel::AnonymousN66985 { our @ISA = ('java::awt::event::ActionListener', 'java::lang::Object');
            

            sub actionPerformed {
                my ($self, $evt) = @_;
                $self->{jouter}->okJButtonActionPerformed($evt);
            }
            }
            my $anonymous = 'org::allbinary::input::automation::actions::script::condition::AlwaysActionScriptConditionJPanel::AnonymousN66985'->can('new') ? 'org::allbinary::input::automation::actions::script::condition::AlwaysActionScriptConditionJPanel::AnonymousN66985'->new() : bless({}, 'org::allbinary::input::automation::actions::script::condition::AlwaysActionScriptConditionJPanel::AnonymousN66985'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->{jLabel2}->setText("On:");
        $self->{alwaysJComboBox}->setModel('javax::swing::DefaultComboBoxModel'->new(["true", "false"]));
        my $alwaysActionJDialogLayout = 'javax::swing::GroupLayout'->new($self->{alwaysActionJDialog}->getContentPane());
        $self->{alwaysActionJDialog}->getContentPane()->setLayout($alwaysActionJDialogLayout);
        $alwaysActionJDialogLayout->setHorizontalGroup($alwaysActionJDialogLayout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGroup($alwaysActionJDialogLayout->createSequentialGroup()->addGroup($alwaysActionJDialogLayout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGroup($alwaysActionJDialogLayout->createSequentialGroup()->addGap(47, 47, 47)->addGroup($alwaysActionJDialogLayout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING}, 0)->addGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{TRAILING}, $alwaysActionJDialogLayout->createSequentialGroup()->addComponent($self->{jLabel2})->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED}, ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), 32767)->addComponent($self->{alwaysJComboBox}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE'))))->addComponent($self->{titleJLabel})))->addGroup($alwaysActionJDialogLayout->createSequentialGroup()->addGap(79, 79, 79)->addComponent($self->{okJButton})))->addContainerGap(45, 32767)));
        $alwaysActionJDialogLayout->setVerticalGroup($alwaysActionJDialogLayout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGroup($alwaysActionJDialogLayout->createSequentialGroup()->addContainerGap()->addComponent($self->{titleJLabel})->addGap(20, 20, 20)->addGroup($alwaysActionJDialogLayout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{BASELINE})->addComponent($self->{alwaysJComboBox}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')))->addComponent($self->{jLabel2}))->addGap(15, 15, 15)->addComponent($self->{okJButton})->addContainerGap()));
        $self->setMinimumSize('java::awt::Dimension'->new(100, 0));
        $self->{alwaysActionJButton}->setText("Edit");
        $self->{alwaysActionJButton}->addActionListener(do {
            package org::allbinary::input::automation::actions::script::condition::AlwaysActionScriptConditionJPanel::AnonymousN68280 { our @ISA = ('java::awt::event::ActionListener', 'java::lang::Object');
            

            sub actionPerformed {
                my ($self, $evt) = @_;
                $self->{jouter}->alwaysActionJButtonActionPerformed($evt);
            }
            }
            my $anonymous = 'org::allbinary::input::automation::actions::script::condition::AlwaysActionScriptConditionJPanel::AnonymousN68280'->can('new') ? 'org::allbinary::input::automation::actions::script::condition::AlwaysActionScriptConditionJPanel::AnonymousN68280'->new() : bless({}, 'org::allbinary::input::automation::actions::script::condition::AlwaysActionScriptConditionJPanel::AnonymousN68280'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->{jLabel1}->setText("Always:");
        my $layout = 'javax::swing::GroupLayout'->new($self);
        $self->setLayout($layout);
        $layout->setHorizontalGroup($layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGroup($layout->createSequentialGroup()->addComponent($self->{jLabel1})->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED}, 33, 32767)->addComponent($self->{alwaysActionJButton})));
        $layout->setVerticalGroup($layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGroup($layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{BASELINE})->addComponent($self->{jLabel1})->addComponent($self->{alwaysActionJButton})));
}


sub okJButtonActionPerformed {
    my ($self, $evt) = @_;
    return $self->SUPER::okJButtonActionPerformed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::okJButtonActionPerformed');
        $self->update();
        $self->getAlwaysActionJDialog()->setVisible(0);
}


sub alwaysActionJButtonActionPerformed {
    my ($self, $evt) = @_;
    return $self->SUPER::alwaysActionJButtonActionPerformed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::alwaysActionJButtonActionPerformed');
        $self->getAlwaysActionJDialog()->setVisible(1);
}

use java::lang::Object ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# use java::awt::Dimension ();
# use java::awt::event::ActionEvent ();
# use java::awt::event::ActionListener ();
# use javax::swing::DefaultComboBoxModel ();
# use javax::swing::GroupLayout ();
# use javax::swing::JButton ();
# use javax::swing::JComboBox ();
# use javax::swing::JDialog ();
# use javax::swing::JLabel ();
# use javax::swing::JPanel ();
# use javax::swing::LayoutStyle ();

1;

