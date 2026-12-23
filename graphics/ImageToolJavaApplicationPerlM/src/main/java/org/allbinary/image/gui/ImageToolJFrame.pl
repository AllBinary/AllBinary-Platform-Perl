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

package org::allbinary::image::gui::ImageToolJFrame;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::gui::dialog::FileJDialogListenerInterface';

our $imageProcessorInputCompositeInterface = undef;

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{fileJDialog} = undef unless exists $self->{fileJDialog};
    $self->{imageProcessorInput} = undef unless exists $self->{imageProcessorInput};
    $self->{analysisActionJDialog} = undef unless exists $self->{analysisActionJDialog};
    $self->{analyzeJMenuItem} = undef unless exists $self->{analyzeJMenuItem};
    $self->{blueJLabel} = undef unless exists $self->{blueJLabel};
    $self->{colorRangeJLabel} = undef unless exists $self->{colorRangeJLabel};
    $self->{createStripImageJMenuItem} = undef unless exists $self->{createStripImageJMenuItem};
    $self->{fileJMenu} = undef unless exists $self->{fileJMenu};
    $self->{generateSpriteSplitterMenuItem} = undef unless exists $self->{generateSpriteSplitterMenuItem};
    $self->{generateRotationMenuItem} = undef unless exists $self->{generateRotationMenuItem};
    $self->{generateMirrorSpriteMenuItem} = undef unless exists $self->{generateMirrorSpriteMenuItem};
    $self->{generateRotationSpriteJMenuItem} = undef unless exists $self->{generateRotationSpriteJMenuItem};
    $self->{greenJLabel} = undef unless exists $self->{greenJLabel};
    $self->{jPanel1} = undef unless exists $self->{jPanel1};
    $self->{mainJMenuBar} = undef unless exists $self->{mainJMenuBar};
    $self->{maxBlueJTextField} = undef unless exists $self->{maxBlueJTextField};
    $self->{maxGreenJTextField} = undef unless exists $self->{maxGreenJTextField};
    $self->{maxJLabel} = undef unless exists $self->{maxJLabel};
    $self->{maxRedJTextField} = undef unless exists $self->{maxRedJTextField};
    $self->{minBlueJTextField} = undef unless exists $self->{minBlueJTextField};
    $self->{minGreenJTextField} = undef unless exists $self->{minGreenJTextField};
    $self->{minJLabel} = undef unless exists $self->{minJLabel};
    $self->{minRedJTextField} = undef unless exists $self->{minRedJTextField};
    $self->{mirrorJMenuItem} = undef unless exists $self->{mirrorJMenuItem};
    $self->{okJButton} = undef unless exists $self->{okJButton};
    $self->{openImageJMenuItem} = undef unless exists $self->{openImageJMenuItem};
    $self->{processingJMenu} = undef unless exists $self->{processingJMenu};
    $self->{redJLabel} = undef unless exists $self->{redJLabel};
    $self->{scaleImagesJMenuItem} = undef unless exists $self->{scaleImagesJMenuItem};
    $self->{canvasImagesJMenuItem} = undef unless exists $self->{canvasImagesJMenuItem};
    $self->{createIconImagesJMenuItem} = undef unless exists $self->{createIconImagesJMenuItem};
    $self->{titleJLabel} = undef unless exists $self->{titleJLabel};
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->initComponents();
        my $commonPhoneStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonPhoneStrings'} // java::lang::Object::jload('org::allbinary::string::CommonPhoneStrings'))->getInstance();
        $self->setSize(640, 480);
        $self->getMaxRedJTextField()->setText("255");
        $self->getMaxGreenJTextField()->setText("255");
        $self->getMaxBlueJTextField()->setText("255");
        $self->getMinRedJTextField()->setText($commonPhoneStrings->{ZERO});
        $self->getMinGreenJTextField()->setText($commonPhoneStrings->{ZERO});
        $self->getMinBlueJTextField()->setText($commonPhoneStrings->{ZERO});
        $self->{fileJDialog} = ($java::lang::Object::jloaded{'org::allbinary::gui::dialog::FileJDialog'} // java::lang::Object::jload('org::allbinary::gui::dialog::FileJDialog'))->new();
        $self->{fileJDialog}->addFinishedListener($self);
    return $self;
}


sub initComponents {
    my ($self) = @_;
    return $self->SUPER::initComponents(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::initComponents');
        $self->{analysisActionJDialog} = 'javax::swing::JDialog'->new();
        $self->{titleJLabel} = 'javax::swing::JLabel'->new();
        $self->{colorRangeJLabel} = 'javax::swing::JLabel'->new();
        $self->{redJLabel} = 'javax::swing::JLabel'->new();
        $self->{minJLabel} = 'javax::swing::JLabel'->new();
        $self->{maxJLabel} = 'javax::swing::JLabel'->new();
        $self->{greenJLabel} = 'javax::swing::JLabel'->new();
        $self->{blueJLabel} = 'javax::swing::JLabel'->new();
        $self->{minRedJTextField} = 'javax::swing::JTextField'->new();
        $self->{maxRedJTextField} = 'javax::swing::JTextField'->new();
        $self->{maxGreenJTextField} = 'javax::swing::JTextField'->new();
        $self->{minBlueJTextField} = 'javax::swing::JTextField'->new();
        $self->{maxBlueJTextField} = 'javax::swing::JTextField'->new();
        $self->{okJButton} = 'javax::swing::JButton'->new();
        $self->{minGreenJTextField} = 'javax::swing::JTextField'->new();
        $self->{jPanel1} = 'javax::swing::JPanel'->new();
        $self->{mainJMenuBar} = 'javax::swing::JMenuBar'->new();
        $self->{fileJMenu} = 'javax::swing::JMenu'->new();
        $self->{openImageJMenuItem} = 'javax::swing::JMenuItem'->new();
        $self->{processingJMenu} = 'javax::swing::JMenu'->new();
        $self->{analyzeJMenuItem} = 'javax::swing::JMenuItem'->new();
        $self->{generateSpriteSplitterMenuItem} = 'javax::swing::JMenuItem'->new();
        $self->{generateRotationMenuItem} = 'javax::swing::JMenuItem'->new();
        $self->{generateMirrorSpriteMenuItem} = 'javax::swing::JMenuItem'->new();
        $self->{generateRotationSpriteJMenuItem} = 'javax::swing::JMenuItem'->new();
        $self->{createStripImageJMenuItem} = 'javax::swing::JMenuItem'->new();
        $self->{mirrorJMenuItem} = 'javax::swing::JMenuItem'->new();
        $self->{scaleImagesJMenuItem} = 'javax::swing::JMenuItem'->new();
        $self->{canvasImagesJMenuItem} = 'javax::swing::JMenuItem'->new();
        $self->{createIconImagesJMenuItem} = 'javax::swing::JMenuItem'->new();
        $self->{analysisActionJDialog}->setMinimumSize('java::awt::Dimension'->new(350, 250));
        $self->{titleJLabel}->setText("              Color At Action Options            ");
        $self->{colorRangeJLabel}->setText("Color Range");
        $self->{redJLabel}->setText("Red:");
        $self->{minJLabel}->setText("Minimum");
        $self->{maxJLabel}->setText("Maximum");
        $self->{greenJLabel}->setText("Green:");
        $self->{blueJLabel}->setText("Blue:");
        $self->{okJButton}->setText("OK");
        $self->{okJButton}->addActionListener(do {
            package org::allbinary::image::gui::ImageToolJFrame::AnonymousN68271 { our @ISA = ('java::awt::event::ActionListener', 'java::lang::Object');
            

            sub actionPerformed {
                my ($self, $evt) = @_;
                $self->{jouter}->okJButtonActionPerformed($evt);
            }
            }
            my $anonymous = 'org::allbinary::image::gui::ImageToolJFrame::AnonymousN68271'->can('new') ? 'org::allbinary::image::gui::ImageToolJFrame::AnonymousN68271'->new() : bless({}, 'org::allbinary::image::gui::ImageToolJFrame::AnonymousN68271'); $anonymous->{jouter} = $self; $anonymous
        });
        my $analysisActionJDialogLayout = 'org::jdesktop::layout::GroupLayout'->new($self->{analysisActionJDialog}->getContentPane());
        $self->{analysisActionJDialog}->getContentPane()->setLayout($analysisActionJDialogLayout);
        $analysisActionJDialogLayout->setHorizontalGroup($analysisActionJDialogLayout->createParallelGroup(($org::jdesktop::layout::GroupLayout::LEADING // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'LEADING')))->add($analysisActionJDialogLayout->createSequentialGroup()->addContainerGap()->add($analysisActionJDialogLayout->createParallelGroup(($org::jdesktop::layout::GroupLayout::LEADING // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'LEADING')))->add($analysisActionJDialogLayout->createSequentialGroup()->add($analysisActionJDialogLayout->createParallelGroup(($org::jdesktop::layout::GroupLayout::LEADING // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'LEADING')))->add($self->{blueJLabel})->add($self->{greenJLabel})->add($self->{redJLabel})->add($self->{colorRangeJLabel}))->add(29, 29, 29)->add($analysisActionJDialogLayout->createParallelGroup(($org::jdesktop::layout::GroupLayout::LEADING // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'LEADING')))->add(($org::jdesktop::layout::GroupLayout::TRAILING // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'TRAILING')), $self->{minJLabel}, ($org::jdesktop::layout::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'DEFAULT_SIZE')), 58, 32767)->add($analysisActionJDialogLayout->createParallelGroup(($org::jdesktop::layout::GroupLayout::TRAILING // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'TRAILING')), 0)->add(($org::jdesktop::layout::GroupLayout::LEADING // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'LEADING')), $self->{minBlueJTextField})->add(($org::jdesktop::layout::GroupLayout::LEADING // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'LEADING')), $self->{minGreenJTextField})->add(($org::jdesktop::layout::GroupLayout::LEADING // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'LEADING')), $self->{minRedJTextField}, ($org::jdesktop::layout::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'DEFAULT_SIZE')), 42, 32767)->add(($org::jdesktop::layout::GroupLayout::LEADING // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'LEADING')), $self->{okJButton})))->addPreferredGap(($org::jdesktop::layout::LayoutStyle::RELATED // java::lang::Object::jstatic('org::jdesktop::layout::LayoutStyle', 'RELATED')))->add($analysisActionJDialogLayout->createParallelGroup(($org::jdesktop::layout::GroupLayout::TRAILING // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'TRAILING')))->add(($org::jdesktop::layout::GroupLayout::LEADING // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'LEADING')), $analysisActionJDialogLayout->createSequentialGroup()->add($analysisActionJDialogLayout->createParallelGroup(($org::jdesktop::layout::GroupLayout::TRAILING // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'TRAILING')), 0)->add(($org::jdesktop::layout::GroupLayout::LEADING // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'LEADING')), $self->{maxRedJTextField})->add(($org::jdesktop::layout::GroupLayout::LEADING // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'LEADING')), $analysisActionJDialogLayout->createSequentialGroup()->add(1, 1, 1)->add($analysisActionJDialogLayout->createParallelGroup(($org::jdesktop::layout::GroupLayout::LEADING // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'LEADING')))->add($self->{maxBlueJTextField})->add($self->{maxGreenJTextField}, ($org::jdesktop::layout::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'PREFERRED_SIZE')), 43, ($org::jdesktop::layout::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'PREFERRED_SIZE'))))))->addPreferredGap(($org::jdesktop::layout::LayoutStyle::RELATED // java::lang::Object::jstatic('org::jdesktop::layout::LayoutStyle', 'RELATED')), 17, 32767))->add(($org::jdesktop::layout::GroupLayout::LEADING // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'LEADING')), $self->{maxJLabel}, ($org::jdesktop::layout::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'DEFAULT_SIZE')), 61, 32767))->addContainerGap())->add(($org::jdesktop::layout::GroupLayout::TRAILING // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'TRAILING')), $analysisActionJDialogLayout->createSequentialGroup()->add($self->{titleJLabel})->add(25, 25, 25)))));
        $analysisActionJDialogLayout->setVerticalGroup($analysisActionJDialogLayout->createParallelGroup(($org::jdesktop::layout::GroupLayout::LEADING // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'LEADING')))->add($analysisActionJDialogLayout->createSequentialGroup()->add($self->{titleJLabel})->addPreferredGap(($org::jdesktop::layout::LayoutStyle::RELATED // java::lang::Object::jstatic('org::jdesktop::layout::LayoutStyle', 'RELATED')))->add($analysisActionJDialogLayout->createParallelGroup(($org::jdesktop::layout::GroupLayout::BASELINE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'BASELINE')))->add($self->{minJLabel})->add($self->{colorRangeJLabel})->add($self->{maxJLabel}))->addPreferredGap(($org::jdesktop::layout::LayoutStyle::RELATED // java::lang::Object::jstatic('org::jdesktop::layout::LayoutStyle', 'RELATED')))->add($analysisActionJDialogLayout->createParallelGroup(($org::jdesktop::layout::GroupLayout::TRAILING // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'TRAILING')))->add($self->{redJLabel})->add($analysisActionJDialogLayout->createParallelGroup(($org::jdesktop::layout::GroupLayout::BASELINE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'BASELINE')))->add($self->{minRedJTextField}, ($org::jdesktop::layout::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'PREFERRED_SIZE')), ($org::jdesktop::layout::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'DEFAULT_SIZE')), ($org::jdesktop::layout::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'PREFERRED_SIZE')))->add($self->{maxRedJTextField}, ($org::jdesktop::layout::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'PREFERRED_SIZE')), ($org::jdesktop::layout::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'DEFAULT_SIZE')), ($org::jdesktop::layout::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'PREFERRED_SIZE')))))->addPreferredGap(($org::jdesktop::layout::LayoutStyle::RELATED // java::lang::Object::jstatic('org::jdesktop::layout::LayoutStyle', 'RELATED')))->add($analysisActionJDialogLayout->createParallelGroup(($org::jdesktop::layout::GroupLayout::TRAILING // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'TRAILING')))->add($self->{greenJLabel})->add($analysisActionJDialogLayout->createParallelGroup(($org::jdesktop::layout::GroupLayout::BASELINE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'BASELINE')))->add($self->{minGreenJTextField}, ($org::jdesktop::layout::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'PREFERRED_SIZE')), ($org::jdesktop::layout::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'DEFAULT_SIZE')), ($org::jdesktop::layout::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'PREFERRED_SIZE')))->add($self->{maxGreenJTextField}, ($org::jdesktop::layout::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'PREFERRED_SIZE')), ($org::jdesktop::layout::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'DEFAULT_SIZE')), ($org::jdesktop::layout::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'PREFERRED_SIZE')))))->addPreferredGap(($org::jdesktop::layout::LayoutStyle::RELATED // java::lang::Object::jstatic('org::jdesktop::layout::LayoutStyle', 'RELATED')))->add($analysisActionJDialogLayout->createParallelGroup(($org::jdesktop::layout::GroupLayout::TRAILING // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'TRAILING')))->add($self->{blueJLabel})->add($analysisActionJDialogLayout->createParallelGroup(($org::jdesktop::layout::GroupLayout::BASELINE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'BASELINE')))->add($self->{minBlueJTextField}, ($org::jdesktop::layout::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'PREFERRED_SIZE')), ($org::jdesktop::layout::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'DEFAULT_SIZE')), ($org::jdesktop::layout::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'PREFERRED_SIZE')))->add($self->{maxBlueJTextField}, ($org::jdesktop::layout::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'PREFERRED_SIZE')), ($org::jdesktop::layout::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'DEFAULT_SIZE')), ($org::jdesktop::layout::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'PREFERRED_SIZE')))))->add(16, 16, 16)->add($self->{okJButton})->addContainerGap(($org::jdesktop::layout::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'DEFAULT_SIZE')), 32767)));
        $self->setDefaultCloseOperation(($javax::swing::WindowConstants::EXIT_ON_CLOSE // java::lang::Object::jstatic('javax::swing::WindowConstants', 'EXIT_ON_CLOSE')));
        $self->getContentPane()->setLayout('java::awt::GridLayout'->new(1, 0));
        $self->{jPanel1}->setLayout('java::awt::GridLayout'->new(1, 0));
        $self->getContentPane()->add($self->{jPanel1});
        $self->{fileJMenu}->setText("File");
        $self->{fileJMenu}->addActionListener(do {
            package org::allbinary::image::gui::ImageToolJFrame::AnonymousN71060 { our @ISA = ('java::awt::event::ActionListener', 'java::lang::Object');
            

            sub actionPerformed {
                my ($self, $evt) = @_;
                $self->{jouter}->fileJMenuActionPerformed($evt);
            }
            }
            my $anonymous = 'org::allbinary::image::gui::ImageToolJFrame::AnonymousN71060'->can('new') ? 'org::allbinary::image::gui::ImageToolJFrame::AnonymousN71060'->new() : bless({}, 'org::allbinary::image::gui::ImageToolJFrame::AnonymousN71060'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->{openImageJMenuItem}->setText("Open");
        $self->{openImageJMenuItem}->addActionListener(do {
            package org::allbinary::image::gui::ImageToolJFrame::AnonymousN71199 { our @ISA = ('java::awt::event::ActionListener', 'java::lang::Object');
            

            sub actionPerformed {
                my ($self, $evt) = @_;
                $self->{jouter}->openImageJMenuItemActionPerformed($evt);
            }
            }
            my $anonymous = 'org::allbinary::image::gui::ImageToolJFrame::AnonymousN71199'->can('new') ? 'org::allbinary::image::gui::ImageToolJFrame::AnonymousN71199'->new() : bless({}, 'org::allbinary::image::gui::ImageToolJFrame::AnonymousN71199'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->{fileJMenu}->add($self->{openImageJMenuItem});
        $self->{mainJMenuBar}->add($self->{fileJMenu});
        $self->{processingJMenu}->setText("Processing");
        $self->{processingJMenu}->addActionListener(do {
            package org::allbinary::image::gui::ImageToolJFrame::AnonymousN71412 { our @ISA = ('java::awt::event::ActionListener', 'java::lang::Object');
            

            sub actionPerformed {
                my ($self, $evt) = @_;
                $self->{jouter}->processingJMenuActionPerformed($evt);
            }
            }
            my $anonymous = 'org::allbinary::image::gui::ImageToolJFrame::AnonymousN71412'->can('new') ? 'org::allbinary::image::gui::ImageToolJFrame::AnonymousN71412'->new() : bless({}, 'org::allbinary::image::gui::ImageToolJFrame::AnonymousN71412'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->{analyzeJMenuItem}->setText("Image Analyze");
        $self->{analyzeJMenuItem}->addActionListener(do {
            package org::allbinary::image::gui::ImageToolJFrame::AnonymousN71551 { our @ISA = ('java::awt::event::ActionListener', 'java::lang::Object');
            

            sub actionPerformed {
                my ($self, $evt) = @_;
                $self->{jouter}->analyzeJMenuItemActionPerformed($evt);
            }
            }
            my $anonymous = 'org::allbinary::image::gui::ImageToolJFrame::AnonymousN71551'->can('new') ? 'org::allbinary::image::gui::ImageToolJFrame::AnonymousN71551'->new() : bless({}, 'org::allbinary::image::gui::ImageToolJFrame::AnonymousN71551'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->{processingJMenu}->add($self->{analyzeJMenuItem});
        $self->{generateMirrorSpriteMenuItem}->setText("Mirror Sprite Generator");
        $self->{generateMirrorSpriteMenuItem}->addActionListener(do {
            package org::allbinary::image::gui::ImageToolJFrame::AnonymousN71727 { our @ISA = ('java::awt::event::ActionListener', 'java::lang::Object');
            

            sub actionPerformed {
                my ($self, $evt) = @_;
                $self->{jouter}->generateMirrorSpriteMenuItemActionPerformed($evt);
            }
            }
            my $anonymous = 'org::allbinary::image::gui::ImageToolJFrame::AnonymousN71727'->can('new') ? 'org::allbinary::image::gui::ImageToolJFrame::AnonymousN71727'->new() : bless({}, 'org::allbinary::image::gui::ImageToolJFrame::AnonymousN71727'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->{processingJMenu}->add($self->{generateMirrorSpriteMenuItem});
        $self->{generateRotationSpriteJMenuItem}->setText("Rotation Sprite Generator");
        $self->{generateRotationSpriteJMenuItem}->addActionListener(do {
            package org::allbinary::image::gui::ImageToolJFrame::AnonymousN71903 { our @ISA = ('java::awt::event::ActionListener', 'java::lang::Object');
            

            sub actionPerformed {
                my ($self, $evt) = @_;
                $self->{jouter}->generateRotationSpriteJMenuItemActionPerformed($evt);
            }
            }
            my $anonymous = 'org::allbinary::image::gui::ImageToolJFrame::AnonymousN71903'->can('new') ? 'org::allbinary::image::gui::ImageToolJFrame::AnonymousN71903'->new() : bless({}, 'org::allbinary::image::gui::ImageToolJFrame::AnonymousN71903'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->{processingJMenu}->add($self->{generateRotationSpriteJMenuItem});
        $self->{generateSpriteSplitterMenuItem}->setText("Sprite Splitter Generator");
        $self->{generateSpriteSplitterMenuItem}->addActionListener(do {
            package org::allbinary::image::gui::ImageToolJFrame::AnonymousN72079 { our @ISA = ('java::awt::event::ActionListener', 'java::lang::Object');
            

            sub actionPerformed {
                my ($self, $evt) = @_;
                $self->{jouter}->generateSpriteSplitterMenuItemActionPerformed($evt);
            }
            }
            my $anonymous = 'org::allbinary::image::gui::ImageToolJFrame::AnonymousN72079'->can('new') ? 'org::allbinary::image::gui::ImageToolJFrame::AnonymousN72079'->new() : bless({}, 'org::allbinary::image::gui::ImageToolJFrame::AnonymousN72079'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->{processingJMenu}->add($self->{generateSpriteSplitterMenuItem});
        $self->{generateRotationMenuItem}->setText("Rotate Image Generator");
        $self->{generateRotationMenuItem}->addActionListener(do {
            package org::allbinary::image::gui::ImageToolJFrame::AnonymousN72255 { our @ISA = ('java::awt::event::ActionListener', 'java::lang::Object');
            

            sub actionPerformed {
                my ($self, $evt) = @_;
                $self->{jouter}->generateRotationMenuItemActionPerformed($evt);
            }
            }
            my $anonymous = 'org::allbinary::image::gui::ImageToolJFrame::AnonymousN72255'->can('new') ? 'org::allbinary::image::gui::ImageToolJFrame::AnonymousN72255'->new() : bless({}, 'org::allbinary::image::gui::ImageToolJFrame::AnonymousN72255'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->{processingJMenu}->add($self->{generateRotationMenuItem});
        $self->{createStripImageJMenuItem}->setText("Multi Image Unifier");
        $self->{createStripImageJMenuItem}->addActionListener(do {
            package org::allbinary::image::gui::ImageToolJFrame::AnonymousN72431 { our @ISA = ('java::awt::event::ActionListener', 'java::lang::Object');
            

            sub actionPerformed {
                my ($self, $evt) = @_;
                $self->{jouter}->createStripImageJMenuItemActionPerformed($evt);
            }
            }
            my $anonymous = 'org::allbinary::image::gui::ImageToolJFrame::AnonymousN72431'->can('new') ? 'org::allbinary::image::gui::ImageToolJFrame::AnonymousN72431'->new() : bless({}, 'org::allbinary::image::gui::ImageToolJFrame::AnonymousN72431'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->{processingJMenu}->add($self->{createStripImageJMenuItem});
        $self->{mirrorJMenuItem}->setText("Mirror Image(s)");
        $self->{mirrorJMenuItem}->addActionListener(do {
            package org::allbinary::image::gui::ImageToolJFrame::AnonymousN72607 { our @ISA = ('java::awt::event::ActionListener', 'java::lang::Object');
            

            sub actionPerformed {
                my ($self, $evt) = @_;
                $self->{jouter}->mirrorJMenuItemActionPerformed($evt);
            }
            }
            my $anonymous = 'org::allbinary::image::gui::ImageToolJFrame::AnonymousN72607'->can('new') ? 'org::allbinary::image::gui::ImageToolJFrame::AnonymousN72607'->new() : bless({}, 'org::allbinary::image::gui::ImageToolJFrame::AnonymousN72607'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->{processingJMenu}->add($self->{mirrorJMenuItem});
        $self->{scaleImagesJMenuItem}->setText("Scale Image(s)");
        $self->{scaleImagesJMenuItem}->addActionListener(do {
            package org::allbinary::image::gui::ImageToolJFrame::AnonymousN72783 { our @ISA = ('java::awt::event::ActionListener', 'java::lang::Object');
            

            sub actionPerformed {
                my ($self, $evt) = @_;
                $self->{jouter}->scaleImagesJMenuItemActionPerformed($evt);
            }
            }
            my $anonymous = 'org::allbinary::image::gui::ImageToolJFrame::AnonymousN72783'->can('new') ? 'org::allbinary::image::gui::ImageToolJFrame::AnonymousN72783'->new() : bless({}, 'org::allbinary::image::gui::ImageToolJFrame::AnonymousN72783'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->{processingJMenu}->add($self->{scaleImagesJMenuItem});
        $self->{canvasImagesJMenuItem}->setText("Canvas Image(s)");
        $self->{canvasImagesJMenuItem}->addActionListener(do {
            package org::allbinary::image::gui::ImageToolJFrame::AnonymousN72959 { our @ISA = ('java::awt::event::ActionListener', 'java::lang::Object');
            

            sub actionPerformed {
                my ($self, $evt) = @_;
                $self->{jouter}->canvasImagesJMenuItemActionPerformed($evt);
            }
            }
            my $anonymous = 'org::allbinary::image::gui::ImageToolJFrame::AnonymousN72959'->can('new') ? 'org::allbinary::image::gui::ImageToolJFrame::AnonymousN72959'->new() : bless({}, 'org::allbinary::image::gui::ImageToolJFrame::AnonymousN72959'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->{processingJMenu}->add($self->{canvasImagesJMenuItem});
        $self->{createIconImagesJMenuItem}->setText("Create Icon Image(s)");
        $self->{createIconImagesJMenuItem}->addActionListener(do {
            package org::allbinary::image::gui::ImageToolJFrame::AnonymousN73135 { our @ISA = ('java::awt::event::ActionListener', 'java::lang::Object');
            

            sub actionPerformed {
                my ($self, $evt) = @_;
                $self->{jouter}->createIconsJMenuItemActionPerformed($evt);
            }
            }
            my $anonymous = 'org::allbinary::image::gui::ImageToolJFrame::AnonymousN73135'->can('new') ? 'org::allbinary::image::gui::ImageToolJFrame::AnonymousN73135'->new() : bless({}, 'org::allbinary::image::gui::ImageToolJFrame::AnonymousN73135'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->{processingJMenu}->add($self->{createIconImagesJMenuItem});
        $self->{mainJMenuBar}->add($self->{processingJMenu});
        $self->setJMenuBar($self->{mainJMenuBar});
        $self->pack();
}


sub createStripImageJMenuItemActionPerformed {
    my ($self, $evt) = @_;
    return $self->SUPER::createStripImageJMenuItemActionPerformed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::createStripImageJMenuItemActionPerformed');
        try {
            my $imageUnifierJPanel = ($java::lang::Object::jloaded{'org::allbinary::image::gui::ImageUnifierJPanel'} // java::lang::Object::jload('org::allbinary::image::gui::ImageUnifierJPanel'))->new($self->{imageProcessorInput});
            $self->{jPanel1}->removeAll();
            $self->{jPanel1}->add($imageUnifierJPanel);
            $self->{jPanel1}->updateUI();
            $org::allbinary::image::gui::ImageToolJFrame::imageProcessorInputCompositeInterface = $imageUnifierJPanel;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "createStripImageJMenuItemActionPerformed", $e);
            } else { die $jexception; }}
}


sub okJButtonActionPerformed {
    my ($self, $evt) = @_;
    return $self->SUPER::okJButtonActionPerformed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::okJButtonActionPerformed');
        try {
            $self->{logUtil}->putF("Starting", $self, "okJButtonActionPerformed");
            my $imageAnalysisResultsArray = ($java::lang::Object::jloaded{'org::allbinary::media::image::analysis::ImageAnalysis'} // java::lang::Object::jload('org::allbinary::media::image::analysis::ImageAnalysis'))->getInstance()->process($self->{imageProcessorInput}->getBufferedImageArray(), $self->getColorRangeInterface());
            $self->{jPanel1}->removeAll();
            $self->{jPanel1}->add(($java::lang::Object::jloaded{'org::allbinary::image::gui::ImageAnalysisResultsJPanel'} // java::lang::Object::jload('org::allbinary::image::gui::ImageAnalysisResultsJPanel'))->new($imageAnalysisResultsArray));
            $self->{jPanel1}->updateUI();
            $self->{analysisActionJDialog}->setVisible(0);
            $org::allbinary::image::gui::ImageToolJFrame::imageProcessorInputCompositeInterface = undef;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "okJButtonActionPerformed", $e);
            } else { die $jexception; }}
}


sub processingJMenuActionPerformed {
    my ($self, $evt) = @_;
    return $self->SUPER::processingJMenuActionPerformed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::processingJMenuActionPerformed');
}


sub openImageJMenuItemActionPerformed {
    my ($self, $evt) = @_;
    return $self->SUPER::openImageJMenuItemActionPerformed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::openImageJMenuItemActionPerformed');
        try {
            $self->{logUtil}->putF("Starting", $self, "openImageJMenuItemActionPerformed");
            $self->{fileJDialog}->setVisible(1);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "openImageJMenuItemActionPerformed", $e);
            } else { die $jexception; }}
}


sub onFiles {
    my ($self, $files) = @_;
    return $self->SUPER::onFiles(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::onFiles');
        try {
            $self->{logUtil}->putF("Reading " . scalar(@{$files}) . " files.", $self, "onFiles");
            'java::util::Arrays'->sort(do { my $jc = $files; $jc }, do {
                package org::allbinary::image::gui::ImageToolJFrame::AnonymousN74550 { our @ISA = ('java::util::Comparator', 'java::lang::Object');
                

                sub compare {
                    my ($self, $file1, $file2) = @_;
                    my $fileNameIndexValue1 = $self->extractIndexNumberIfAnyFromFileName($file1->getName());
                    my $fileNameIndexValue2 = $self->extractIndexNumberIfAnyFromFileName($file2->getName());
                    return (((($fileNameIndexValue1 - $fileNameIndexValue2) & 4294967295) ^ 2147483648) - 2147483648);
                }
                

                sub extractIndexNumberIfAnyFromFileName {
                    my ($self, $name) = @_;
                    my $i = 0;
                    try {
                        my $start = rindex($name, "_") + 1;
                        my $end = rindex($name, ".");
                        my $number = (($start) >= 0 && ($end) <= length($name) && ($start) <= ($end) ? substr($name, ($start), ($end) - ($start)) : java::lang::Object::jsubstring($name, ($start), ($end)));
                        $i = java::lang::Object::jparse_int($number);
                    } catch ($jexception) {
                        $jexception = java::lang::Throwable::jwrap($jexception);
                        if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
                        $i = 0;
                        } else { die $jexception; }
            }
                    return $i;
                }
                }
                my $anonymous = 'org::allbinary::image::gui::ImageToolJFrame::AnonymousN74550'->can('new') ? 'org::allbinary::image::gui::ImageToolJFrame::AnonymousN74550'->new() : bless({}, 'org::allbinary::image::gui::ImageToolJFrame::AnonymousN74550'); $anonymous
            });
            my $bufferedImageArray = [(undef) x (scalar(@{$files}))];
            for (my $index = 0; $index < scalar(@{$files}); $index++) {
                $bufferedImageArray->[$index] = 'javax::imageio::ImageIO'->read($files->[$index]);
                if (!defined($bufferedImageArray->[$index])) {
                    die java::lang::Throwable::jnew('java::lang::Exception', "Unable to read file: " . ($files->[$index]->getPath() // 'null'));
                }
            }
            $self->{imageProcessorInput} = ($java::lang::Object::jloaded{'org::allbinary::media::image::ImageProcessorInput'} // java::lang::Object::jload('org::allbinary::media::image::ImageProcessorInput'))->new($files, $bufferedImageArray);
            $self->{fileJDialog}->setVisible(0);
            if (defined($org::allbinary::image::gui::ImageToolJFrame::imageProcessorInputCompositeInterface)) {
                $org::allbinary::image::gui::ImageToolJFrame::imageProcessorInputCompositeInterface->setImageProcessorInput($self->{imageProcessorInput});
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "onFiles", $e);
            } else { die $jexception; }}
}


sub fileJMenuActionPerformed {
    my ($self, $evt) = @_;
    return $self->SUPER::fileJMenuActionPerformed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::fileJMenuActionPerformed');
}


sub analyzeJMenuItemActionPerformed {
    my ($self, $evt) = @_;
    return $self->SUPER::analyzeJMenuItemActionPerformed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::analyzeJMenuItemActionPerformed');
        try {
            $self->{logUtil}->putF("Starting", $self, "analyzeJMenuItemActionPerformed");
            $self->{analysisActionJDialog}->setVisible(1);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "analyzeJMenuItemActionPerformed", $e);
            } else { die $jexception; }}
}


sub generateRotationSpriteJMenuItemActionPerformed {
    my ($self, $evt) = @_;
    return $self->SUPER::generateRotationSpriteJMenuItemActionPerformed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::generateRotationSpriteJMenuItemActionPerformed');
        try {
            $self->{logUtil}->putF("Starting", $self, "generateRotationSpriteJMenuItemActionPerformed");
            my $spriteImageJPanel = ($java::lang::Object::jloaded{'org::allbinary::image::gui::RotationSpriteImageJPanel'} // java::lang::Object::jload('org::allbinary::image::gui::RotationSpriteImageJPanel'))->new($self->{imageProcessorInput});
            $self->{jPanel1}->removeAll();
            $self->{jPanel1}->add($spriteImageJPanel);
            $self->{jPanel1}->updateUI();
            $org::allbinary::image::gui::ImageToolJFrame::imageProcessorInputCompositeInterface = $spriteImageJPanel;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "generateRotationSpriteJMenuItemActionPerformed", $e);
            } else { die $jexception; }}
}


sub generateSpriteSplitterMenuItemActionPerformed {
    my ($self, $evt) = @_;
    return $self->SUPER::generateSpriteSplitterMenuItemActionPerformed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::generateSpriteSplitterMenuItemActionPerformed');
        try {
            $self->{logUtil}->putF("Starting", $self, "generateRotationSpriteJMenuItemActionPerformed");
            my $imageJPanel = ($java::lang::Object::jloaded{'org::allbinary::image::gui::SpriteSplitterImageJPanel'} // java::lang::Object::jload('org::allbinary::image::gui::SpriteSplitterImageJPanel'))->new($self->{imageProcessorInput});
            $self->{jPanel1}->removeAll();
            $self->{jPanel1}->add($imageJPanel);
            $self->{jPanel1}->updateUI();
            $org::allbinary::image::gui::ImageToolJFrame::imageProcessorInputCompositeInterface = $imageJPanel;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "generateRotationMenuItemActionPerformed", $e);
            } else { die $jexception; }}
}


sub generateRotationMenuItemActionPerformed {
    my ($self, $evt) = @_;
    return $self->SUPER::generateRotationMenuItemActionPerformed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::generateRotationMenuItemActionPerformed');
        try {
            $self->{logUtil}->putF("Starting", $self, "generateRotationSpriteJMenuItemActionPerformed");
            my $rotationImageJPanel = ($java::lang::Object::jloaded{'org::allbinary::image::gui::RotationImageJPanel'} // java::lang::Object::jload('org::allbinary::image::gui::RotationImageJPanel'))->new($self->{imageProcessorInput});
            $self->{jPanel1}->removeAll();
            $self->{jPanel1}->add($rotationImageJPanel);
            $self->{jPanel1}->updateUI();
            $org::allbinary::image::gui::ImageToolJFrame::imageProcessorInputCompositeInterface = $rotationImageJPanel;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "generateRotationMenuItemActionPerformed", $e);
            } else { die $jexception; }}
}


sub scaleImagesJMenuItemActionPerformed {
    my ($self, $evt) = @_;
    return $self->SUPER::scaleImagesJMenuItemActionPerformed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::scaleImagesJMenuItemActionPerformed');
        try {
            $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, "scaleImagesJMenuItemActionPerformed");
            my $resizeImageJPanel = ($java::lang::Object::jloaded{'org::allbinary::image::gui::ResizeImageJPanel'} // java::lang::Object::jload('org::allbinary::image::gui::ResizeImageJPanel'))->new($self->{imageProcessorInput});
            $self->{jPanel1}->removeAll();
            $self->{jPanel1}->add($resizeImageJPanel);
            $self->{jPanel1}->updateUI();
            $org::allbinary::image::gui::ImageToolJFrame::imageProcessorInputCompositeInterface = $resizeImageJPanel;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "scaleImagesJMenuItemActionPerformed", $e);
            } else { die $jexception; }}
}


sub createIconsJMenuItemActionPerformed {
    my ($self, $evt) = @_;
    return $self->SUPER::createIconsJMenuItemActionPerformed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::createIconsJMenuItemActionPerformed');
        try {
            $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, "createIconsJMenuItemActionPerformed");
            my $createIconImagesJPanel = ($java::lang::Object::jloaded{'org::allbinary::image::gui::CreateIconImagesJPanel'} // java::lang::Object::jload('org::allbinary::image::gui::CreateIconImagesJPanel'))->new($self->{imageProcessorInput});
            $self->{jPanel1}->removeAll();
            $self->{jPanel1}->add($createIconImagesJPanel);
            $self->{jPanel1}->updateUI();
            $org::allbinary::image::gui::ImageToolJFrame::imageProcessorInputCompositeInterface = $createIconImagesJPanel;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "scaleImagesJMenuItemActionPerformed", $e);
            } else { die $jexception; }}
}


sub canvasImagesJMenuItemActionPerformed {
    my ($self, $evt) = @_;
    return $self->SUPER::canvasImagesJMenuItemActionPerformed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::canvasImagesJMenuItemActionPerformed');
        try {
            $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, "canvasImagesJMenuItemActionPerformed");
            my $resizeImageJPanel = ($java::lang::Object::jloaded{'org::allbinary::image::gui::CanvasImageJPanel'} // java::lang::Object::jload('org::allbinary::image::gui::CanvasImageJPanel'))->new($self->{imageProcessorInput});
            $self->{jPanel1}->removeAll();
            $self->{jPanel1}->add($resizeImageJPanel);
            $self->{jPanel1}->updateUI();
            $org::allbinary::image::gui::ImageToolJFrame::imageProcessorInputCompositeInterface = $resizeImageJPanel;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "scaleImagesJMenuItemActionPerformed", $e);
            } else { die $jexception; }}
}


sub generateMirrorSpriteMenuItemActionPerformed {
    my ($self, $evt) = @_;
    return $self->SUPER::generateMirrorSpriteMenuItemActionPerformed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::generateMirrorSpriteMenuItemActionPerformed');
        try {
            $self->{logUtil}->putF("Starting", $self, "generateMirrorSpriteJMenuItemActionPerformed");
            my $spriteImageJPanel = ($java::lang::Object::jloaded{'org::allbinary::image::gui::MirrorSpriteImageJPanel'} // java::lang::Object::jload('org::allbinary::image::gui::MirrorSpriteImageJPanel'))->new($self->{imageProcessorInput});
            $self->{jPanel1}->removeAll();
            $self->{jPanel1}->add($spriteImageJPanel);
            $self->{jPanel1}->updateUI();
            $org::allbinary::image::gui::ImageToolJFrame::imageProcessorInputCompositeInterface = $spriteImageJPanel;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "generateMirrorSpriteJMenuItemActionPerformed", $e);
            } else { die $jexception; }}
}


sub mirrorJMenuItemActionPerformed {
    my ($self, $evt) = @_;
    return $self->SUPER::mirrorJMenuItemActionPerformed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::mirrorJMenuItemActionPerformed');
        try {
            $self->{logUtil}->putF("Starting", $self, "generateMirrorJMenuItemActionPerformed");
            my $mirrorImageJPanel = ($java::lang::Object::jloaded{'org::allbinary::image::gui::MirrorImageJPanel'} // java::lang::Object::jload('org::allbinary::image::gui::MirrorImageJPanel'))->new($self->{imageProcessorInput});
            $self->{jPanel1}->removeAll();
            $self->{jPanel1}->add($mirrorImageJPanel);
            $self->{jPanel1}->updateUI();
            $org::allbinary::image::gui::ImageToolJFrame::imageProcessorInputCompositeInterface = $mirrorImageJPanel;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "generateMirrorJMenuItemActionPerformed", $e);
            } else { die $jexception; }}
}


sub getColorRangeInterface {
    my ($self) = @_;
    return $self->SUPER::getColorRangeInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getColorRangeInterface');
        my $colorRangeInterface = ($java::lang::Object::jloaded{'org::allbinary::media::image::analysis::ColorRange'} // java::lang::Object::jload('org::allbinary::media::image::analysis::ColorRange'))->new();
        $colorRangeInterface->setMinRed(int($self->getMinRedJTextField()->getText() // java::lang::Object::jnpe()));
        $colorRangeInterface->setMaxRed(int($self->getMaxRedJTextField()->getText() // java::lang::Object::jnpe()));
        $colorRangeInterface->setMinGreen(int($self->getMinGreenJTextField()->getText() // java::lang::Object::jnpe()));
        $colorRangeInterface->setMaxGreen(int($self->getMaxGreenJTextField()->getText() // java::lang::Object::jnpe()));
        $colorRangeInterface->setMinBlue(int($self->getMinBlueJTextField()->getText() // java::lang::Object::jnpe()));
        $colorRangeInterface->setMaxBlue(int($self->getMaxBlueJTextField()->getText() // java::lang::Object::jnpe()));
        return $colorRangeInterface;
}


sub getMaxBlueJTextField {
    my ($self) = @_;
    return $self->SUPER::getMaxBlueJTextField(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getMaxBlueJTextField');
        return $self->{maxBlueJTextField};
}


sub setMaxBlueJTextField {
    my ($self, $maxBlueJTextField) = @_;
    return $self->SUPER::setMaxBlueJTextField(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setMaxBlueJTextField');
        $self->{maxBlueJTextField} = $self->{maxBlueJTextField};
}


sub getMaxGreenJTextField {
    my ($self) = @_;
    return $self->SUPER::getMaxGreenJTextField(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getMaxGreenJTextField');
        return $self->{maxGreenJTextField};
}


sub setMaxGreenJTextField {
    my ($self, $maxGreenJTextField) = @_;
    return $self->SUPER::setMaxGreenJTextField(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setMaxGreenJTextField');
        $self->{maxGreenJTextField} = $self->{maxGreenJTextField};
}


sub getMaxRedJTextField {
    my ($self) = @_;
    return $self->SUPER::getMaxRedJTextField(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getMaxRedJTextField');
        return $self->{maxRedJTextField};
}


sub setMaxRedJTextField {
    my ($self, $maxRedJTextField) = @_;
    return $self->SUPER::setMaxRedJTextField(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setMaxRedJTextField');
        $self->{maxRedJTextField} = $self->{maxRedJTextField};
}


sub getMinBlueJTextField {
    my ($self) = @_;
    return $self->SUPER::getMinBlueJTextField(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getMinBlueJTextField');
        return $self->{minBlueJTextField};
}


sub setMinBlueJTextField {
    my ($self, $minBlueJTextField) = @_;
    return $self->SUPER::setMinBlueJTextField(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setMinBlueJTextField');
        $self->{minBlueJTextField} = $self->{minBlueJTextField};
}


sub getMinGreenJTextField {
    my ($self) = @_;
    return $self->SUPER::getMinGreenJTextField(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getMinGreenJTextField');
        return $self->{minGreenJTextField};
}


sub setMinGreenJTextField {
    my ($self, $minGreenJTextField) = @_;
    return $self->SUPER::setMinGreenJTextField(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setMinGreenJTextField');
        $self->{minGreenJTextField} = $self->{minGreenJTextField};
}


sub getMinRedJTextField {
    my ($self) = @_;
    return $self->SUPER::getMinRedJTextField(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getMinRedJTextField');
        return $self->{minRedJTextField};
}


sub setMinRedJTextField {
    my ($self, $minRedJTextField) = @_;
    return $self->SUPER::setMinRedJTextField(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setMinRedJTextField');
        $self->{minRedJTextField} = $self->{minRedJTextField};
}

use java::lang::Object ();
# use java::awt::image::BufferedImage ();
use java::io::File ();
# use java::util::Arrays ();
# use java::util::Comparator ();
# use javax::imageio::ImageIO ();
# lazy: use org::allbinary::gui::dialog::FileJDialog ();
use org::allbinary::gui::dialog::FileJDialogListenerInterface ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::media::image::ImageProcessorInput ();
# lazy: use org::allbinary::media::image::ImageProcessorInputCompositeInterface ();
# lazy: use org::allbinary::media::image::analysis::ColorRange ();
# lazy: use org::allbinary::media::image::analysis::ColorRangeInterface ();
# lazy: use org::allbinary::media::image::analysis::ImageAnalysis ();
# lazy: use org::allbinary::media::image::analysis::ImageAnalysisResults ();
# lazy: use org::allbinary::string::CommonPhoneStrings ();
# lazy: use org::allbinary::string::CommonStrings ();
# use java::awt::Dimension ();
# use java::awt::GridLayout ();
# use java::awt::event::ActionEvent ();
# use java::awt::event::ActionListener ();
# use javax::swing::JButton ();
# use javax::swing::JDialog ();
# use javax::swing::JFrame ();
# use javax::swing::JLabel ();
# use javax::swing::JMenu ();
# use javax::swing::JMenuBar ();
# use javax::swing::JMenuItem ();
# use javax::swing::JPanel ();
# use javax::swing::JTextField ();
# use javax::swing::WindowConstants ();
use org::jdesktop::layout::GroupLayout ();
use org::jdesktop::layout::LayoutStyle ();
# lazy: use org::allbinary::image::gui::ImageUnifierJPanel ();
# lazy: use org::allbinary::image::gui::ImageAnalysisResultsJPanel ();
# lazy: use org::allbinary::image::gui::RotationSpriteImageJPanel ();
# lazy: use org::allbinary::image::gui::SpriteSplitterImageJPanel ();
# lazy: use org::allbinary::image::gui::RotationImageJPanel ();
# lazy: use org::allbinary::image::gui::ResizeImageJPanel ();
# lazy: use org::allbinary::image::gui::CreateIconImagesJPanel ();
# lazy: use org::allbinary::image::gui::CanvasImageJPanel ();
# lazy: use org::allbinary::image::gui::MirrorSpriteImageJPanel ();
# lazy: use org::allbinary::image::gui::MirrorImageJPanel ();

1;

