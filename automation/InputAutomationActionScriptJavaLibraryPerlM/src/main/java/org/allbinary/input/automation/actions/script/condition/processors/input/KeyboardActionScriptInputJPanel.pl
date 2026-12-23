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

package org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{keyActionScriptInputInterface} = undef unless exists $self->{keyActionScriptInputInterface};
    $self->{addKeyJLabel} = undef unless exists $self->{addKeyJLabel};
    $self->{delayBetweenJLabel} = undef unless exists $self->{delayBetweenJLabel};
    $self->{delayJTextField} = undef unless exists $self->{delayJTextField};
    $self->{holdTimeJLabel} = undef unless exists $self->{holdTimeJLabel};
    $self->{inputAutomationTypeJComboBox} = undef unless exists $self->{inputAutomationTypeJComboBox};
    $self->{inputTypeJLabel} = undef unless exists $self->{inputTypeJLabel};
    $self->{jLabel1} = undef unless exists $self->{jLabel1};
    $self->{jPanel1} = undef unless exists $self->{jPanel1};
    $self->{keyActionJButton} = undef unless exists $self->{keyActionJButton};
    $self->{keyActionJDialog} = undef unless exists $self->{keyActionJDialog};
    $self->{keyIntegerJComboBox} = undef unless exists $self->{keyIntegerJComboBox};
    $self->{keyNameJComboBox} = undef unless exists $self->{keyNameJComboBox};
    $self->{normalJRadioButton} = undef unless exists $self->{normalJRadioButton};
    $self->{okJButton} = undef unless exists $self->{okJButton};
    $self->{pressJRadioButton} = undef unless exists $self->{pressJRadioButton};
    $self->{releaseJRadioButton} = undef unless exists $self->{releaseJRadioButton};
    $self->{sequenceJRadioButton} = undef unless exists $self->{sequenceJRadioButton};
    $self->{simultaneousJRadioButton} = undef unless exists $self->{simultaneousJRadioButton};
    $self->{testJLabel} = undef unless exists $self->{testJLabel};
    $self->{textJTextField} = undef unless exists $self->{textJTextField};
    $self->{timeJTextField} = undef unless exists $self->{timeJTextField};
    $self->{titleJLabel} = undef unless exists $self->{titleJLabel};
}


sub new {
    my ($class, $keyActionScriptInputInterface) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, $self->{commonStrings}->{CONSTRUCTOR});
        $self->initComponents();
        $self->{keyActionScriptInputInterface} = $keyActionScriptInputInterface;
        my $defaultComboBoxModel = 'javax::swing::DefaultComboBoxModel'->new();
        $defaultComboBoxModel->addElement(($org::allbinary::input::automation::robot::TempInputRobotNames::DX_NAME // java::lang::Object::jstatic('org::allbinary::input::automation::robot::TempInputRobotNames', 'DX_NAME')));
        $defaultComboBoxModel->addElement(($org::allbinary::input::automation::robot::InputRobot::NAME // java::lang::Object::jstatic('org::allbinary::input::automation::robot::InputRobot', 'NAME')));
        $self->{inputAutomationTypeJComboBox}->setModel($defaultComboBoxModel);
        $self->{keyNameJComboBox}->setModel(($java::lang::Object::jloaded{'org::allbinary::input::automation::actions::script::condition::processors::input::KeyNameDefaultComboBoxModelFactory'} // java::lang::Object::jload('org::allbinary::input::automation::actions::script::condition::processors::input::KeyNameDefaultComboBoxModelFactory'))->getInstance());
        $self->{keyIntegerJComboBox}->setModel(($java::lang::Object::jloaded{'org::allbinary::input::automation::actions::script::condition::processors::input::KeyCharDefaultComboBoxModelFactory'} // java::lang::Object::jload('org::allbinary::input::automation::actions::script::condition::processors::input::KeyCharDefaultComboBoxModelFactory'))->getInstance());
        if ($self->{keyActionScriptInputInterface}->isNormal()) {
            $self->{normalJRadioButton}->setSelected(1);
            $self->{pressJRadioButton}->setSelected(0);
            $self->{releaseJRadioButton}->setSelected(0);
        } elsif ($self->{keyActionScriptInputInterface}->isPress()) {
            $self->{normalJRadioButton}->setSelected(0);
            $self->{pressJRadioButton}->setSelected(1);
            $self->{releaseJRadioButton}->setSelected(0);
        } elsif ($self->{keyActionScriptInputInterface}->isRelease()) {
            $self->{normalJRadioButton}->setSelected(0);
            $self->{pressJRadioButton}->setSelected(0);
            $self->{releaseJRadioButton}->setSelected(1);
        }
        $self->set();
    return $self;
}


sub set {
    my ($self) = @_;
    return $self->SUPER::set(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::set');
        my $inputTypeComboBoxModel = $self->{inputAutomationTypeJComboBox}->getModel();
        $inputTypeComboBoxModel->setSelectedItem($self->{keyActionScriptInputInterface}->getInputRobotInterface()->getName());
        $self->{textJTextField}->setText($self->{keyActionScriptInputInterface}->getText());
        $self->{delayJTextField}->setText(("" . ($self->{keyActionScriptInputInterface}->getDelayBetweenKeys())));
        $self->{timeJTextField}->setText(("" . ($self->{keyActionScriptInputInterface}->getTime())));
        $self->{keyActionScriptInputInterface}->log();
}


# throws Exception
sub updateInputType {
    my ($self) = @_;
    return $self->SUPER::updateInputType(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::updateInputType');
        my $comboBoxModel = $self->{inputAutomationTypeJComboBox}->getModel();
        my $selectedItem = $comboBoxModel->getSelectedItem();
        if (!(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance()->isEmpty($selectedItem))) {
            $self->{keyActionScriptInputInterface}->setInputRobotInterface(($java::lang::Object::jloaded{'org::allbinary::input::automation::robot::InputRobotFactory'} // java::lang::Object::jload('org::allbinary::input::automation::robot::InputRobotFactory'))->getInstance()->get($selectedItem));
        }
}


sub getSelectedKey {
    my ($self) = @_;
    return $self->SUPER::getSelectedKey(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getSelectedKey');
        my $comboBoxModel = $self->{keyNameJComboBox}->getModel();
        my $selectedItem = $comboBoxModel->getSelectedItem();
        if (!(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance()->isEmpty($selectedItem))) {
            return ($java::lang::Object::jloaded{'org::allbinary::input::KeySingletonFactory'} // java::lang::Object::jload('org::allbinary::input::KeySingletonFactory'))->getHashtable()->get($selectedItem);
        }
        return undef;
}


sub updateKeys {
    my ($self) = @_;
    return $self->SUPER::updateKeys(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::updateKeys');
        my $text = $self->{textJTextField}->getText();
        $self->{keyActionScriptInputInterface}->setText($text);
}


# throws Exception
sub update {
    my ($self) = @_;
    return $self->SUPER::update(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::update');
        $self->updateInputType();
        $self->updateKeys();
        $self->{keyActionScriptInputInterface}->setTime(int(("" . ($self->{timeJTextField}->getText())) // java::lang::Object::jnpe()));
        $self->{keyActionScriptInputInterface}->log();
}


sub getKeyActionJDialog {
    my ($self) = @_;
    return $self->SUPER::getKeyActionJDialog(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getKeyActionJDialog');
        return $self->{keyActionJDialog};
}


sub setKeyActionJDialog {
    my ($self, $keyActionJDialog) = @_;
    return $self->SUPER::setKeyActionJDialog(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setKeyActionJDialog');
        $self->{keyActionJDialog} = $keyActionJDialog;
}


sub initComponents {
    my ($self) = @_;
    return $self->SUPER::initComponents(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::initComponents');
        $self->{keyActionJDialog} = 'javax::swing::JDialog'->new();
        $self->{titleJLabel} = 'javax::swing::JLabel'->new();
        $self->{addKeyJLabel} = 'javax::swing::JLabel'->new();
        $self->{keyNameJComboBox} = 'javax::swing::JComboBox'->new();
        $self->{timeJTextField} = 'javax::swing::JTextField'->new();
        $self->{holdTimeJLabel} = 'javax::swing::JLabel'->new();
        $self->{inputAutomationTypeJComboBox} = 'javax::swing::JComboBox'->new();
        $self->{inputTypeJLabel} = 'javax::swing::JLabel'->new();
        $self->{delayJTextField} = 'javax::swing::JTextField'->new();
        $self->{delayBetweenJLabel} = 'javax::swing::JLabel'->new();
        $self->{testJLabel} = 'javax::swing::JLabel'->new();
        $self->{textJTextField} = 'javax::swing::JTextField'->new();
        $self->{pressJRadioButton} = 'javax::swing::JRadioButton'->new();
        $self->{releaseJRadioButton} = 'javax::swing::JRadioButton'->new();
        $self->{normalJRadioButton} = 'javax::swing::JRadioButton'->new();
        $self->{simultaneousJRadioButton} = 'javax::swing::JRadioButton'->new();
        $self->{sequenceJRadioButton} = 'javax::swing::JRadioButton'->new();
        $self->{jPanel1} = 'javax::swing::JPanel'->new();
        $self->{okJButton} = 'javax::swing::JButton'->new();
        $self->{keyIntegerJComboBox} = 'javax::swing::JComboBox'->new();
        $self->{keyActionJButton} = 'javax::swing::JButton'->new();
        $self->{jLabel1} = 'javax::swing::JLabel'->new();
        $self->{keyActionJDialog}->setMinimumSize('java::awt::Dimension'->new(255, 280));
        $self->{titleJLabel}->setHorizontalAlignment(($javax::swing::SwingConstants::CENTER // java::lang::Object::jstatic('javax::swing::SwingConstants', 'CENTER')));
        $self->{titleJLabel}->setText("Keyboard Input Options");
        $self->{addKeyJLabel}->setText("Add Key:");
        $self->{keyNameJComboBox}->addActionListener(do {
            package org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel::AnonymousN69196 { our @ISA = ('java::awt::event::ActionListener', 'java::lang::Object');
            

            sub actionPerformed {
                my ($self, $evt) = @_;
                $self->{jouter}->keyNameJComboBoxActionPerformed($evt);
            }
            }
            my $anonymous = 'org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel::AnonymousN69196'->can('new') ? 'org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel::AnonymousN69196'->new() : bless({}, 'org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel::AnonymousN69196'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->{timeJTextField}->setText(($java::lang::Object::jloaded{'org::allbinary::string::CommonPhoneStrings'} // java::lang::Object::jload('org::allbinary::string::CommonPhoneStrings'))->getInstance()->{ZERO});
        $self->{holdTimeJLabel}->setText("Hold Time (ms):");
        $self->{inputTypeJLabel}->setText("Input Type:");
        $self->{delayJTextField}->setText(($java::lang::Object::jloaded{'org::allbinary::string::CommonPhoneStrings'} // java::lang::Object::jload('org::allbinary::string::CommonPhoneStrings'))->getInstance()->{ZERO});
        $self->{delayBetweenJLabel}->setText("Delay Between Keys (ms):");
        $self->{testJLabel}->setText("Text:");
        $self->{textJTextField}->setText(($java::lang::Object::jloaded{'org::allbinary::string::CommonPhoneStrings'} // java::lang::Object::jload('org::allbinary::string::CommonPhoneStrings'))->getInstance()->{ZERO});
        $self->{pressJRadioButton}->setText("Press");
        $self->{pressJRadioButton}->setBorder('javax::swing::BorderFactory'->createEmptyBorder(0, 0, 0, 0));
        $self->{pressJRadioButton}->setMargin('java::awt::Insets'->new(0, 0, 0, 0));
        $self->{pressJRadioButton}->addActionListener(do {
            package org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel::AnonymousN69723 { our @ISA = ('java::awt::event::ActionListener', 'java::lang::Object');
            

            sub actionPerformed {
                my ($self, $evt) = @_;
                $self->{jouter}->pressJRadioButtonActionPerformed($evt);
            }
            }
            my $anonymous = 'org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel::AnonymousN69723'->can('new') ? 'org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel::AnonymousN69723'->new() : bless({}, 'org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel::AnonymousN69723'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->{releaseJRadioButton}->setText("Release");
        $self->{releaseJRadioButton}->setBorder('javax::swing::BorderFactory'->createEmptyBorder(0, 0, 0, 0));
        $self->{releaseJRadioButton}->setMargin('java::awt::Insets'->new(0, 0, 0, 0));
        $self->{releaseJRadioButton}->addActionListener(do {
            package org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel::AnonymousN69980 { our @ISA = ('java::awt::event::ActionListener', 'java::lang::Object');
            

            sub actionPerformed {
                my ($self, $evt) = @_;
                $self->{jouter}->releaseJRadioButtonActionPerformed($evt);
            }
            }
            my $anonymous = 'org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel::AnonymousN69980'->can('new') ? 'org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel::AnonymousN69980'->new() : bless({}, 'org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel::AnonymousN69980'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->{normalJRadioButton}->setSelected(1);
        $self->{normalJRadioButton}->setText("Normal");
        $self->{normalJRadioButton}->setBorder('javax::swing::BorderFactory'->createEmptyBorder(0, 0, 0, 0));
        $self->{normalJRadioButton}->setMargin('java::awt::Insets'->new(0, 0, 0, 0));
        $self->{normalJRadioButton}->addActionListener(do {
            package org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel::AnonymousN70267 { our @ISA = ('java::awt::event::ActionListener', 'java::lang::Object');
            

            sub actionPerformed {
                my ($self, $evt) = @_;
                $self->{jouter}->normalJRadioButtonActionPerformed($evt);
            }
            }
            my $anonymous = 'org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel::AnonymousN70267'->can('new') ? 'org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel::AnonymousN70267'->new() : bless({}, 'org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel::AnonymousN70267'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->{simultaneousJRadioButton}->setSelected(1);
        $self->{simultaneousJRadioButton}->setText("Simultaneous");
        $self->{simultaneousJRadioButton}->setBorder('javax::swing::BorderFactory'->createEmptyBorder(0, 0, 0, 0));
        $self->{simultaneousJRadioButton}->setMargin('java::awt::Insets'->new(0, 0, 0, 0));
        $self->{simultaneousJRadioButton}->addActionListener(do {
            package org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel::AnonymousN70554 { our @ISA = ('java::awt::event::ActionListener', 'java::lang::Object');
            

            sub actionPerformed {
                my ($self, $evt) = @_;
                $self->{jouter}->simultaneousJRadioButtonActionPerformed($evt);
            }
            }
            my $anonymous = 'org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel::AnonymousN70554'->can('new') ? 'org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel::AnonymousN70554'->new() : bless({}, 'org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel::AnonymousN70554'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->{sequenceJRadioButton}->setText("Sequence");
        $self->{sequenceJRadioButton}->setBorder('javax::swing::BorderFactory'->createEmptyBorder(0, 0, 0, 0));
        $self->{sequenceJRadioButton}->setMargin('java::awt::Insets'->new(0, 0, 0, 0));
        $self->{sequenceJRadioButton}->addActionListener(do {
            package org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel::AnonymousN70811 { our @ISA = ('java::awt::event::ActionListener', 'java::lang::Object');
            

            sub actionPerformed {
                my ($self, $evt) = @_;
                $self->{jouter}->sequenceJRadioButtonActionPerformed($evt);
            }
            }
            my $anonymous = 'org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel::AnonymousN70811'->can('new') ? 'org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel::AnonymousN70811'->new() : bless({}, 'org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel::AnonymousN70811'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->{okJButton}->setText("OK");
        $self->{okJButton}->setHorizontalTextPosition(($javax::swing::SwingConstants::CENTER // java::lang::Object::jstatic('javax::swing::SwingConstants', 'CENTER')));
        $self->{okJButton}->addActionListener(do {
            package org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel::AnonymousN70992 { our @ISA = ('java::awt::event::ActionListener', 'java::lang::Object');
            

            sub actionPerformed {
                my ($self, $evt) = @_;
                $self->{jouter}->okJButtonActionPerformed($evt);
            }
            }
            my $anonymous = 'org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel::AnonymousN70992'->can('new') ? 'org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel::AnonymousN70992'->new() : bless({}, 'org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel::AnonymousN70992'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->{jPanel1}->add($self->{okJButton});
        $self->{keyIntegerJComboBox}->addActionListener(do {
            package org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel::AnonymousN71138 { our @ISA = ('java::awt::event::ActionListener', 'java::lang::Object');
            

            sub actionPerformed {
                my ($self, $evt) = @_;
                $self->{jouter}->keyIntegerJComboBoxActionPerformed($evt);
            }
            }
            my $anonymous = 'org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel::AnonymousN71138'->can('new') ? 'org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel::AnonymousN71138'->new() : bless({}, 'org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel::AnonymousN71138'); $anonymous->{jouter} = $self; $anonymous
        });
        my $keyActionJDialogLayout = 'javax::swing::GroupLayout'->new($self->{keyActionJDialog}->getContentPane());
        $self->{keyActionJDialog}->getContentPane()->setLayout($keyActionJDialogLayout);
        $keyActionJDialogLayout->setHorizontalGroup($keyActionJDialogLayout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGroup($keyActionJDialogLayout->createSequentialGroup()->addContainerGap()->addGroup($keyActionJDialogLayout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGroup($keyActionJDialogLayout->createSequentialGroup()->addGroup($keyActionJDialogLayout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING}, 0)->addComponent($self->{addKeyJLabel}, ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), 32767)->addComponent($self->{inputTypeJLabel}, ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), 32767))->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED})->addGroup($keyActionJDialogLayout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{TRAILING})->addComponent($self->{inputAutomationTypeJComboBox}, 0, 148, 32767)->addComponent($self->{textJTextField}, ($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING}, ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), 148, 32767)->addGroup($keyActionJDialogLayout->createSequentialGroup()->addComponent($self->{keyNameJComboBox}, 0, 101, 32767)->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED})->addComponent($self->{keyIntegerJComboBox}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), 41, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE'))))))->addComponent($self->{testJLabel}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), 60, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')))->addGroup($keyActionJDialogLayout->createSequentialGroup()->addComponent($self->{normalJRadioButton})->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED})->addComponent($self->{pressJRadioButton})->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED})->addComponent($self->{releaseJRadioButton})->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED}, 48, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE'))))->addGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{TRAILING}, $keyActionJDialogLayout->createSequentialGroup()->addComponent($self->{holdTimeJLabel})->addGap(22, 22, 22)->addComponent($self->{timeJTextField}, ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), 113, 32767))->addGroup($keyActionJDialogLayout->createSequentialGroup()->addComponent($self->{delayBetweenJLabel})->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED}, 15, 32767)->addComponent($self->{delayJTextField}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), 68, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE'))))->addGroup($keyActionJDialogLayout->createSequentialGroup()->addComponent($self->{simultaneousJRadioButton})->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED})->addComponent($self->{sequenceJRadioButton})))->addContainerGap())->addComponent($self->{titleJLabel}, ($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{TRAILING}, ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), 229, 32767)->addComponent($self->{jPanel1}, ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), 229, 32767));
        $keyActionJDialogLayout->setVerticalGroup($keyActionJDialogLayout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGroup($keyActionJDialogLayout->createSequentialGroup()->addComponent($self->{titleJLabel})->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED})->addGroup($keyActionJDialogLayout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{BASELINE})->addComponent($self->{inputTypeJLabel})->addComponent($self->{inputAutomationTypeJComboBox}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE'))))->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED})->addGroup($keyActionJDialogLayout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{BASELINE})->addComponent($self->{addKeyJLabel})->addComponent($self->{keyIntegerJComboBox}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')))->addComponent($self->{keyNameJComboBox}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE'))))->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED})->addGroup($keyActionJDialogLayout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{BASELINE})->addComponent($self->{testJLabel})->addComponent($self->{textJTextField}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE'))))->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED})->addGroup($keyActionJDialogLayout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{BASELINE})->addComponent($self->{pressJRadioButton})->addComponent($self->{normalJRadioButton})->addComponent($self->{releaseJRadioButton}))->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED})->addGroup($keyActionJDialogLayout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{BASELINE})->addComponent($self->{holdTimeJLabel})->addComponent($self->{timeJTextField}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE'))))->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED})->addGroup($keyActionJDialogLayout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{BASELINE})->addComponent($self->{delayBetweenJLabel})->addComponent($self->{delayJTextField}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE'))))->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED})->addGroup($keyActionJDialogLayout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{BASELINE})->addComponent($self->{simultaneousJRadioButton})->addComponent($self->{sequenceJRadioButton}))->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED})->addComponent($self->{jPanel1}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')))->addContainerGap()));
        $self->setMinimumSize('java::awt::Dimension'->new(100, 0));
        $self->{keyActionJButton}->setText("Edit");
        $self->{keyActionJButton}->addActionListener(do {
            package org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel::AnonymousN74410 { our @ISA = ('java::awt::event::ActionListener', 'java::lang::Object');
            

            sub actionPerformed {
                my ($self, $evt) = @_;
                $self->{jouter}->keyActionJButtonActionPerformed($evt);
            }
            }
            my $anonymous = 'org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel::AnonymousN74410'->can('new') ? 'org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel::AnonymousN74410'->new() : bless({}, 'org::allbinary::input::automation::actions::script::condition::processors::input::KeyboardActionScriptInputJPanel::AnonymousN74410'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->{jLabel1}->setText("Key:");
        my $layout = 'javax::swing::GroupLayout'->new($self);
        $self->setLayout($layout);
        $layout->setHorizontalGroup($layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGroup($layout->createSequentialGroup()->addComponent($self->{jLabel1})->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED}, 49, 32767)->addComponent($self->{keyActionJButton})));
        $layout->setVerticalGroup($layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGroup($layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{BASELINE})->addComponent($self->{jLabel1})->addComponent($self->{keyActionJButton})));
}


sub prependText {
    my ($self, $integer) = @_;
    return $self->SUPER::prependText(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::prependText');
        if (defined($integer)) {
            my $newKey = "&#" . (("" . ($integer)) // 'null') . ";";
            $self->{textJTextField}->setText(($newKey // 'null') . ($self->{textJTextField}->getText() // 'null'));
        }
}


sub keyIntegerJComboBoxActionPerformed {
    my ($self, $evt) = @_;
    return $self->SUPER::keyIntegerJComboBoxActionPerformed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::keyIntegerJComboBoxActionPerformed');
        $self->{keyIntegerJComboBox}->getSelectedIndex();
        $self->{keyNameJComboBox}->setSelectedIndex($self->{keyIntegerJComboBox}->getSelectedIndex());
}


sub sequenceJRadioButtonActionPerformed {
    my ($self, $evt) = @_;
    return $self->SUPER::sequenceJRadioButtonActionPerformed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::sequenceJRadioButtonActionPerformed');
        if ($self->{sequenceJRadioButton}->isSelected()) {
            $self->{delayJTextField}->setText(($java::lang::Object::jloaded{'org::allbinary::string::CommonPhoneStrings'} // java::lang::Object::jload('org::allbinary::string::CommonPhoneStrings'))->getInstance()->{ONE});
            $self->{simultaneousJRadioButton}->setSelected(0);
        }
}


sub simultaneousJRadioButtonActionPerformed {
    my ($self, $evt) = @_;
    return $self->SUPER::simultaneousJRadioButtonActionPerformed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::simultaneousJRadioButtonActionPerformed');
        if ($self->{simultaneousJRadioButton}->isSelected()) {
            $self->{delayJTextField}->setText(($java::lang::Object::jloaded{'org::allbinary::string::CommonPhoneStrings'} // java::lang::Object::jload('org::allbinary::string::CommonPhoneStrings'))->getInstance()->{ZERO});
            $self->{sequenceJRadioButton}->setSelected(0);
        }
}


sub keyNameJComboBoxActionPerformed {
    my ($self, $evt) = @_;
    return $self->SUPER::keyNameJComboBoxActionPerformed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::keyNameJComboBoxActionPerformed');
        my $integer = $self->getSelectedKey();
        $self->prependText($integer);
        $self->{keyIntegerJComboBox}->setSelectedIndex($self->{keyNameJComboBox}->getSelectedIndex());
}


sub okJButtonActionPerformed {
    my ($self, $evt) = @_;
    return $self->SUPER::okJButtonActionPerformed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::okJButtonActionPerformed');
        try {
            $self->update();
            $self->getKeyActionJDialog()->setVisible(0);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "okButtonActionPerformed", $e);
            } else { die $jexception; }}
}


sub keyActionJButtonActionPerformed {
    my ($self, $evt) = @_;
    return $self->SUPER::keyActionJButtonActionPerformed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::keyActionJButtonActionPerformed');
        $self->getKeyActionJDialog()->setVisible(1);
}


sub normalJRadioButtonActionPerformed {
    my ($self, $evt) = @_;
    return $self->SUPER::normalJRadioButtonActionPerformed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::normalJRadioButtonActionPerformed');
        if ($self->{normalJRadioButton}->isSelected()) {
            $self->{keyActionScriptInputInterface}->setNormal();
            $self->{pressJRadioButton}->setSelected(0);
            $self->{releaseJRadioButton}->setSelected(0);
        }
}


sub releaseJRadioButtonActionPerformed {
    my ($self, $evt) = @_;
    return $self->SUPER::releaseJRadioButtonActionPerformed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::releaseJRadioButtonActionPerformed');
        if ($self->{releaseJRadioButton}->isSelected()) {
            $self->{keyActionScriptInputInterface}->setRelease(1);
            $self->{keyActionScriptInputInterface}->setPress(0);
            $self->{pressJRadioButton}->setSelected(0);
            $self->{normalJRadioButton}->setSelected(0);
        }
}


sub pressJRadioButtonActionPerformed {
    my ($self, $evt) = @_;
    return $self->SUPER::pressJRadioButtonActionPerformed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::pressJRadioButtonActionPerformed');
        if ($self->{pressJRadioButton}->isSelected()) {
            $self->{keyActionScriptInputInterface}->setPress(1);
            $self->{keyActionScriptInputInterface}->setRelease(0);
            $self->{releaseJRadioButton}->setSelected(0);
            $self->{normalJRadioButton}->setSelected(0);
        }
}

use java::lang::Object ();
# use javax::swing::DefaultComboBoxModel ();
# use javax::swing::ComboBoxModel ();
# lazy: use org::allbinary::input::KeySingletonFactory ();
use org::allbinary::input::automation::robot::InputRobot ();
# lazy: use org::allbinary::input::automation::robot::InputRobotFactory ();
use org::allbinary::input::automation::robot::TempInputRobotNames ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringValidationUtil ();
# lazy: use org::allbinary::string::CommonPhoneStrings ();
# lazy: use org::allbinary::string::CommonStrings ();
# use java::awt::Dimension ();
# use java::awt::Insets ();
# use java::awt::event::ActionEvent ();
# use java::awt::event::ActionListener ();
# use javax::swing::BorderFactory ();
# use javax::swing::GroupLayout ();
# use javax::swing::JButton ();
# use javax::swing::JComboBox ();
# use javax::swing::JDialog ();
# use javax::swing::JLabel ();
# use javax::swing::JPanel ();
# use javax::swing::JRadioButton ();
# use javax::swing::JTextField ();
# use javax::swing::LayoutStyle ();
# use javax::swing::SwingConstants ();
# lazy: use org::allbinary::input::automation::actions::script::condition::processors::input::KeyNameDefaultComboBoxModelFactory ();
# lazy: use org::allbinary::input::automation::actions::script::condition::processors::input::KeyCharDefaultComboBoxModelFactory ();

1;

