# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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

package org::allbinary::image::gui::SpriteSplitterImageJPanel;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::media::image::ImageProcessedVisitor';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{commonSeps} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance();
    $self->{imageStrings} = ($java::lang::Object::jloaded{'org::allbinary::media::image::ImageStrings'} // java::lang::Object::jload('org::allbinary::media::image::ImageStrings'))->getInstance();
    $self->{imageProcessorInput} = undef unless exists $self->{imageProcessorInput};
    $self->{result} = undef unless exists $self->{result};
    $self->{generateJButton} = undef unless exists $self->{generateJButton};
    $self->{heightReductionTextField} = undef unless exists $self->{heightReductionTextField};
    $self->{increaseHeightTextField} = undef unless exists $self->{increaseHeightTextField};
    $self->{increaseWidthTextField} = undef unless exists $self->{increaseWidthTextField};
    $self->{jLabel1} = undef unless exists $self->{jLabel1};
    $self->{jLabel2} = undef unless exists $self->{jLabel2};
    $self->{jLabel3} = undef unless exists $self->{jLabel3};
    $self->{jLabel4} = undef unless exists $self->{jLabel4};
    $self->{jLabel5} = undef unless exists $self->{jLabel5};
    $self->{jLabel6} = undef unless exists $self->{jLabel6};
    $self->{jLabel7} = undef unless exists $self->{jLabel7};
    $self->{jLabel8} = undef unless exists $self->{jLabel8};
    $self->{jPanel1} = undef unless exists $self->{jPanel1};
    $self->{jPanel2} = undef unless exists $self->{jPanel2};
    $self->{spriteTypeJComboBox} = undef unless exists $self->{spriteTypeJComboBox};
    $self->{totalAnimationsJComboBox} = undef unless exists $self->{totalAnimationsJComboBox};
    $self->{totalFramesJComboBox} = undef unless exists $self->{totalFramesJComboBox};
    $self->{widthReductionTextField} = undef unless exists $self->{widthReductionTextField};
    $self->{writeOverOriginalJCheckBox} = undef unless exists $self->{writeOverOriginalJCheckBox};
}


sub new {
    my ($class, $imageProcessorInput) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        # super(...) made $self above
        $self->initComponents();
        $self->{imageProcessorInput} = $imageProcessorInput;
    return $self;
}


sub process {
    my ($self) = @_;
    return $self->SUPER::process(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::process');
        do {
            package org::allbinary::image::gui::SpriteSplitterImageJPanel::AnonymousN66637 { our @ISA = ('java::lang::Thread', 'java::lang::Object');
            

            sub run {
                my ($self) = @_;
                my $logUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
                try {
                    my $spriteSplitterUtil = ($java::lang::Object::jloaded{'org::allbinary::media::image::SpriteSplitterUtil'} // java::lang::Object::jload('org::allbinary::media::image::SpriteSplitterUtil'))->getInstance();
                    my $spriteType = $self->{jouter}->{spriteTypeJComboBox}->getSelectedItem();
                    my $totalFrames = ("" . ($self->{jouter}->{totalFramesJComboBox}->getSelectedItem()));
                    my $totalAnimations = ("" . ($self->{jouter}->{totalAnimationsJComboBox}->getSelectedItem()));
                    my $widthReduction = ("" . ($self->{jouter}->{widthReductionTextField}->getText()));
                    my $heightReduction = ("" . ($self->{jouter}->{heightReductionTextField}->getText()));
                    my $increaseWidth = ("" . ($self->{jouter}->{increaseWidthTextField}->getText()));
                    my $increaseHeight = ("" . ($self->{jouter}->{increaseHeightTextField}->getText()));
                    $spriteSplitterUtil->process($self->{jouter}->getImageProcessorInput(), $totalFrames, $totalAnimations, $widthReduction, $heightReduction, $increaseWidth, $increaseHeight, $spriteType, $self->{jouter});
                } catch ($jexception) {
                    $jexception = java::lang::Throwable::jwrap($jexception);
                    if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
                    $logUtil->put($self->{jouter}->{commonStrings}->{EXCEPTION}, $self, $self->{jouter}->{commonStrings}->{RUN}, $e);
                    } else { die $jexception; }
        }
            }
            }
            my $anonymous = 'org::allbinary::image::gui::SpriteSplitterImageJPanel::AnonymousN66637'->can('new') ? 'org::allbinary::image::gui::SpriteSplitterImageJPanel::AnonymousN66637'->new() : bless({}, 'org::allbinary::image::gui::SpriteSplitterImageJPanel::AnonymousN66637'); $anonymous->{jouter} = $self; $anonymous
        }->start();
}


sub initComponents {
    my ($self) = @_;
    return $self->SUPER::initComponents(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::initComponents');
        $self->{writeOverOriginalJCheckBox} = 'javax::swing::JCheckBox'->new();
        $self->{widthReductionTextField} = 'javax::swing::JTextField'->new();
        $self->{jLabel5} = 'javax::swing::JLabel'->new();
        $self->{jPanel1} = do {
            package org::allbinary::image::gui::SpriteSplitterImageJPanel::AnonymousN67613 { our @ISA = ('javax::swing::JPanel', 'java::lang::Object');
            

            sub paint {
                my ($self, $graphics) = @_;
                if (defined($self->{jouter}->{result})) {
                    $graphics->drawImage(do { my $jc = $self->{jouter}->{result}; $jc }, 0, 0, $self->{jouter}->{result}->getWidth(undef), $self->{jouter}->{result}->getHeight(undef), undef);
                }
            }
            }
            my $anonymous = 'org::allbinary::image::gui::SpriteSplitterImageJPanel::AnonymousN67613'->can('new') ? 'org::allbinary::image::gui::SpriteSplitterImageJPanel::AnonymousN67613'->new() : bless({}, 'org::allbinary::image::gui::SpriteSplitterImageJPanel::AnonymousN67613'); $anonymous->{jouter} = $self; $anonymous
        };
        $self->{jLabel4} = 'javax::swing::JLabel'->new();
        $self->{jLabel6} = 'javax::swing::JLabel'->new();
        $self->{heightReductionTextField} = 'javax::swing::JTextField'->new();
        $self->{generateJButton} = 'javax::swing::JButton'->new();
        $self->{jPanel2} = 'javax::swing::JPanel'->new();
        $self->{jLabel1} = 'javax::swing::JLabel'->new();
        $self->{totalFramesJComboBox} = 'javax::swing::JComboBox'->new();
        my $size = 70;
        my $animationStringArray2 = [(undef) x ((((($size - 1) & 4294967295) ^ 2147483648) - 2147483648))];
        for (my $index = 1; $index < $size; $index++) {
            $animationStringArray2->[$index - 1] = ("" . ($index));
        }
        $self->{totalFramesJComboBox}->setModel('javax::swing::DefaultComboBoxModel'->new($animationStringArray2));
        $self->{jLabel2} = 'javax::swing::JLabel'->new();
        $self->{totalAnimationsJComboBox} = 'javax::swing::JComboBox'->new();
        my $animationStringArray = [(undef) x ((((($size - 1) & 4294967295) ^ 2147483648) - 2147483648))];
        for (my $index = 1; $index < $size; $index++) {
            $animationStringArray->[$index - 1] = ("" . ($index));
        }
        $self->{totalAnimationsJComboBox}->setModel('javax::swing::DefaultComboBoxModel'->new($animationStringArray));
        $self->{jLabel3} = 'javax::swing::JLabel'->new();
        $self->{spriteTypeJComboBox} = 'javax::swing::JComboBox'->new();
        $self->{spriteTypeJComboBox}->setModel('javax::swing::DefaultComboBoxModel'->new([($java::lang::Object::jloaded{'org::allbinary::media::image::SpriteSplitterUtil'} // java::lang::Object::jload('org::allbinary::media::image::SpriteSplitterUtil'))->getInstance()->{DIRECTIONAL_ANIMATIONS}, ($java::lang::Object::jloaded{'org::allbinary::media::image::SpriteSplitterUtil'} // java::lang::Object::jload('org::allbinary::media::image::SpriteSplitterUtil'))->getInstance()->{HORIZONTAL_ANIMATIONS}, ($java::lang::Object::jloaded{'org::allbinary::media::image::SpriteSplitterUtil'} // java::lang::Object::jload('org::allbinary::media::image::SpriteSplitterUtil'))->getInstance()->{HORIZONTAL_SPRITE}]));
        $self->{jLabel7} = 'javax::swing::JLabel'->new();
        $self->{increaseWidthTextField} = 'javax::swing::JTextField'->new();
        $self->{jLabel8} = 'javax::swing::JLabel'->new();
        $self->{increaseHeightTextField} = 'javax::swing::JTextField'->new();
        $self->{writeOverOriginalJCheckBox}->setText("Write Over Original");
        $self->{writeOverOriginalJCheckBox}->addActionListener(do {
            package org::allbinary::image::gui::SpriteSplitterImageJPanel::AnonymousN69064 { our @ISA = ('java::awt::event::ActionListener', 'java::lang::Object');
            

            sub actionPerformed {
                my ($self, $evt) = @_;
                $self->{jouter}->writeOverOriginalJCheckBoxActionPerformed($evt);
            }
            }
            my $anonymous = 'org::allbinary::image::gui::SpriteSplitterImageJPanel::AnonymousN69064'->can('new') ? 'org::allbinary::image::gui::SpriteSplitterImageJPanel::AnonymousN69064'->new() : bless({}, 'org::allbinary::image::gui::SpriteSplitterImageJPanel::AnonymousN69064'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->{widthReductionTextField}->setText(($java::lang::Object::jloaded{'org::allbinary::string::CommonPhoneStrings'} // java::lang::Object::jload('org::allbinary::string::CommonPhoneStrings'))->getInstance()->{ZERO});
        $self->{widthReductionTextField}->addActionListener(do {
            package org::allbinary::image::gui::SpriteSplitterImageJPanel::AnonymousN69223 { our @ISA = ('java::awt::event::ActionListener', 'java::lang::Object');
            

            sub actionPerformed {
                my ($self, $evt) = @_;
                $self->{jouter}->widthReductionTextFieldActionPerformed($evt);
            }
            }
            my $anonymous = 'org::allbinary::image::gui::SpriteSplitterImageJPanel::AnonymousN69223'->can('new') ? 'org::allbinary::image::gui::SpriteSplitterImageJPanel::AnonymousN69223'->new() : bless({}, 'org::allbinary::image::gui::SpriteSplitterImageJPanel::AnonymousN69223'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->{jLabel5}->setText("Less Width:");
        $self->{jLabel4}->setText("Results:");
        my $jPanel1Layout = 'javax::swing::GroupLayout'->new($self->{jPanel1});
        $self->{jPanel1}->setLayout($jPanel1Layout);
        $jPanel1Layout->setHorizontalGroup($jPanel1Layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGroup($jPanel1Layout->createSequentialGroup()->addComponent($self->{jLabel4})->addGap(0, 0, 32767)));
        $jPanel1Layout->setVerticalGroup($jPanel1Layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGroup($jPanel1Layout->createSequentialGroup()->addComponent($self->{jLabel4})->addGap(0, 184, 32767)));
        $self->{jLabel6}->setText("Less Height:");
        $self->{heightReductionTextField}->setText(($java::lang::Object::jloaded{'org::allbinary::string::CommonPhoneStrings'} // java::lang::Object::jload('org::allbinary::string::CommonPhoneStrings'))->getInstance()->{ZERO});
        $self->{generateJButton}->setText("Generate");
        $self->{generateJButton}->addActionListener(do {
            package org::allbinary::image::gui::SpriteSplitterImageJPanel::AnonymousN69883 { our @ISA = ('java::awt::event::ActionListener', 'java::lang::Object');
            

            sub actionPerformed {
                my ($self, $evt) = @_;
                $self->{jouter}->generateJButtonActionPerformed($evt);
            }
            }
            my $anonymous = 'org::allbinary::image::gui::SpriteSplitterImageJPanel::AnonymousN69883'->can('new') ? 'org::allbinary::image::gui::SpriteSplitterImageJPanel::AnonymousN69883'->new() : bless({}, 'org::allbinary::image::gui::SpriteSplitterImageJPanel::AnonymousN69883'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->{jLabel1}->setText("Row Total:");
        $self->{totalFramesJComboBox}->setSelectedIndex(1);
        $self->{totalFramesJComboBox}->addActionListener(do {
            package org::allbinary::image::gui::SpriteSplitterImageJPanel::AnonymousN70052 { our @ISA = ('java::awt::event::ActionListener', 'java::lang::Object');
            

            sub actionPerformed {
                my ($self, $evt) = @_;
                $self->{jouter}->totalFramesJComboBoxActionPerformed($evt);
            }
            }
            my $anonymous = 'org::allbinary::image::gui::SpriteSplitterImageJPanel::AnonymousN70052'->can('new') ? 'org::allbinary::image::gui::SpriteSplitterImageJPanel::AnonymousN70052'->new() : bless({}, 'org::allbinary::image::gui::SpriteSplitterImageJPanel::AnonymousN70052'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->{jLabel2}->setText("Column Total :");
        $self->{totalAnimationsJComboBox}->setSelectedIndex(3);
        $self->{totalAnimationsJComboBox}->addActionListener(do {
            package org::allbinary::image::gui::SpriteSplitterImageJPanel::AnonymousN70221 { our @ISA = ('java::awt::event::ActionListener', 'java::lang::Object');
            

            sub actionPerformed {
                my ($self, $evt) = @_;
                $self->{jouter}->totalAnimationsJComboBoxActionPerformed($evt);
            }
            }
            my $anonymous = 'org::allbinary::image::gui::SpriteSplitterImageJPanel::AnonymousN70221'->can('new') ? 'org::allbinary::image::gui::SpriteSplitterImageJPanel::AnonymousN70221'->new() : bless({}, 'org::allbinary::image::gui::SpriteSplitterImageJPanel::AnonymousN70221'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->{jLabel3}->setText("Type:");
        $self->{spriteTypeJComboBox}->addActionListener(do {
            package org::allbinary::image::gui::SpriteSplitterImageJPanel::AnonymousN70360 { our @ISA = ('java::awt::event::ActionListener', 'java::lang::Object');
            

            sub actionPerformed {
                my ($self, $evt) = @_;
                $self->{jouter}->spriteTypeJComboBoxActionPerformed($evt);
            }
            }
            my $anonymous = 'org::allbinary::image::gui::SpriteSplitterImageJPanel::AnonymousN70360'->can('new') ? 'org::allbinary::image::gui::SpriteSplitterImageJPanel::AnonymousN70360'->new() : bless({}, 'org::allbinary::image::gui::SpriteSplitterImageJPanel::AnonymousN70360'); $anonymous->{jouter} = $self; $anonymous
        });
        my $jPanel2Layout = 'javax::swing::GroupLayout'->new($self->{jPanel2});
        $self->{jPanel2}->setLayout($jPanel2Layout);
        $jPanel2Layout->setHorizontalGroup($jPanel2Layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{TRAILING}, $jPanel2Layout->createSequentialGroup()->addContainerGap()->addComponent($self->{jLabel1})->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED})->addComponent($self->{totalFramesJComboBox}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), 48, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')))->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED})->addComponent($self->{jLabel2})->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED})->addComponent($self->{totalAnimationsJComboBox}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), 39, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')))->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED})->addComponent($self->{jLabel3})->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED})->addComponent($self->{spriteTypeJComboBox}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), 172, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')))->addContainerGap(($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), 32767)));
        $jPanel2Layout->setVerticalGroup($jPanel2Layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGroup($jPanel2Layout->createSequentialGroup()->addContainerGap(($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), 32767)->addGroup($jPanel2Layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{BASELINE})->addComponent($self->{jLabel1})->addComponent($self->{totalFramesJComboBox}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')))->addComponent($self->{jLabel2})->addComponent($self->{totalAnimationsJComboBox}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')))->addComponent($self->{jLabel3})->addComponent($self->{spriteTypeJComboBox}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE'))))));
        $self->{jLabel7}->setText("More Width:");
        $self->{increaseWidthTextField}->setText(($java::lang::Object::jloaded{'org::allbinary::string::CommonPhoneStrings'} // java::lang::Object::jload('org::allbinary::string::CommonPhoneStrings'))->getInstance()->{ZERO});
        $self->{increaseWidthTextField}->addActionListener(do {
            package org::allbinary::image::gui::SpriteSplitterImageJPanel::AnonymousN71649 { our @ISA = ('java::awt::event::ActionListener', 'java::lang::Object');
            

            sub actionPerformed {
                my ($self, $evt) = @_;
                $self->{jouter}->increaseWidthTextFieldActionPerformed($evt);
            }
            }
            my $anonymous = 'org::allbinary::image::gui::SpriteSplitterImageJPanel::AnonymousN71649'->can('new') ? 'org::allbinary::image::gui::SpriteSplitterImageJPanel::AnonymousN71649'->new() : bless({}, 'org::allbinary::image::gui::SpriteSplitterImageJPanel::AnonymousN71649'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->{jLabel8}->setText("More Height:");
        $self->{increaseHeightTextField}->setText(($java::lang::Object::jloaded{'org::allbinary::string::CommonPhoneStrings'} // java::lang::Object::jload('org::allbinary::string::CommonPhoneStrings'))->getInstance()->{ZERO});
        my $layout = 'javax::swing::GroupLayout'->new($self);
        $self->setLayout($layout);
        $layout->setHorizontalGroup($layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGroup($layout->createSequentialGroup()->addComponent($self->{jPanel2}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), 415, 32767)->addGap(78, 78, 78))->addGroup($layout->createSequentialGroup()->addContainerGap()->addGroup($layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addComponent($self->{jPanel1}, ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), 32767)->addGroup($layout->createSequentialGroup()->addGroup($layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGroup($layout->createSequentialGroup()->addComponent($self->{writeOverOriginalJCheckBox})->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED})->addComponent($self->{generateJButton}))->addGroup($layout->createSequentialGroup()->addComponent($self->{jLabel5})->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED})->addComponent($self->{widthReductionTextField}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), 41, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')))->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED})->addComponent($self->{jLabel6})->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED})->addComponent($self->{heightReductionTextField}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), 46, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')))->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED})->addComponent($self->{jLabel7})->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED})->addComponent($self->{increaseWidthTextField}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), 41, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')))->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED})->addComponent($self->{jLabel8})->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED})->addComponent($self->{increaseHeightTextField}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), 46, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')))))->addGap(0, 0, 32767)))->addContainerGap()));
        $layout->setVerticalGroup($layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGroup($layout->createSequentialGroup()->addComponent($self->{jPanel2}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')))->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED})->addGroup($layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGroup($layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{BASELINE})->addComponent($self->{jLabel7})->addComponent($self->{increaseWidthTextField}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), 22, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')))->addComponent($self->{jLabel8})->addComponent($self->{increaseHeightTextField}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE'))))->addGroup($layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{BASELINE})->addComponent($self->{jLabel5})->addComponent($self->{widthReductionTextField}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), 22, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')))->addComponent($self->{jLabel6})->addComponent($self->{heightReductionTextField}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')))))->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED})->addGroup($layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{BASELINE})->addComponent($self->{writeOverOriginalJCheckBox})->addComponent($self->{generateJButton}))->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED})->addComponent($self->{jPanel1}, ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), 32767)));
}


sub writeOverOriginalJCheckBoxActionPerformed {
    my ($self, $evt) = @_;
    return $self->SUPER::writeOverOriginalJCheckBoxActionPerformed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::writeOverOriginalJCheckBoxActionPerformed');
}


sub generateJButtonActionPerformed {
    my ($self, $evt) = @_;
    return $self->SUPER::generateJButtonActionPerformed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::generateJButtonActionPerformed');
        $self->process();
}


sub spriteTypeJComboBoxActionPerformed {
    my ($self, $evt) = @_;
    return $self->SUPER::spriteTypeJComboBoxActionPerformed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::spriteTypeJComboBoxActionPerformed');
        my $spriteSplitterUtil = ($java::lang::Object::jloaded{'org::allbinary::media::image::SpriteSplitterUtil'} // java::lang::Object::jload('org::allbinary::media::image::SpriteSplitterUtil'))->getInstance();
        $self->{jLabel1}->setText($spriteSplitterUtil->{ANIMATIONS_LABELS}->[$self->{spriteTypeJComboBox}->getSelectedIndex()]);
        $self->{jLabel2}->setText($spriteSplitterUtil->{ANIMATIONS_LABELS}->[$self->{spriteTypeJComboBox}->getSelectedIndex() + 1]);
}


sub totalAnimationsJComboBoxActionPerformed {
    my ($self, $evt) = @_;
    return $self->SUPER::totalAnimationsJComboBoxActionPerformed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::totalAnimationsJComboBoxActionPerformed');
}


sub totalFramesJComboBoxActionPerformed {
    my ($self, $evt) = @_;
    return $self->SUPER::totalFramesJComboBoxActionPerformed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::totalFramesJComboBoxActionPerformed');
}


sub widthReductionTextFieldActionPerformed {
    my ($self, $evt) = @_;
    return $self->SUPER::widthReductionTextFieldActionPerformed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::widthReductionTextFieldActionPerformed');
}


sub increaseWidthTextFieldActionPerformed {
    my ($self, $evt) = @_;
    return $self->SUPER::increaseWidthTextFieldActionPerformed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::increaseWidthTextFieldActionPerformed');
}


sub getImageProcessorInput {
    my ($self) = @_;
    return $self->SUPER::getImageProcessorInput(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getImageProcessorInput');
        return $self->{imageProcessorInput};
}


sub setImageProcessorInput {
    my ($self, $imageProcessorInput) = @_;
    return $self->SUPER::setImageProcessorInput(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::media::image::ImageProcessorInput'))) && __PACKAGE__->can('SUPER::setImageProcessorInput');
        $self->{imageProcessorInput} = $imageProcessorInput;
}


# throws IOException
sub visit {
    my ($self, $generatedBufferedImage, $name, $index) = @_;
    return $self->SUPER::visit(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::visit');
        $self->{logUtil}->putF($self->{commonStrings}->{VISIT}, $self, $self->{commonStrings}->{VISIT});
        $self->{result} = $generatedBufferedImage;
        $self->getParent()->repaint();
        my $file = $self->{imageProcessorInput}->getFiles()->[$index];
        if (!($self->{writeOverOriginalJCheckBox}->isSelected())) {
            my $filePath = $file->getAbsolutePath();
            my $extensionIndex = index($filePath, $self->{imageStrings}->{PNG_EXTENSION});
            $filePath = java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append((($extensionIndex) <= length($filePath) && ($extensionIndex) >= 0 ? substr($filePath, 0, ($extensionIndex)) : java::lang::Object::jsubstring($filePath, 0, ($extensionIndex))))->append($self->{commonSeps}->{UNDERSCORE})->append($name)->append($self->{imageStrings}->{PNG_EXTENSION}));
            $file = 'java::io::File'->new($filePath);
        }
        my $isWritten = 'javax::imageio::ImageIO'->write($self->{result}, $self->{imageStrings}->{PNG}, $file);
        $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append("File: ")->append(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->toString($file))->append(" Wrote: ")->appendboolean($isWritten)), $self, $self->{commonStrings}->{RUN});
}

use java::lang::Object ();
# use java::awt::Graphics ();
# use java::awt::image::BufferedImage ();
# use java::awt::image::RenderedImage ();
use java::io::File ();
# use java::io::IOException ();
# use javax::imageio::ImageIO ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
use org::allbinary::media::image::ImageProcessedVisitor ();
# lazy: use org::allbinary::media::image::ImageProcessorInput ();
# lazy: use org::allbinary::media::image::ImageStrings ();
# lazy: use org::allbinary::media::image::SpriteSplitterUtil ();
# lazy: use org::allbinary::string::CommonPhoneStrings ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::string::CommonStrings ();
# use java::awt::event::ActionEvent ();
# use java::awt::event::ActionListener ();
# use javax::swing::DefaultComboBoxModel ();
# use javax::swing::GroupLayout ();
# use javax::swing::JButton ();
# use javax::swing::JCheckBox ();
# use javax::swing::JComboBox ();
# use javax::swing::JLabel ();
# use javax::swing::JPanel ();
# use javax::swing::JTextField ();
# use javax::swing::LayoutStyle ();
use java::lang::Thread ();

1;

