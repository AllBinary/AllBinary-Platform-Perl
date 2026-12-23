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

package org::allbinary::input::automation::InputAutomationJFrame;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','bundle::input::automation::module::configuration::InputAutomationConfigurationModuleChangeListener','bundle::input::automation::robot::InputAutomationRobotChangeListener';

our $INPUTAUTOMATION_JFRAME = undef;

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{inputAutomationModuleConfigurations} = ($java::lang::Object::jloaded{'org::allbinary::input::automation::module::configuration::InputAutomationModuleConfigurations'} // java::lang::Object::jload('org::allbinary::input::automation::module::configuration::InputAutomationModuleConfigurations'))->new();
    $self->{inputAutomationModuleFactory} = undef unless exists $self->{inputAutomationModuleFactory};
    $self->{inputAutomationModuleInterface} = undef unless exists $self->{inputAutomationModuleInterface};
    $self->{runnableInterface} = undef unless exists $self->{runnableInterface};
    $self->{thread} = undef unless exists $self->{thread};
    $self->{helpSet} = undef unless exists $self->{helpSet};
    $self->{uri} = 'java::net::URI'->new("http://geocities.com/allbinary/");
    $self->{aboutJMenuItem} = undef unless exists $self->{aboutJMenuItem};
    $self->{automationModuleConfigurationJPanel} = undef unless exists $self->{automationModuleConfigurationJPanel};
    $self->{gameRobotJTabbedPane} = undef unless exists $self->{gameRobotJTabbedPane};
    $self->{helpJMenuItem} = undef unless exists $self->{helpJMenuItem};
    $self->{inputAutomationModuleJList} = undef unless exists $self->{inputAutomationModuleJList};
    $self->{inputAutomationModuleJPanel} = undef unless exists $self->{inputAutomationModuleJPanel};
    $self->{jScrollPane1} = undef unless exists $self->{jScrollPane1};
    $self->{mainJMenuBar} = undef unless exists $self->{mainJMenuBar};
    $self->{modulesJMenuItem} = undef unless exists $self->{modulesJMenuItem};
    $self->{noModuleSelectedJDialog} = undef unless exists $self->{noModuleSelectedJDialog};
    $self->{noModuleSelectedJLabel} = undef unless exists $self->{noModuleSelectedJLabel};
    $self->{optionsJMenu} = undef unless exists $self->{optionsJMenu};
    $self->{processingJMenu} = undef unless exists $self->{processingJMenu};
    $self->{startJMenuItem} = undef unless exists $self->{startJMenuItem};
    $self->{stopJMenuItem} = undef unless exists $self->{stopJMenuItem};
    $self->{stopOnFocusJCheckBoxMenuItem} = undef unless exists $self->{stopOnFocusJCheckBoxMenuItem};
    $self->{subscriptionJMenuItem} = undef unless exists $self->{subscriptionJMenuItem};
    $self->{toolsJMenu} = undef unless exists $self->{toolsJMenu};
    $self->{updatesJMenuItem} = undef unless exists $self->{updatesJMenuItem};
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->initComponents();
        my $url = ref($self)->getResource("/help/Help.hs");
        $self->{logUtil}->putF("URL: " . ($url // 'null'), $self, $self->{commonStrings}->{CONSTRUCTOR});
        $self->{helpSet} = ($java::lang::Object::jloaded{'org::allbinary::logic::java::help::JavaHelpUtil'} // java::lang::Object::jload('org::allbinary::logic::java::help::JavaHelpUtil'))->getInstance()->getHelpSet($url);
        $url = ref($self)->getResource("/resources/allbinaryicon8bit.jpg");
        my $imageIcon = 'javax::swing::ImageIcon'->new($url);
        $self->setIconImage($imageIcon->getImage());
        $self->init();
    return $self;
}


sub helpSetAdded {
    my ($self, $helpSetEvent) = @_;
    return $self->SUPER::helpSetAdded(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::helpSetAdded');
        $self->{helpSet}->add($helpSetEvent->getHelpSet());
}


sub helpSetRemoved {
    my ($self, $helpSetEvent) = @_;
    return $self->SUPER::helpSetRemoved(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::helpSetRemoved');
        $self->{helpSet}->remove($helpSetEvent->getHelpSet());
}


# throws Exception
sub init {
    my ($self) = @_;
    return $self->SUPER::init(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::init');
        my $inputAutomationConfigurationFactory = ($java::lang::Object::jloaded{'org::allbinary::input::automation::configuration::InputAutomationConfigurationFactory'} // java::lang::Object::jload('org::allbinary::input::automation::configuration::InputAutomationConfigurationFactory'))->getInstance();
        $inputAutomationConfigurationFactory->init(($java::lang::Object::jloaded{'org::allbinary::logic::system::security::licensing::InputAutomationClientInformationFactory'} // java::lang::Object::jload('org::allbinary::logic::system::security::licensing::InputAutomationClientInformationFactory'))->getInstance());
        my $inputAutomationModuleConfigurationList = $inputAutomationConfigurationFactory->{inputAutomationConfiguration}->getInputAutomationModuleConfigurationList();
        if (!defined($inputAutomationModuleConfigurationList)) {
        } else {
            $self->{inputAutomationModuleConfigurations} = ($java::lang::Object::jloaded{'org::allbinary::input::automation::module::configuration::InputAutomationModuleConfigurations'} // java::lang::Object::jload('org::allbinary::input::automation::module::configuration::InputAutomationModuleConfigurations'))->new($inputAutomationModuleConfigurationList);
        }
        $self->{inputAutomationModuleFactory} = ($java::lang::Object::jloaded{'org::allbinary::input::automation::module::InputAutomationModuleFactoryFactory'} // java::lang::Object::jload('org::allbinary::input::automation::module::InputAutomationModuleFactoryFactory'))->new($self->{inputAutomationModuleConfigurations}, $self);
        (($java::lang::Object::jloaded{'org::allbinary::gui::swing::workers::JListSwingWorker'} // java::lang::Object::jload('org::allbinary::gui::swing::workers::JListSwingWorker'))->new($self->{inputAutomationModuleJList}, $self->{inputAutomationModuleFactory}->getListModel()))->execute();
        $self->{gameRobotJTabbedPane}->setEnabledAt(1, 0);
        $self->{gameRobotJTabbedPane}->setSelectedIndex(0);
}


sub initComponents {
    my ($self) = @_;
    return $self->SUPER::initComponents(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::initComponents');
        $self->{noModuleSelectedJDialog} = 'javax::swing::JDialog'->new();
        $self->{noModuleSelectedJLabel} = 'javax::swing::JLabel'->new();
        $self->{gameRobotJTabbedPane} = 'javax::swing::JTabbedPane'->new();
        $self->{inputAutomationModuleJPanel} = 'javax::swing::JPanel'->new();
        $self->{jScrollPane1} = 'javax::swing::JScrollPane'->new();
        $self->{inputAutomationModuleJList} = 'javax::swing::JList'->new();
        $self->{automationModuleConfigurationJPanel} = 'javax::swing::JPanel'->new();
        $self->{mainJMenuBar} = 'javax::swing::JMenuBar'->new();
        $self->{processingJMenu} = 'javax::swing::JMenu'->new();
        $self->{startJMenuItem} = 'javax::swing::JMenuItem'->new();
        $self->{stopJMenuItem} = 'javax::swing::JMenuItem'->new();
        $self->{optionsJMenu} = 'javax::swing::JMenu'->new();
        $self->{stopOnFocusJCheckBoxMenuItem} = 'javax::swing::JCheckBoxMenuItem'->new();
        $self->{toolsJMenu} = 'javax::swing::JMenu'->new();
        $self->{helpJMenuItem} = 'javax::swing::JMenuItem'->new();
        $self->{updatesJMenuItem} = 'javax::swing::JMenuItem'->new();
        $self->{subscriptionJMenuItem} = 'javax::swing::JMenuItem'->new();
        $self->{modulesJMenuItem} = 'javax::swing::JMenuItem'->new();
        $self->{aboutJMenuItem} = 'javax::swing::JMenuItem'->new();
        $self->{noModuleSelectedJDialog}->setMinimumSize('java::awt::Dimension'->new(200, 100));
        $self->{noModuleSelectedJLabel}->setText("Please Select A Module");
        my $noModuleSelectedJDialogLayout = 'javax::swing::GroupLayout'->new($self->{noModuleSelectedJDialog}->getContentPane());
        $self->{noModuleSelectedJDialog}->getContentPane()->setLayout($noModuleSelectedJDialogLayout);
        $noModuleSelectedJDialogLayout->setHorizontalGroup($noModuleSelectedJDialogLayout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGroup($noModuleSelectedJDialogLayout->createSequentialGroup()->addContainerGap()->addComponent($self->{noModuleSelectedJLabel})->addContainerGap(($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), 32767)));
        $noModuleSelectedJDialogLayout->setVerticalGroup($noModuleSelectedJDialogLayout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addComponent($self->{noModuleSelectedJLabel}, ($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{TRAILING}, ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), 48, 32767));
        $self->setDefaultCloseOperation(($javax::swing::WindowConstants::EXIT_ON_CLOSE // java::lang::Object::jstatic('javax::swing::WindowConstants', 'EXIT_ON_CLOSE')));
        $self->setMinimumSize('java::awt::Dimension'->new(325, 215));
        $self->setResizable(0);
        $self->addWindowFocusListener(do {
            package org::allbinary::input::automation::InputAutomationJFrame::AnonymousN69680 { our @ISA = ('java::awt::event::WindowFocusListener', 'java::lang::Object');
            

            sub windowGainedFocus {
                my ($self, $evt) = @_;
                $self->{jouter}->formWindowGainedFocus($evt);
            }
            

            sub windowLostFocus {
                my ($self, $evt) = @_;
                $self->{jouter}->formWindowLostFocus($evt);
            }
            }
            my $anonymous = 'org::allbinary::input::automation::InputAutomationJFrame::AnonymousN69680'->can('new') ? 'org::allbinary::input::automation::InputAutomationJFrame::AnonymousN69680'->new() : bless({}, 'org::allbinary::input::automation::InputAutomationJFrame::AnonymousN69680'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->addFocusListener(do {
            package org::allbinary::input::automation::InputAutomationJFrame::AnonymousN69846 { our @ISA = ('java::awt::event::FocusAdapter', 'java::lang::Object');
            

            sub focusGained {
                my ($self, $evt) = @_;
                $self->{jouter}->formFocusGained($evt);
            }
            

            sub focusLost {
                my ($self, $evt) = @_;
                $self->{jouter}->formFocusLost($evt);
            }
            }
            my $anonymous = 'org::allbinary::input::automation::InputAutomationJFrame::AnonymousN69846'->can('new') ? 'org::allbinary::input::automation::InputAutomationJFrame::AnonymousN69846'->new() : bless({}, 'org::allbinary::input::automation::InputAutomationJFrame::AnonymousN69846'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->{gameRobotJTabbedPane}->setMinimumSize('java::awt::Dimension'->new(320, 200));
        $self->{inputAutomationModuleJList}->setMinimumSize('java::awt::Dimension'->new(200, 0));
        $self->{inputAutomationModuleJList}->addListSelectionListener(do {
            package org::allbinary::input::automation::InputAutomationJFrame::AnonymousN70121 { our @ISA = ('javax::swing::event::ListSelectionListener', 'java::lang::Object');
            

            sub valueChanged {
                my ($self, $evt) = @_;
                $self->{jouter}->inputAutomationModuleJListValueChanged($evt);
            }
            }
            my $anonymous = 'org::allbinary::input::automation::InputAutomationJFrame::AnonymousN70121'->can('new') ? 'org::allbinary::input::automation::InputAutomationJFrame::AnonymousN70121'->new() : bless({}, 'org::allbinary::input::automation::InputAutomationJFrame::AnonymousN70121'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->{jScrollPane1}->setViewportView($self->{inputAutomationModuleJList});
        my $inputAutomationModuleJPanelLayout = 'javax::swing::GroupLayout'->new($self->{inputAutomationModuleJPanel});
        $self->{inputAutomationModuleJPanel}->setLayout($inputAutomationModuleJPanelLayout);
        $inputAutomationModuleJPanelLayout->setHorizontalGroup($inputAutomationModuleJPanelLayout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGroup($inputAutomationModuleJPanelLayout->createSequentialGroup()->addComponent($self->{jScrollPane1}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), 199, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')))->addContainerGap(367, 32767)));
        $inputAutomationModuleJPanelLayout->setVerticalGroup($inputAutomationModuleJPanelLayout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGroup($inputAutomationModuleJPanelLayout->createSequentialGroup()->addComponent($self->{jScrollPane1}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), 330, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')))->addContainerGap(($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), 32767)));
        $self->{gameRobotJTabbedPane}->addTab("Modules", $self->{inputAutomationModuleJPanel});
        my $automationModuleConfigurationJPanelLayout = 'javax::swing::GroupLayout'->new($self->{automationModuleConfigurationJPanel});
        $self->{automationModuleConfigurationJPanel}->setLayout($automationModuleConfigurationJPanelLayout);
        $automationModuleConfigurationJPanelLayout->setHorizontalGroup($automationModuleConfigurationJPanelLayout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGap(0, 566, 32767));
        $automationModuleConfigurationJPanelLayout->setVerticalGroup($automationModuleConfigurationJPanelLayout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGap(0, 334, 32767));
        $self->{gameRobotJTabbedPane}->addTab("Configuration", $self->{automationModuleConfigurationJPanel});
        $self->{processingJMenu}->setText("Processing");
        $self->{processingJMenu}->setToolTipText("Set module processing state");
        $self->{startJMenuItem}->setText($self->{commonStrings}->{START});
        $self->{startJMenuItem}->addActionListener(do {
            package org::allbinary::input::automation::InputAutomationJFrame::AnonymousN71194 { our @ISA = ('java::awt::event::ActionListener', 'java::lang::Object');
            

            sub actionPerformed {
                my ($self, $evt) = @_;
                $self->{jouter}->startJMenuItemActionPerformed($evt);
            }
            }
            my $anonymous = 'org::allbinary::input::automation::InputAutomationJFrame::AnonymousN71194'->can('new') ? 'org::allbinary::input::automation::InputAutomationJFrame::AnonymousN71194'->new() : bless({}, 'org::allbinary::input::automation::InputAutomationJFrame::AnonymousN71194'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->{processingJMenu}->add($self->{startJMenuItem});
        $self->{stopJMenuItem}->setText("Stop");
        $self->{stopJMenuItem}->addActionListener(do {
            package org::allbinary::input::automation::InputAutomationJFrame::AnonymousN71370 { our @ISA = ('java::awt::event::ActionListener', 'java::lang::Object');
            

            sub actionPerformed {
                my ($self, $evt) = @_;
                $self->{jouter}->stopJMenuItemActionPerformed($evt);
            }
            }
            my $anonymous = 'org::allbinary::input::automation::InputAutomationJFrame::AnonymousN71370'->can('new') ? 'org::allbinary::input::automation::InputAutomationJFrame::AnonymousN71370'->new() : bless({}, 'org::allbinary::input::automation::InputAutomationJFrame::AnonymousN71370'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->{processingJMenu}->add($self->{stopJMenuItem});
        $self->{mainJMenuBar}->add($self->{processingJMenu});
        $self->{optionsJMenu}->setText("Options");
        $self->{optionsJMenu}->addActionListener(do {
            package org::allbinary::input::automation::InputAutomationJFrame::AnonymousN71583 { our @ISA = ('java::awt::event::ActionListener', 'java::lang::Object');
            

            sub actionPerformed {
                my ($self, $evt) = @_;
                $self->{jouter}->optionsJMenuActionPerformed($evt);
            }
            }
            my $anonymous = 'org::allbinary::input::automation::InputAutomationJFrame::AnonymousN71583'->can('new') ? 'org::allbinary::input::automation::InputAutomationJFrame::AnonymousN71583'->new() : bless({}, 'org::allbinary::input::automation::InputAutomationJFrame::AnonymousN71583'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->{stopOnFocusJCheckBoxMenuItem}->setSelected(1);
        $self->{stopOnFocusJCheckBoxMenuItem}->setEnabled(0);
        $self->{stopOnFocusJCheckBoxMenuItem}->setLabel("Stop Module On Focus");
        $self->{stopOnFocusJCheckBoxMenuItem}->addActionListener(do {
            package org::allbinary::input::automation::InputAutomationJFrame::AnonymousN71782 { our @ISA = ('java::awt::event::ActionListener', 'java::lang::Object');
            

            sub actionPerformed {
                my ($self, $evt) = @_;
                $self->{jouter}->stopOnFocusJCheckBoxMenuItemActionPerformed($evt);
            }
            }
            my $anonymous = 'org::allbinary::input::automation::InputAutomationJFrame::AnonymousN71782'->can('new') ? 'org::allbinary::input::automation::InputAutomationJFrame::AnonymousN71782'->new() : bless({}, 'org::allbinary::input::automation::InputAutomationJFrame::AnonymousN71782'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->{optionsJMenu}->add($self->{stopOnFocusJCheckBoxMenuItem});
        $self->{mainJMenuBar}->add($self->{optionsJMenu});
        $self->{toolsJMenu}->setText("Help");
        $self->{helpJMenuItem}->setText("Help");
        $self->{helpJMenuItem}->addActionListener(do {
            package org::allbinary::input::automation::InputAutomationJFrame::AnonymousN72025 { our @ISA = ('java::awt::event::ActionListener', 'java::lang::Object');
            

            sub actionPerformed {
                my ($self, $evt) = @_;
                $self->{jouter}->helpJMenuItemActionPerformed($evt);
            }
            }
            my $anonymous = 'org::allbinary::input::automation::InputAutomationJFrame::AnonymousN72025'->can('new') ? 'org::allbinary::input::automation::InputAutomationJFrame::AnonymousN72025'->new() : bless({}, 'org::allbinary::input::automation::InputAutomationJFrame::AnonymousN72025'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->{toolsJMenu}->add($self->{helpJMenuItem});
        $self->{updatesJMenuItem}->setText("Updates");
        $self->{updatesJMenuItem}->addActionListener(do {
            package org::allbinary::input::automation::InputAutomationJFrame::AnonymousN72201 { our @ISA = ('java::awt::event::ActionListener', 'java::lang::Object');
            

            sub actionPerformed {
                my ($self, $evt) = @_;
                $self->{jouter}->updatesJMenuItemActionPerformed($evt);
            }
            }
            my $anonymous = 'org::allbinary::input::automation::InputAutomationJFrame::AnonymousN72201'->can('new') ? 'org::allbinary::input::automation::InputAutomationJFrame::AnonymousN72201'->new() : bless({}, 'org::allbinary::input::automation::InputAutomationJFrame::AnonymousN72201'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->{toolsJMenu}->add($self->{updatesJMenuItem});
        $self->{subscriptionJMenuItem}->setText("Subscription");
        $self->{subscriptionJMenuItem}->addActionListener(do {
            package org::allbinary::input::automation::InputAutomationJFrame::AnonymousN72377 { our @ISA = ('java::awt::event::ActionListener', 'java::lang::Object');
            

            sub actionPerformed {
                my ($self, $evt) = @_;
                $self->{jouter}->subscriptionJMenuItemActionPerformed($evt);
            }
            }
            my $anonymous = 'org::allbinary::input::automation::InputAutomationJFrame::AnonymousN72377'->can('new') ? 'org::allbinary::input::automation::InputAutomationJFrame::AnonymousN72377'->new() : bless({}, 'org::allbinary::input::automation::InputAutomationJFrame::AnonymousN72377'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->{toolsJMenu}->add($self->{subscriptionJMenuItem});
        $self->{modulesJMenuItem}->setText("Module Manager");
        $self->{modulesJMenuItem}->addActionListener(do {
            package org::allbinary::input::automation::InputAutomationJFrame::AnonymousN72553 { our @ISA = ('java::awt::event::ActionListener', 'java::lang::Object');
            

            sub actionPerformed {
                my ($self, $evt) = @_;
                $self->{jouter}->modulesJMenuItemActionPerformed($evt);
            }
            }
            my $anonymous = 'org::allbinary::input::automation::InputAutomationJFrame::AnonymousN72553'->can('new') ? 'org::allbinary::input::automation::InputAutomationJFrame::AnonymousN72553'->new() : bless({}, 'org::allbinary::input::automation::InputAutomationJFrame::AnonymousN72553'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->{toolsJMenu}->add($self->{modulesJMenuItem});
        $self->{aboutJMenuItem}->setText("About");
        $self->{aboutJMenuItem}->addActionListener(do {
            package org::allbinary::input::automation::InputAutomationJFrame::AnonymousN72729 { our @ISA = ('java::awt::event::ActionListener', 'java::lang::Object');
            

            sub actionPerformed {
                my ($self, $evt) = @_;
                $self->{jouter}->aboutJMenuItemActionPerformed($evt);
            }
            }
            my $anonymous = 'org::allbinary::input::automation::InputAutomationJFrame::AnonymousN72729'->can('new') ? 'org::allbinary::input::automation::InputAutomationJFrame::AnonymousN72729'->new() : bless({}, 'org::allbinary::input::automation::InputAutomationJFrame::AnonymousN72729'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->{toolsJMenu}->add($self->{aboutJMenuItem});
        $self->{mainJMenuBar}->add($self->{toolsJMenu});
        $self->setJMenuBar($self->{mainJMenuBar});
        my $layout = 'javax::swing::GroupLayout'->new($self->getContentPane());
        $self->getContentPane()->setLayout($layout);
        $layout->setHorizontalGroup($layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addComponent($self->{gameRobotJTabbedPane}, ($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{TRAILING}, ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), 571, 32767));
        $layout->setVerticalGroup($layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addComponent($self->{gameRobotJTabbedPane}, ($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{TRAILING}, ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), 359, 32767));
        $self->pack();
}


sub subscriptionJMenuItemActionPerformed {
    my ($self, $evt) = @_;
    return $self->SUPER::subscriptionJMenuItemActionPerformed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::subscriptionJMenuItemActionPerformed');
        try {
            'java::awt::Desktop'->getDesktop()->browse($self->{uri});
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "subscriptionJMenuItemActionPerformed", $e);
            } else { die $jexception; }}
}


sub updatesJMenuItemActionPerformed {
    my ($self, $evt) = @_;
    return $self->SUPER::updatesJMenuItemActionPerformed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::updatesJMenuItemActionPerformed');
        try {
            'java::awt::Desktop'->getDesktop()->browse($self->{uri});
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "updatesJMenuItemActionPerformed", $e);
            } else { die $jexception; }}
}


sub aboutJMenuItemActionPerformed {
    my ($self, $evt) = @_;
    return $self->SUPER::aboutJMenuItemActionPerformed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::aboutJMenuItemActionPerformed');
        my $textJDialog = ($java::lang::Object::jloaded{'org::allbinary::gui::dialog::BasicTextJDialog'} // java::lang::Object::jload('org::allbinary::gui::dialog::BasicTextJDialog'))->new("Copyright (c) 2002-2007 AllBinary");
        $textJDialog->setVisible(1);
        $textJDialog->setLocationRelativeTo($self);
}


sub modulesJMenuItemActionPerformed {
    my ($self, $evt) = @_;
    return $self->SUPER::modulesJMenuItemActionPerformed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::modulesJMenuItemActionPerformed');
        try {
            ($java::lang::Object::jloaded{'org::allbinary::input::automation::osgi::DesktopBundle'} // java::lang::Object::jload('org::allbinary::input::automation::osgi::DesktopBundle'))->new()->start();
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "modulesJMenuItemActionPerformed", $e);
            } else { die $jexception; }}
}


sub helpJMenuItemActionPerformed {
    my ($self, $evt) = @_;
    return $self->SUPER::helpJMenuItemActionPerformed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::helpJMenuItemActionPerformed');
        ($java::lang::Object::jloaded{'org::allbinary::logic::java::help::JavaHelpUtil'} // java::lang::Object::jload('org::allbinary::logic::java::help::JavaHelpUtil'))->getInstance()->show($self->{helpSet});
}


sub stopOnFocusJCheckBoxMenuItemActionPerformed {
    my ($self, $evt) = @_;
    return $self->SUPER::stopOnFocusJCheckBoxMenuItemActionPerformed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::stopOnFocusJCheckBoxMenuItemActionPerformed');
}


sub optionsJMenuActionPerformed {
    my ($self, $evt) = @_;
    return $self->SUPER::optionsJMenuActionPerformed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::optionsJMenuActionPerformed');
}


sub formWindowLostFocus {
    my ($self, $evt) = @_;
    return $self->SUPER::formWindowLostFocus(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::formWindowLostFocus');
        $self->{logUtil}->putF("Nothing", $self, "focusLost");
}


sub formWindowGainedFocus {
    my ($self, $evt) = @_;
    return $self->SUPER::formWindowGainedFocus(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::formWindowGainedFocus');
        if ($self->{stopOnFocusJCheckBoxMenuItem}->isSelected()) {
            $self->{logUtil}->putF("Stopping", $self, "focusGained");
            if (defined($self->{runnableInterface})) {
                $self->{runnableInterface}->setRunning(0);
            }
        }
}


sub formFocusLost {
    my ($self, $evt) = @_;
    return $self->SUPER::formFocusLost(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::formFocusLost');
}


sub formFocusGained {
    my ($self, $evt) = @_;
    return $self->SUPER::formFocusGained(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::formFocusGained');
}


sub inputAutomationModuleJListValueChanged {
    my ($self, $evt) = @_;
    return $self->SUPER::inputAutomationModuleJListValueChanged(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::inputAutomationModuleJListValueChanged');
        try {
            my $gameAutomationRobotModuleNameString = $self->{inputAutomationModuleJList}->getSelectedValue();
            if (defined($gameAutomationRobotModuleNameString)) {
                $self->{inputAutomationModuleInterface} = $self->{inputAutomationModuleFactory}->getInstance($gameAutomationRobotModuleNameString);
                $self->getAutomationModuleConfigurationJPanel()->removeAll();
                my $layout = $self->getAutomationModuleConfigurationJPanel()->getLayout();
                $layout->setHorizontalGroup($layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGap(0, 395, 32767)->addComponent($self->{inputAutomationModuleInterface}->getConfigurationJPanel(), ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE'))));
                $layout->setVerticalGroup($layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGap(0, 256, 32767)->addComponent($self->{inputAutomationModuleInterface}->getConfigurationJPanel(), ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE'))));
                $self->{gameRobotJTabbedPane}->setEnabledAt(1, 1);
                $self->{logUtil}->putF("Setting Module: " . ($gameAutomationRobotModuleNameString // 'null') . " and Configuration JPanel", $self, "gameAutomationRobotModuleJListValueChanged");
            } else {
                $self->{logUtil}->putF("Module name was null", $self, "gameAutomationRobotModuleJListValueChanged");
                $self->{gameRobotJTabbedPane}->setEnabledAt(1, 0);
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "gameAutomationRobotModuleJListValueChanged", $e);
            } else { die $jexception; }}
}


sub stopJMenuItemActionPerformed {
    my ($self, $evt) = @_;
    return $self->SUPER::stopJMenuItemActionPerformed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::stopJMenuItemActionPerformed');
        if (defined($self->{runnableInterface})) {
            $self->{runnableInterface}->setRunning(0);
        } else {
            $self->{noModuleSelectedJDialog}->setVisible(1);
            $self->{noModuleSelectedJDialog}->setLocationRelativeTo($self);
        }
}


sub startJMenuItemActionPerformed {
    my ($self, $evt) = @_;
    return $self->SUPER::startJMenuItemActionPerformed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::startJMenuItemActionPerformed');
        try {
            $self->{logUtil}->putF("Starting", $self, "startJMenuItemActionPerformed");
            if (defined($self->{inputAutomationModuleInterface})) {
                $self->{runnableInterface} = $self->{inputAutomationModuleInterface}->getInstance();
                if (defined($self->{runnableInterface})) {
                    $self->{thread} = 'java::lang::Thread'->new($self->{runnableInterface});
                    $self->{thread}->setPriority(($java::lang::Thread::MIN_PRIORITY // java::lang::Object::jstatic('java::lang::Thread', 'MIN_PRIORITY')) + 1);
                    $self->{thread}->start();
                } else {
                    $self->{logUtil}->putF("Runnnable was null", $self, "startJMenuItemActionPerformed");
                    $self->{noModuleSelectedJDialog}->setVisible(1);
                    $self->{noModuleSelectedJDialog}->setLocationRelativeTo($self);
                }
            } else {
                $self->{logUtil}->putF("InputAutomationModuleInterface was null", $self, "startJMenuItemActionPerformed");
                $self->{noModuleSelectedJDialog}->setVisible(1);
                $self->{noModuleSelectedJDialog}->setLocationRelativeTo($self);
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "startJMenuItemActionPerformed", $e);
            } else { die $jexception; }}
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::input::automation::InputAutomationJFrame::INPUTAUTOMATION_JFRAME;
}


sub destroy {
    my ($class) = @_;
        $org::allbinary::input::automation::InputAutomationJFrame::INPUTAUTOMATION_JFRAME->setVisible(0);
}


sub create {
    my ($class, $inputAutomationBundleActivatorListenerInterface) = @_;
        ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance();
        my $appUrlGlobals = ($java::lang::Object::jloaded{'org::allbinary::globals::AppUrlGlobals'} // java::lang::Object::jload('org::allbinary::globals::AppUrlGlobals'))->new();
        $appUrlGlobals->setWebappPath("G:/mnt/bc/mydev/work_automation/automation/run/");
        ($java::lang::Object::jloaded{'org::allbinary::globals::URLGLOBALS'} // java::lang::Object::jload('org::allbinary::globals::URLGLOBALS'))->init($appUrlGlobals);
        ($java::lang::Object::jloaded{'org::allbinary::logic::system::loader::WebappClassLoaderInfo'} // java::lang::Object::jload('org::allbinary::logic::system::loader::WebappClassLoaderInfo'))->setLoader(ref($appUrlGlobals)->getClassLoader());
        'java::awt::EventQueue'->invokeLater(do {
            package org::allbinary::input::automation::InputAutomationJFrame::AnonymousN76836 { our @ISA = ('org::allbinary::thread::ARunnable', 'java::lang::Object');
            

            sub run {
                my ($self) = @_;
                my $logUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
                my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
                try {
                    $logUtil->putF("Running", $self, $commonStrings->{RUN});
                    $INPUTAUTOMATION_JFRAME = 'org::allbinary::input::automation::InputAutomationJFrame'->new();
                    ($java::lang::Object::jloaded{'org::allbinary::input::automation::robot::InputRobotFactory'} // java::lang::Object::jload('org::allbinary::input::automation::robot::InputRobotFactory'))->getInstance()->addListener('org::allbinary::input::automation::InputAutomationJFrame'->getInstance());
                    if (defined($self->{jcaptures}->{inputAutomationBundleActivatorListenerInterface})) {
                        $self->{jcaptures}->{inputAutomationBundleActivatorListenerInterface}->registerAsService();
                        $self->{jcaptures}->{inputAutomationBundleActivatorListenerInterface}->useServices();
                    }
                    $INPUTAUTOMATION_JFRAME->setVisible(1);
                } catch ($jexception) {
                    $jexception = java::lang::Throwable::jwrap($jexception);
                    if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
                    $logUtil->put($commonStrings->{EXCEPTION}, $self, $commonStrings->{RUN}, $e);
                    } else { die $jexception; }
        }
            }
            }
            my $anonymous = 'org::allbinary::input::automation::InputAutomationJFrame::AnonymousN76836'->can('new') ? 'org::allbinary::input::automation::InputAutomationJFrame::AnonymousN76836'->new() : bless({}, 'org::allbinary::input::automation::InputAutomationJFrame::AnonymousN76836'); $anonymous->{jcaptures}->{inputAutomationBundleActivatorListenerInterface} = $inputAutomationBundleActivatorListenerInterface; $anonymous
        });
}


# throws Exception
sub main {
    my ($class, $args) = @_;
        'org::allbinary::input::automation::InputAutomationJFrame'->create(undef);
}


sub getAutomationModuleConfigurationJPanel {
    my ($self) = @_;
    return $self->SUPER::getAutomationModuleConfigurationJPanel(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getAutomationModuleConfigurationJPanel');
        return $self->{automationModuleConfigurationJPanel};
}


sub setAutomationModuleConfigurationJPanel {
    my ($self, $automationModuleConfigurationJPanel) = @_;
    return $self->SUPER::setAutomationModuleConfigurationJPanel(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setAutomationModuleConfigurationJPanel');
        $self->{automationModuleConfigurationJPanel} = $automationModuleConfigurationJPanel;
}


sub onAdd_j1_1 {
    my ($self, $inputAutomationRobotChangeEvent) = @_;
        try {
            $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, "onAdd");
            ($java::lang::Object::jloaded{'org::allbinary::input::automation::robot::InputRobotFactory'} // java::lang::Object::jload('org::allbinary::input::automation::robot::InputRobotFactory'))->getInstance()->add($inputAutomationRobotChangeEvent->getInputAutomationRobotInterfaceWrapper()->getInputRobotInterface());
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "onAdd", $e);
            } else { die $jexception; }}
}
BEGIN { *onAdd_jsig_InputAutomationRobotChangeEvent = \&onAdd_j1_1; }


sub onRemove_j1_1 {
    my ($self, $inputAutomationRobotChangeEvent) = @_;
        try {
            $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, "onRemove");
            ($java::lang::Object::jloaded{'org::allbinary::input::automation::robot::InputRobotFactory'} // java::lang::Object::jload('org::allbinary::input::automation::robot::InputRobotFactory'))->getInstance()->add($inputAutomationRobotChangeEvent->getInputAutomationRobotInterfaceWrapper()->getInputRobotInterface());
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "onRemove", $e);
            } else { die $jexception; }}
}
BEGIN { *onRemove_jsig_InputAutomationRobotChangeEvent = \&onRemove_j1_1; }


sub onAdd_j1_2 {
    my ($self, $inputAutomationConfigurationChangeEvent) = @_;
        try {
            $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, "onAdd");
            $self->{inputAutomationModuleConfigurations}->add($inputAutomationConfigurationChangeEvent->getInputAutomationModuleConfiguration());
            $self->init();
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "onAdd", $e);
            } else { die $jexception; }}
}
BEGIN { *onAdd_jsig_InputAutomationConfigurationModuleChangeEvent = \&onAdd_j1_2; }

sub onAdd {
    my ($invocant, @arguments) = @_;
    return onAdd_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return $invocant->SUPER::onAdd(@arguments) if __PACKAGE__->can('SUPER::onAdd');
    die "No method onAdd takes " . scalar(@arguments) . " arguments";
}

sub onAdd_j1 {
    my ($invocant, @arguments) = @_;
    return onAdd_j1_1($invocant, @arguments) if 1 && (!defined($arguments[0]) || UNIVERSAL::isa($arguments[0], 'org::allbinary::input::automation::robot::osgi::InputAutomationRobotChangeEvent'));
    return onAdd_j1_2($invocant, @arguments);
}


sub onRemove_j1_2 {
    my ($self, $inputAutomationConfigurationChangeEvent) = @_;
        try {
            $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, "onRemove");
            my $inputAutomationConfiguration = ($java::lang::Object::jloaded{'org::allbinary::input::automation::configuration::InputAutomationConfigurationFactory'} // java::lang::Object::jload('org::allbinary::input::automation::configuration::InputAutomationConfigurationFactory'))->getInstance()->{inputAutomationConfiguration};
            my $inputAutomationModuleConfigurationList = $inputAutomationConfiguration->getInputAutomationModuleConfigurationList();
            if (!defined($inputAutomationModuleConfigurationList)) {
                my $logUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
                my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
                $logUtil->putF("inputAutomationModuleConfigurationList: " . ($inputAutomationModuleConfigurationList // 'null'), $self, $commonStrings->{INIT});
                die java::lang::Throwable::jnew('java::lang::Exception');
            }
            my $inputAutomationModuleConfigurations = ($java::lang::Object::jloaded{'org::allbinary::input::automation::module::configuration::InputAutomationModuleConfigurations'} // java::lang::Object::jload('org::allbinary::input::automation::module::configuration::InputAutomationModuleConfigurations'))->new($inputAutomationConfiguration->getInputAutomationModuleConfigurationList());
            $inputAutomationModuleConfigurations->remove($inputAutomationConfigurationChangeEvent->getInputAutomationModuleConfiguration());
            $self->init();
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "onRemove", $e);
            } else { die $jexception; }}
}
BEGIN { *onRemove_jsig_InputAutomationConfigurationModuleChangeEvent = \&onRemove_j1_2; }

sub onRemove {
    my ($invocant, @arguments) = @_;
    return onRemove_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return $invocant->SUPER::onRemove(@arguments) if __PACKAGE__->can('SUPER::onRemove');
    die "No method onRemove takes " . scalar(@arguments) . " arguments";
}

sub onRemove_j1 {
    my ($invocant, @arguments) = @_;
    return onRemove_j1_1($invocant, @arguments) if 1 && (!defined($arguments[0]) || UNIVERSAL::isa($arguments[0], 'org::allbinary::input::automation::robot::osgi::InputAutomationRobotChangeEvent'));
    return onRemove_j1_2($invocant, @arguments);
}

use java::lang::Object ();
use org::allbinary::thread::ARunnable ();
# use java::net::URI ();
# use java::net::URL ();
# use java::awt::Desktop ();
# use java::util::List ();
# use javax::swing::ImageIcon ();
# use javax::swing::JDialog ();
# use javax::help::HelpSet ();
# use javax::help::event::HelpSetEvent ();
# use javax::help::event::HelpSetListener ();
use bundle::input::automation::InputAutomationBundleActivatorListenerInterface ();
use bundle::input::automation::module::configuration::InputAutomationConfigurationModuleChangeListener ();
use bundle::input::automation::robot::InputAutomationRobotChangeListener ();
# lazy: use org::allbinary::globals::AppUrlGlobals ();
# lazy: use org::allbinary::globals::URLGLOBALS ();
# lazy: use org::allbinary::gui::dialog::BasicTextJDialog ();
# lazy: use org::allbinary::gui::swing::workers::JListSwingWorker ();
# lazy: use org::allbinary::input::automation::configuration::InputAutomationConfiguration ();
# lazy: use org::allbinary::input::automation::configuration::InputAutomationConfigurationFactory ();
# lazy: use org::allbinary::input::automation::configuration::InputAutomationConfigurationModuleChangeEvent ();
# lazy: use org::allbinary::input::automation::module::InputAutomationModuleFactoryFactory ();
# lazy: use org::allbinary::input::automation::module::InputAutomationModuleFactoryInterface ();
# lazy: use org::allbinary::input::automation::module::configuration::InputAutomationModuleConfiguration ();
# lazy: use org::allbinary::input::automation::module::configuration::InputAutomationModuleConfigurations ();
# lazy: use org::allbinary::input::automation::osgi::DesktopBundle ();
# lazy: use org::allbinary::input::automation::robot::InputRobotFactory ();
# lazy: use org::allbinary::input::automation::robot::osgi::InputAutomationRobotChangeEvent ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
# lazy: use org::allbinary::logic::java::help::JavaHelpUtil ();
# lazy: use org::allbinary::logic::system::loader::WebappClassLoaderInfo ();
# lazy: use org::allbinary::logic::system::security::licensing::InputAutomationClientInformationFactory ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::thread::RunnableInterface ();
# use java::awt::Dimension ();
# use java::awt::EventQueue ();
# use java::awt::event::ActionEvent ();
# use java::awt::event::ActionListener ();
# use java::awt::event::FocusAdapter ();
# use java::awt::event::FocusEvent ();
# use java::awt::event::WindowEvent ();
# use java::awt::event::WindowFocusListener ();
# use javax::swing::GroupLayout ();
# use javax::swing::JCheckBoxMenuItem ();
# use javax::swing::JFrame ();
# use javax::swing::JLabel ();
# use javax::swing::JList ();
# use javax::swing::JMenu ();
# use javax::swing::JMenuBar ();
# use javax::swing::JMenuItem ();
# use javax::swing::JPanel ();
# use javax::swing::JScrollPane ();
# use javax::swing::JTabbedPane ();
# use javax::swing::WindowConstants ();
# use javax::swing::event::ListSelectionEvent ();
# use javax::swing::event::ListSelectionListener ();
use java::lang::Thread ();

1;

