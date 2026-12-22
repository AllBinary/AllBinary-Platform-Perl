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

package org::allbinary::input::automation::actions::script::condition::TimeIntervalActionScriptConditionJPanel;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{timeIntervalActionScriptConditionInterface} = undef unless exists $self->{timeIntervalActionScriptConditionInterface};
    $self->{jLabel1} = undef unless exists $self->{jLabel1};
    $self->{jLabel2} = undef unless exists $self->{jLabel2};
    $self->{okJButton} = undef unless exists $self->{okJButton};
    $self->{timeIntervalActionJButton} = undef unless exists $self->{timeIntervalActionJButton};
    $self->{timeIntervalActionJDialog} = undef unless exists $self->{timeIntervalActionJDialog};
    $self->{timeIntervalJTextField} = undef unless exists $self->{timeIntervalJTextField};
    $self->{titleJLabel} = undef unless exists $self->{titleJLabel};
}


sub new {
    my ($class, $timeIntervalActionScriptConditionInterface) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, $self->{commonStrings}->{CONSTRUCTOR});
        $self->initComponents();
        $self->{timeIntervalActionScriptConditionInterface} = $timeIntervalActionScriptConditionInterface;
        $self->set();
    return $self;
}


sub set {
    my ($self) = @_;
    return $self->SUPER::set(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::set');
        $self->getTimeIntervalJTextField()->setText(("" . ($self->{timeIntervalActionScriptConditionInterface}->getTimeDelayHelper()->{delay})));
        $self->{timeIntervalActionScriptConditionInterface}->log();
}


sub update {
    my ($self) = @_;
    return $self->SUPER::update(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::update');
        do { my $jo = $self->{timeIntervalActionScriptConditionInterface}->getTimeDelayHelper(); $jo->{delay} = ("" . ($self->getTimeIntervalJTextField()->getText())) };
        $self->{timeIntervalActionScriptConditionInterface}->log();
}


sub getTimeIntervalJTextField {
    my ($self) = @_;
    return $self->SUPER::getTimeIntervalJTextField(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTimeIntervalJTextField');
        return $self->{timeIntervalJTextField};
}


sub setTimeIntervalJTextField {
    my ($self, $timeIntervalJTextField) = @_;
    return $self->SUPER::setTimeIntervalJTextField(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setTimeIntervalJTextField');
        $self->{timeIntervalJTextField} = $timeIntervalJTextField;
}


sub getTimeIntervalActionJDialog {
    my ($self) = @_;
    return $self->SUPER::getTimeIntervalActionJDialog(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTimeIntervalActionJDialog');
        return $self->{timeIntervalActionJDialog};
}


sub setTimeIntervalActionJDialog {
    my ($self, $timeIntervalActionJDialog) = @_;
    return $self->SUPER::setTimeIntervalActionJDialog(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setTimeIntervalActionJDialog');
        $self->{timeIntervalActionJDialog} = $timeIntervalActionJDialog;
}


sub initComponents {
    my ($self) = @_;
    return $self->SUPER::initComponents(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::initComponents');
        $self->{timeIntervalActionJDialog} = 'javax::swing::JDialog'->new();
        $self->{titleJLabel} = 'javax::swing::JLabel'->new();
        $self->{okJButton} = 'javax::swing::JButton'->new();
        $self->{jLabel2} = 'javax::swing::JLabel'->new();
        $self->{timeIntervalJTextField} = 'javax::swing::JTextField'->new();
        $self->{timeIntervalActionJButton} = 'javax::swing::JButton'->new();
        $self->{jLabel1} = 'javax::swing::JLabel'->new();
        $self->{timeIntervalActionJDialog}->setMinimumSize('java::awt::Dimension'->new(250, 150));
        $self->{titleJLabel}->setText("Time Interval Condition Options");
        $self->{okJButton}->setText("OK");
        $self->{okJButton}->addActionListener(do {
            package org::allbinary::input::automation::actions::script::condition::TimeIntervalActionScriptConditionJPanel::AnonymousN67026 { our @ISA = ('java::awt::event::ActionListener', 'java::lang::Object');
            

            sub actionPerformed {
                my ($self, $evt) = @_;
                $self->{jouter}->okJButtonActionPerformed($evt);
            }
            }
            my $anonymous = 'org::allbinary::input::automation::actions::script::condition::TimeIntervalActionScriptConditionJPanel::AnonymousN67026'->can('new') ? 'org::allbinary::input::automation::actions::script::condition::TimeIntervalActionScriptConditionJPanel::AnonymousN67026'->new() : bless({}, 'org::allbinary::input::automation::actions::script::condition::TimeIntervalActionScriptConditionJPanel::AnonymousN67026'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->{jLabel2}->setText("Time (ms):");
        my $timeIntervalActionJDialogLayout = 'javax::swing::GroupLayout'->new($self->{timeIntervalActionJDialog}->getContentPane());
        $self->{timeIntervalActionJDialog}->getContentPane()->setLayout($timeIntervalActionJDialogLayout);
        $timeIntervalActionJDialogLayout->setHorizontalGroup($timeIntervalActionJDialogLayout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGroup($timeIntervalActionJDialogLayout->createSequentialGroup()->addGroup($timeIntervalActionJDialogLayout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{TRAILING})->addGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING}, $timeIntervalActionJDialogLayout->createSequentialGroup()->addGap(82, 82, 82)->addComponent($self->{okJButton}))->addGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING}, $timeIntervalActionJDialogLayout->createSequentialGroup()->addGap(32, 32, 32)->addGroup($timeIntervalActionJDialogLayout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGroup($timeIntervalActionJDialogLayout->createSequentialGroup()->addComponent($self->{jLabel2})->addGap(16, 16, 16)->addComponent($self->{timeIntervalJTextField}, ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), 85, 32767))->addComponent($self->{titleJLabel}))))->addContainerGap(36, 32767)));
        $timeIntervalActionJDialogLayout->setVerticalGroup($timeIntervalActionJDialogLayout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGroup($timeIntervalActionJDialogLayout->createSequentialGroup()->addContainerGap()->addComponent($self->{titleJLabel})->addGap(20, 20, 20)->addGroup($timeIntervalActionJDialogLayout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{BASELINE})->addComponent($self->{jLabel2})->addComponent($self->{timeIntervalJTextField}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE'))))->addGap(15, 15, 15)->addComponent($self->{okJButton})->addContainerGap()));
        $self->setMinimumSize('java::awt::Dimension'->new(100, 0));
        $self->{timeIntervalActionJButton}->setText("Edit");
        $self->{timeIntervalActionJButton}->addActionListener(do {
            package org::allbinary::input::automation::actions::script::condition::TimeIntervalActionScriptConditionJPanel::AnonymousN68211 { our @ISA = ('java::awt::event::ActionListener', 'java::lang::Object');
            

            sub actionPerformed {
                my ($self, $evt) = @_;
                $self->{jouter}->timeIntervalActionJButtonActionPerformed($evt);
            }
            }
            my $anonymous = 'org::allbinary::input::automation::actions::script::condition::TimeIntervalActionScriptConditionJPanel::AnonymousN68211'->can('new') ? 'org::allbinary::input::automation::actions::script::condition::TimeIntervalActionScriptConditionJPanel::AnonymousN68211'->new() : bless({}, 'org::allbinary::input::automation::actions::script::condition::TimeIntervalActionScriptConditionJPanel::AnonymousN68211'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->{jLabel1}->setText("Time Interval:");
        my $layout = 'javax::swing::GroupLayout'->new($self);
        $self->setLayout($layout);
        $layout->setHorizontalGroup($layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGroup($layout->createSequentialGroup()->addComponent($self->{jLabel1})->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED}, ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), 32767)->addComponent($self->{timeIntervalActionJButton})));
        $layout->setVerticalGroup($layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGroup($layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{BASELINE})->addComponent($self->{jLabel1})->addComponent($self->{timeIntervalActionJButton})));
}


sub okJButtonActionPerformed {
    my ($self, $evt) = @_;
    return $self->SUPER::okJButtonActionPerformed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::okJButtonActionPerformed');
        $self->update();
        $self->getTimeIntervalActionJDialog()->setVisible(0);
}


sub timeIntervalActionJButtonActionPerformed {
    my ($self, $evt) = @_;
    return $self->SUPER::timeIntervalActionJButtonActionPerformed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::timeIntervalActionJButtonActionPerformed');
        $self->getTimeIntervalActionJDialog()->setVisible(1);
}

use java::lang::Object ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# use java::awt::Dimension ();
# use java::awt::event::ActionEvent ();
# use java::awt::event::ActionListener ();
# use javax::swing::GroupLayout ();
# use javax::swing::JButton ();
# use javax::swing::JDialog ();
# use javax::swing::JLabel ();
# use javax::swing::JPanel ();
# use javax::swing::JTextField ();
# use javax::swing::LayoutStyle ();

1;

