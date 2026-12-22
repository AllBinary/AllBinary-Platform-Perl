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

package org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{stringUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{genericProfiles} = undef unless exists $self->{genericProfiles};
    $self->{selectedGenericProfile} = undef unless exists $self->{selectedGenericProfile};
    $self->{blankGenericProfileActionsJPanel} = undef unless exists $self->{blankGenericProfileActionsJPanel};
    $self->{buttonGroup2} = undef unless exists $self->{buttonGroup2};
    $self->{captureComparisonJCheckBox} = undef unless exists $self->{captureComparisonJCheckBox};
    $self->{captureMotionAnalysisJCheckBox} = undef unless exists $self->{captureMotionAnalysisJCheckBox};
    $self->{deleteProfileJButton} = undef unless exists $self->{deleteProfileJButton};
    $self->{genericJTabbedPane} = undef unless exists $self->{genericJTabbedPane};
    $self->{genericProfilesJList} = undef unless exists $self->{genericProfilesJList};
    $self->{genericProfilesJPanel} = undef unless exists $self->{genericProfilesJPanel};
    $self->{genericProfilesJScrollPane} = undef unless exists $self->{genericProfilesJScrollPane};
    $self->{jLabel1} = undef unless exists $self->{jLabel1};
    $self->{jLabel2} = undef unless exists $self->{jLabel2};
    $self->{jLabel3} = undef unless exists $self->{jLabel3};
    $self->{jPanel1} = undef unless exists $self->{jPanel1};
    $self->{newProfileJButton} = undef unless exists $self->{newProfileJButton};
    $self->{newProfileJDialog} = undef unless exists $self->{newProfileJDialog};
    $self->{newProfileNameJLabel} = undef unless exists $self->{newProfileNameJLabel};
    $self->{newProfileNameJTextField} = undef unless exists $self->{newProfileNameJTextField};
    $self->{okNewProfileJButton} = undef unless exists $self->{okNewProfileJButton};
    $self->{savedCaptureJRadioButton} = undef unless exists $self->{savedCaptureJRadioButton};
    $self->{screenCaptureJRadioButton} = undef unless exists $self->{screenCaptureJRadioButton};
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->initComponents();
        $self->setGenericProfiles('org::allbinary::input::automation::module::generic::configuration::profile::GenericProfiles'->new(($org::allbinary::input::automation::module::generic::configuration::profile::GenericProfiles::DEFAULT_FILE // java::lang::Object::jstatic('org::allbinary::input::automation::module::generic::configuration::profile::GenericProfiles', 'DEFAULT_FILE'))));
        $self->selectFirstElement();
    return $self;
}


sub initComponents {
    my ($self) = @_;
    return $self->SUPER::initComponents(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::initComponents');
        $self->{newProfileJDialog} = 'javax::swing::JDialog'->new();
        $self->{okNewProfileJButton} = 'javax::swing::JButton'->new();
        $self->{newProfileNameJLabel} = 'javax::swing::JLabel'->new();
        $self->{newProfileNameJTextField} = 'javax::swing::JTextField'->new();
        $self->{buttonGroup2} = 'javax::swing::ButtonGroup'->new();
        $self->{genericJTabbedPane} = 'javax::swing::JTabbedPane'->new();
        $self->{genericProfilesJPanel} = 'javax::swing::JPanel'->new();
        $self->{genericProfilesJScrollPane} = 'javax::swing::JScrollPane'->new();
        $self->{genericProfilesJList} = 'javax::swing::JList'->new();
        $self->{newProfileJButton} = 'javax::swing::JButton'->new();
        $self->{deleteProfileJButton} = 'javax::swing::JButton'->new();
        $self->{jPanel1} = 'javax::swing::JPanel'->new();
        $self->{screenCaptureJRadioButton} = 'javax::swing::JRadioButton'->new();
        $self->{jLabel1} = 'javax::swing::JLabel'->new();
        $self->{jLabel2} = 'javax::swing::JLabel'->new();
        $self->{savedCaptureJRadioButton} = 'javax::swing::JRadioButton'->new();
        $self->{captureMotionAnalysisJCheckBox} = 'javax::swing::JCheckBox'->new();
        $self->{captureComparisonJCheckBox} = 'javax::swing::JCheckBox'->new();
        $self->{jLabel3} = 'javax::swing::JLabel'->new();
        $self->{blankGenericProfileActionsJPanel} = 'javax::swing::JPanel'->new();
        $self->{newProfileJDialog}->setMinimumSize('java::awt::Dimension'->new(250, 150));
        $self->{newProfileJDialog}->setResizable(0);
        $self->{okNewProfileJButton}->setText("Ok");
        $self->{okNewProfileJButton}->addActionListener(do {
            package org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel::AnonymousN67566 { our @ISA = ('java::awt::event::ActionListener', 'java::lang::Object');
            

            sub actionPerformed {
                my ($self, $evt) = @_;
                $self->{jouter}->okNewProfileJButtonActionPerformed($evt);
            }
            }
            my $anonymous = 'org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel::AnonymousN67566'->can('new') ? 'org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel::AnonymousN67566'->new() : bless({}, 'org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel::AnonymousN67566'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->{newProfileNameJLabel}->setText("New Profile Name");
        my $newProfileJDialogLayout = 'javax::swing::GroupLayout'->new($self->{newProfileJDialog}->getContentPane());
        $self->{newProfileJDialog}->getContentPane()->setLayout($newProfileJDialogLayout);
        $newProfileJDialogLayout->setHorizontalGroup($newProfileJDialogLayout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGroup($newProfileJDialogLayout->createSequentialGroup()->addGroup($newProfileJDialogLayout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGroup($newProfileJDialogLayout->createSequentialGroup()->addGap(80, 80, 80)->addComponent($self->{newProfileNameJLabel}))->addGroup($newProfileJDialogLayout->createSequentialGroup()->addGap(30, 30, 30)->addComponent($self->{newProfileNameJTextField}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), 180, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE'))))->addGroup($newProfileJDialogLayout->createSequentialGroup()->addGap(100, 100, 100)->addComponent($self->{okNewProfileJButton})))->addContainerGap(35, 32767)));
        $newProfileJDialogLayout->setVerticalGroup($newProfileJDialogLayout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGroup($newProfileJDialogLayout->createSequentialGroup()->addGap(10, 10, 10)->addComponent($self->{newProfileNameJLabel})->addGap(16, 16, 16)->addComponent($self->{newProfileNameJTextField}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')))->addGap(20, 20, 20)->addComponent($self->{okNewProfileJButton})));
        $self->setLayout('java::awt::GridLayout'->new(1, 0));
        $self->setMinimumSize('java::awt::Dimension'->new(400, 300));
        $self->setPreferredSize('java::awt::Dimension'->new(700, 700));
        $self->{genericJTabbedPane}->setToolTipText($self->{stringUtil}->{EMPTY_STRING});
        $self->{genericJTabbedPane}->setMinimumSize('java::awt::Dimension'->new(800, 600));
        $self->{genericProfilesJPanel}->setMinimumSize('java::awt::Dimension'->new(400, 300));
        $self->{genericProfilesJPanel}->setPreferredSize('java::awt::Dimension'->new(0, 0));
        $self->{genericProfilesJList}->addListSelectionListener(do {
            package org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel::AnonymousN68802 { our @ISA = ('javax::swing::event::ListSelectionListener', 'java::lang::Object');
            

            sub valueChanged {
                my ($self, $evt) = @_;
                $self->{jouter}->genericProfilesJListValueChanged($evt);
            }
            }
            my $anonymous = 'org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel::AnonymousN68802'->can('new') ? 'org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel::AnonymousN68802'->new() : bless({}, 'org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel::AnonymousN68802'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->{genericProfilesJScrollPane}->setViewportView($self->{genericProfilesJList});
        $self->{newProfileJButton}->setText("New");
        $self->{newProfileJButton}->setToolTipText("Creates a new profile");
        $self->{newProfileJButton}->addActionListener(do {
            package org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel::AnonymousN69008 { our @ISA = ('java::awt::event::ActionListener', 'java::lang::Object');
            

            sub actionPerformed {
                my ($self, $evt) = @_;
                $self->{jouter}->newProfileJButtonActionPerformed($evt);
            }
            }
            my $anonymous = 'org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel::AnonymousN69008'->can('new') ? 'org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel::AnonymousN69008'->new() : bless({}, 'org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel::AnonymousN69008'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->{deleteProfileJButton}->setText("Delete");
        $self->{deleteProfileJButton}->setToolTipText("Deletes the selected profile");
        $self->{deleteProfileJButton}->addActionListener(do {
            package org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel::AnonymousN69177 { our @ISA = ('java::awt::event::ActionListener', 'java::lang::Object');
            

            sub actionPerformed {
                my ($self, $evt) = @_;
                $self->{jouter}->deleteProfileJButtonActionPerformed($evt);
            }
            }
            my $anonymous = 'org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel::AnonymousN69177'->can('new') ? 'org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel::AnonymousN69177'->new() : bless({}, 'org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel::AnonymousN69177'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->{jPanel1}->setPreferredSize('java::awt::Dimension'->new(1000, 100));
        $self->{screenCaptureJRadioButton}->setText("Screen Captures");
        $self->{screenCaptureJRadioButton}->setToolTipText("Records the screen into memory for logical processing");
        $self->{screenCaptureJRadioButton}->setBorder('javax::swing::BorderFactory'->createEmptyBorder(0, 0, 0, 0));
        $self->{screenCaptureJRadioButton}->setMargin('java::awt::Insets'->new(0, 0, 0, 0));
        $self->{screenCaptureJRadioButton}->addActionListener(do {
            package org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel::AnonymousN69513 { our @ISA = ('java::awt::event::ActionListener', 'java::lang::Object');
            

            sub actionPerformed {
                my ($self, $evt) = @_;
                $self->{jouter}->screenCaptureJRadioButtonActionPerformed($evt);
            }
            }
            my $anonymous = 'org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel::AnonymousN69513'->can('new') ? 'org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel::AnonymousN69513'->new() : bless({}, 'org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel::AnonymousN69513'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->{jLabel1}->setText("Profile Options");
        $self->{jLabel2}->setText("Process From:");
        $self->{savedCaptureJRadioButton}->setText("Saved Images");
        $self->{savedCaptureJRadioButton}->setToolTipText("Loads images from files for logical processing.  Usually for debugging your profile actions");
        $self->{savedCaptureJRadioButton}->setBorder('javax::swing::BorderFactory'->createEmptyBorder(0, 0, 0, 0));
        $self->{savedCaptureJRadioButton}->setMargin('java::awt::Insets'->new(0, 0, 0, 0));
        $self->{savedCaptureJRadioButton}->addActionListener(do {
            package org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel::AnonymousN69860 { our @ISA = ('java::awt::event::ActionListener', 'java::lang::Object');
            

            sub actionPerformed {
                my ($self, $evt) = @_;
                $self->{jouter}->savedCaptureJRadioButtonActionPerformed($evt);
            }
            }
            my $anonymous = 'org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel::AnonymousN69860'->can('new') ? 'org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel::AnonymousN69860'->new() : bless({}, 'org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel::AnonymousN69860'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->{captureMotionAnalysisJCheckBox}->setText("Motion Analysis");
        $self->{captureMotionAnalysisJCheckBox}->setToolTipText("Uses image comparison and contraints to locate moving objects");
        $self->{captureMotionAnalysisJCheckBox}->setBorder('javax::swing::BorderFactory'->createEmptyBorder(0, 0, 0, 0));
        $self->{captureMotionAnalysisJCheckBox}->setMargin('java::awt::Insets'->new(0, 0, 0, 0));
        $self->{captureMotionAnalysisJCheckBox}->addActionListener(do {
            package org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel::AnonymousN70147 { our @ISA = ('java::awt::event::ActionListener', 'java::lang::Object');
            

            sub actionPerformed {
                my ($self, $evt) = @_;
                $self->{jouter}->captureMotionAnalysisJCheckBoxActionPerformed($evt);
            }
            }
            my $anonymous = 'org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel::AnonymousN70147'->can('new') ? 'org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel::AnonymousN70147'->new() : bless({}, 'org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel::AnonymousN70147'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->{captureComparisonJCheckBox}->setText("Comparison");
        $self->{captureComparisonJCheckBox}->setToolTipText("Compares the last two input images for multi image logic");
        $self->{captureComparisonJCheckBox}->setBorder('javax::swing::BorderFactory'->createEmptyBorder(0, 0, 0, 0));
        $self->{captureComparisonJCheckBox}->setMargin('java::awt::Insets'->new(0, 0, 0, 0));
        $self->{captureComparisonJCheckBox}->addActionListener(do {
            package org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel::AnonymousN70434 { our @ISA = ('java::awt::event::ActionListener', 'java::lang::Object');
            

            sub actionPerformed {
                my ($self, $evt) = @_;
                $self->{jouter}->captureComparisonJCheckBoxActionPerformed($evt);
            }
            }
            my $anonymous = 'org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel::AnonymousN70434'->can('new') ? 'org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel::AnonymousN70434'->new() : bless({}, 'org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationJPanel::AnonymousN70434'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->{jLabel3}->setText("Image Processing:");
        $self->{jLabel3}->setToolTipText("Turns on/off various extended image processing");
        my $jPanel1Layout = 'javax::swing::GroupLayout'->new($self->{jPanel1});
        $self->{jPanel1}->setLayout($jPanel1Layout);
        $jPanel1Layout->setHorizontalGroup($jPanel1Layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGroup($jPanel1Layout->createSequentialGroup()->addGroup($jPanel1Layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addComponent($self->{screenCaptureJRadioButton})->addComponent($self->{jLabel1})->addComponent($self->{jLabel2})->addComponent($self->{savedCaptureJRadioButton})->addComponent($self->{captureMotionAnalysisJCheckBox})->addComponent($self->{captureComparisonJCheckBox})->addComponent($self->{jLabel3}))->addContainerGap(22, 32767)));
        $jPanel1Layout->setVerticalGroup($jPanel1Layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGroup($jPanel1Layout->createSequentialGroup()->addComponent($self->{jLabel1})->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED})->addComponent($self->{jLabel2})->addGap(7, 7, 7)->addComponent($self->{screenCaptureJRadioButton})->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED})->addComponent($self->{savedCaptureJRadioButton})->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED})->addComponent($self->{jLabel3})->addGap(7, 7, 7)->addComponent($self->{captureComparisonJCheckBox})->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED})->addComponent($self->{captureMotionAnalysisJCheckBox})->addContainerGap(106, 32767)));
        my $genericProfilesJPanelLayout = 'javax::swing::GroupLayout'->new($self->{genericProfilesJPanel});
        $self->{genericProfilesJPanel}->setLayout($genericProfilesJPanelLayout);
        $genericProfilesJPanelLayout->setHorizontalGroup($genericProfilesJPanelLayout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGroup($genericProfilesJPanelLayout->createSequentialGroup()->addGroup($genericProfilesJPanelLayout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGroup($genericProfilesJPanelLayout->createSequentialGroup()->addComponent($self->{newProfileJButton})->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED})->addComponent($self->{deleteProfileJButton}))->addGroup($genericProfilesJPanelLayout->createSequentialGroup()->addComponent($self->{genericProfilesJScrollPane}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')))->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED})->addComponent($self->{jPanel1}, ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), 119, 32767)))->addContainerGap()));
        $genericProfilesJPanelLayout->setVerticalGroup($genericProfilesJPanelLayout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGroup($genericProfilesJPanelLayout->createSequentialGroup()->addGroup($genericProfilesJPanelLayout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{BASELINE})->addComponent($self->{newProfileJButton})->addComponent($self->{deleteProfileJButton}))->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED})->addGroup($genericProfilesJPanelLayout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addComponent($self->{jPanel1}, ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), 246, 32767)->addComponent($self->{genericProfilesJScrollPane}, ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), 246, 32767))));
        $self->{genericJTabbedPane}->addTab("Profiles", $self->{genericProfilesJPanel});
        my $blankGenericProfileActionsJPanelLayout = 'javax::swing::GroupLayout'->new($self->{blankGenericProfileActionsJPanel});
        $self->{blankGenericProfileActionsJPanel}->setLayout($blankGenericProfileActionsJPanelLayout);
        $blankGenericProfileActionsJPanelLayout->setHorizontalGroup($blankGenericProfileActionsJPanelLayout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGap(0, 395, 32767));
        $blankGenericProfileActionsJPanelLayout->setVerticalGroup($blankGenericProfileActionsJPanelLayout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGap(0, 275, 32767));
        $self->{genericJTabbedPane}->addTab("Actions", $self->{blankGenericProfileActionsJPanel});
        $self->add($self->{genericJTabbedPane});
}


sub savedCaptureJRadioButtonActionPerformed {
    my ($self, $evt) = @_;
    return $self->SUPER::savedCaptureJRadioButtonActionPerformed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::savedCaptureJRadioButtonActionPerformed');
        try {
            if ($self->{savedCaptureJRadioButton}->isSelected()) {
                $self->{logUtil}->putF("Selected", $self, "savedCaptureJRadioButtonActionPerformed");
                $self->getSelectedGenericProfile()->add(($org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType::SAVED_CAPTURE // java::lang::Object::jstatic('org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType', 'SAVED_CAPTURE')));
                $self->getSelectedGenericProfile()->remove(($org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType::SCREEN_CAPTURE // java::lang::Object::jstatic('org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType', 'SCREEN_CAPTURE')));
                $self->{screenCaptureJRadioButton}->setSelected(0);
                $self->getGenericProfiles()->save();
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "savedCaptureJRadioButtonActionPerformed", $e);
            } else { die $jexception; }}
}


sub screenCaptureJRadioButtonActionPerformed {
    my ($self, $evt) = @_;
    return $self->SUPER::screenCaptureJRadioButtonActionPerformed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::screenCaptureJRadioButtonActionPerformed');
        try {
            if ($self->{screenCaptureJRadioButton}->isSelected()) {
                $self->{logUtil}->putF("Selected", $self, "screenCaptureJRadioButtonActionPerformed");
                $self->getSelectedGenericProfile()->add(($org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType::SCREEN_CAPTURE // java::lang::Object::jstatic('org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType', 'SCREEN_CAPTURE')));
                $self->getSelectedGenericProfile()->remove(($org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType::SAVED_CAPTURE // java::lang::Object::jstatic('org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType', 'SAVED_CAPTURE')));
                $self->{savedCaptureJRadioButton}->setSelected(0);
                $self->getGenericProfiles()->save();
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "screenCaptureJRadioButtonActionPerformed", $e);
            } else { die $jexception; }}
}


sub captureMotionAnalysisJCheckBoxActionPerformed {
    my ($self, $evt) = @_;
    return $self->SUPER::captureMotionAnalysisJCheckBoxActionPerformed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::captureMotionAnalysisJCheckBoxActionPerformed');
        try {
            if ($self->{captureMotionAnalysisJCheckBox}->isSelected()) {
                $self->getSelectedGenericProfile()->add(($org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType::MOTION // java::lang::Object::jstatic('org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType', 'MOTION')));
            } else {
                $self->getSelectedGenericProfile()->remove(($org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType::MOTION // java::lang::Object::jstatic('org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType', 'MOTION')));
            }
            $self->getGenericProfiles()->save();
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "captureComparisonJCheckBoxActionPerformed", $e);
            } else { die $jexception; }}
}


sub captureComparisonJCheckBoxActionPerformed {
    my ($self, $evt) = @_;
    return $self->SUPER::captureComparisonJCheckBoxActionPerformed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::captureComparisonJCheckBoxActionPerformed');
        try {
            if ($self->{captureComparisonJCheckBox}->isSelected()) {
                $self->getSelectedGenericProfile()->add(($org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType::COMPARISON // java::lang::Object::jstatic('org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType', 'COMPARISON')));
            } else {
                $self->getSelectedGenericProfile()->remove(($org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType::COMPARISON // java::lang::Object::jstatic('org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType', 'COMPARISON')));
            }
            $self->getGenericProfiles()->save();
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "captureComparisonJCheckBoxActionPerformed", $e);
            } else { die $jexception; }}
}


# throws Exception
sub updateProfileUI {
    my ($self, $profileNameString) = @_;
    return $self->SUPER::updateProfileUI(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::updateProfileUI');
        $self->getBlankGenericProfileActionsJPanel()->removeAll();
        if (defined($profileNameString)) {
            my $genericProfileActionsJPanel = ($java::lang::Object::jloaded{'org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionsJPanel'} // java::lang::Object::jload('org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionsJPanel'))->new();
            $self->setSelectedGenericProfile($self->getGenericProfiles()->get($profileNameString));
            $self->getSelectedGenericProfile()->setGenericProfileActions(($java::lang::Object::jloaded{'org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActions'} // java::lang::Object::jload('org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActions'))->new($genericProfileActionsJPanel, $profileNameString));
            $genericProfileActionsJPanel->setGenericProfileActions($self->getSelectedGenericProfile()->getGenericProfileActions());
            $genericProfileActionsJPanel->selectFirstElement();
            my $layout = $self->getBlankGenericProfileActionsJPanel()->getLayout();
            $layout->setHorizontalGroup($layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGap(0, 395, 32767)->addComponent($genericProfileActionsJPanel, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE'))));
            $layout->setVerticalGroup($layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGap(0, 256, 32767)->addComponent($genericProfileActionsJPanel, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE'))));
            $self->updateProfileOptions();
            $self->{logUtil}->putF("Setting Configuration Profile JPanel", $self, "updateProfileUI");
        } else {
            $self->{logUtil}->putF("Null Configuration Profile", $self, "updateProfileUI");
        }
}


# throws Exception
sub selectFirstElement {
    my ($self) = @_;
    return $self->SUPER::selectFirstElement(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::selectFirstElement');
        $self->{genericProfilesJList}->setModel($self->getGenericProfiles()->getDefaultListModelHelper()->getListModel());
        if ($self->{genericProfilesJList}->getModel()->getSize() > 0) {
            $self->{genericProfilesJList}->setSelectedValue($self->{genericProfilesJList}->getModel()->getElementAt(0), 1);
            $self->updateProfileUI($self->{genericProfilesJList}->getModel()->getElementAt(0));
        }
}


# throws Exception
sub updateProfileOptions {
    my ($self) = @_;
    return $self->SUPER::updateProfileOptions(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::updateProfileOptions');
        $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, "updateProfileOptions");
        my $genericProfile = $self->getSelectedGenericProfile();
        my $vector = $genericProfile->getGenericProfileDataWorkerTypeVector();
        $self->{screenCaptureJRadioButton}->setSelected(0);
        $self->{savedCaptureJRadioButton}->setSelected(0);
        $self->{captureComparisonJCheckBox}->setSelected(0);
        $self->{captureMotionAnalysisJCheckBox}->setSelected(0);
        my $size = $vector->size();
        for (my $index = 0; $index < $size; $index++) {
            my $genericProfileDataWorkerType = $vector->get($index);
            $self->{logUtil}->putF(($genericProfile->getName() // 'null') . " has GenericProfileDataWorkerType: " . (java::lang::Object::jstring($genericProfileDataWorkerType) // 'null'), $self, "updateProfileOptions");
            if (java::lang::Object::jsame($genericProfileDataWorkerType, ($org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType::SCREEN_CAPTURE // java::lang::Object::jstatic('org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType', 'SCREEN_CAPTURE')))
            ) {
                $self->{logUtil}->putF("Screen Capture Selected", $self, "updateProfileOptions");
                $self->{screenCaptureJRadioButton}->setSelected(1);
            } elsif (java::lang::Object::jsame($genericProfileDataWorkerType, ($org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType::SAVED_CAPTURE // java::lang::Object::jstatic('org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType', 'SAVED_CAPTURE')))
            ) {
                $self->{logUtil}->putF("Saved Capture Selected", $self, "updateProfileOptions");
                $self->{savedCaptureJRadioButton}->setSelected(1);
            } elsif (java::lang::Object::jsame($genericProfileDataWorkerType, ($org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType::COMPARISON // java::lang::Object::jstatic('org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType', 'COMPARISON')))
            ) {
                $self->{logUtil}->putF("Checking Comparison Box", $self, "updateProfileOptions");
                $self->{captureComparisonJCheckBox}->setSelected(1);
            } elsif (java::lang::Object::jsame($genericProfileDataWorkerType, ($org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType::MOTION // java::lang::Object::jstatic('org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType', 'MOTION')))
            ) {
                $self->{logUtil}->putF("Checking Motion Box", $self, "updateProfileOptions");
                $self->{captureMotionAnalysisJCheckBox}->setSelected(1);
            }
        }
        if (!($self->{screenCaptureJRadioButton}->isSelected()) && !($self->{savedCaptureJRadioButton}->isSelected())) {
            $self->{screenCaptureJRadioButton}->setSelected(1);
            $self->getSelectedGenericProfile()->add(($org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType::SCREEN_CAPTURE // java::lang::Object::jstatic('org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType', 'SCREEN_CAPTURE')));
        }
        $self->{logUtil}->putF($self->{commonStrings}->{END}, $self, "updateProfileOptions");
}


sub getBlankGenericProfileActionsJPanel {
    my ($self) = @_;
    return $self->SUPER::getBlankGenericProfileActionsJPanel(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getBlankGenericProfileActionsJPanel');
        return $self->{blankGenericProfileActionsJPanel};
}


sub setBlankGenericProfileActionsJPanel {
    my ($self, $blankGenericProfileActionsJPanel) = @_;
    return $self->SUPER::setBlankGenericProfileActionsJPanel(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setBlankGenericProfileActionsJPanel');
        $self->{blankGenericProfileActionsJPanel} = $blankGenericProfileActionsJPanel;
}


sub getGenericProfiles {
    my ($self) = @_;
    return $self->SUPER::getGenericProfiles(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getGenericProfiles');
        return $self->{genericProfiles};
}


sub setGenericProfiles {
    my ($self, $genericProfiles) = @_;
    return $self->SUPER::setGenericProfiles(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::input::automation::module::generic::configuration::profile::GenericProfiles'))) && __PACKAGE__->can('SUPER::setGenericProfiles');
        $self->{genericProfiles} = $genericProfiles;
}


sub getSelectedGenericProfile {
    my ($self) = @_;
    return $self->SUPER::getSelectedGenericProfile(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getSelectedGenericProfile');
        return $self->{selectedGenericProfile};
}


sub setSelectedGenericProfile {
    my ($self, $selectedGenericProfile) = @_;
    return $self->SUPER::setSelectedGenericProfile(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::input::automation::module::generic::configuration::profile::GenericProfile'))) && __PACKAGE__->can('SUPER::setSelectedGenericProfile');
        $self->{selectedGenericProfile} = $selectedGenericProfile;
}


sub genericProfilesJListValueChanged {
    my ($self, $evt) = @_;
    return $self->SUPER::genericProfilesJListValueChanged(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::genericProfilesJListValueChanged');
        try {
            my $profileNameString = $self->{genericProfilesJList}->getSelectedValue();
            $self->updateProfileUI($profileNameString);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "genericProfilesJListValueChanged", $e);
            } else { die $jexception; }}
}


sub deleteProfileJButtonActionPerformed {
    my ($self, $evt) = @_;
    return $self->SUPER::deleteProfileJButtonActionPerformed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::deleteProfileJButtonActionPerformed');
        try {
            my $anyType = $self->{genericProfilesJList}->getSelectedValues();
            for (my $index = 0; $index < scalar(@{$anyType}); $index++) {
                my $nextSelectedValueString = $anyType->[$index];
                $self->getGenericProfiles()->remove($nextSelectedValueString);
            }
            $self->selectFirstElement();
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "deleteProfileJButtonActionPerformed", $e);
            } else { die $jexception; }}
}


sub okNewProfileJButtonActionPerformed {
    my ($self, $evt) = @_;
    return $self->SUPER::okNewProfileJButtonActionPerformed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::okNewProfileJButtonActionPerformed');
        try {
            my $newProfileName = $self->{newProfileNameJTextField}->getText();
            $self->getGenericProfiles()->add($newProfileName);
            $self->{genericProfilesJList}->setModel($self->getGenericProfiles()->getDefaultListModelHelper()->getListModel());
            $self->{genericProfilesJList}->setSelectedValue($newProfileName, 1);
            $self->{newProfileJDialog}->setVisible(0);
            $self->updateProfileUI($newProfileName);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "okNewProfileJButtonActionPerformed", $e);
            } else { die $jexception; }}
}


sub newProfileJButtonActionPerformed {
    my ($self, $evt) = @_;
    return $self->SUPER::newProfileJButtonActionPerformed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::newProfileJButtonActionPerformed');
        $self->{newProfileJDialog}->setVisible(1);
}

use java::lang::Object ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::input::automation::module::generic::configuration::profile::GenericProfile ();
use org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType ();
use org::allbinary::input::automation::module::generic::configuration::profile::GenericProfiles ();
# lazy: use org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActions ();
# lazy: use org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionsJPanel ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# use java::awt::Dimension ();
# use java::awt::GridLayout ();
# use java::awt::Insets ();
# use java::awt::event::ActionEvent ();
# use java::awt::event::ActionListener ();
# use javax::swing::BorderFactory ();
# use javax::swing::ButtonGroup ();
# use javax::swing::GroupLayout ();
# use javax::swing::JButton ();
# use javax::swing::JCheckBox ();
# use javax::swing::JDialog ();
# use javax::swing::JLabel ();
# use javax::swing::JList ();
# use javax::swing::JPanel ();
# use javax::swing::JRadioButton ();
# use javax::swing::JScrollPane ();
# use javax::swing::JTabbedPane ();
# use javax::swing::JTextField ();
# use javax::swing::LayoutStyle ();
# use javax::swing::event::ListSelectionEvent ();
# use javax::swing::event::ListSelectionListener ();
use org::allbinary::input::automation::module::generic::configuration::GenericModuleConfigurationInterface ();

1;

