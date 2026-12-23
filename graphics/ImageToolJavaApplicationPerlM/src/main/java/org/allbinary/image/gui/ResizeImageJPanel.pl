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

package org::allbinary::image::gui::ResizeImageJPanel;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::media::image::ImageProcessorInputCompositeInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{imageProcessorInput} = undef unless exists $self->{imageProcessorInput};
    $self->{aboveJButton} = undef unless exists $self->{aboveJButton};
    $self->{adjustFor16AboveJButton} = undef unless exists $self->{adjustFor16AboveJButton};
    $self->{adjustFor16BelowJButton} = undef unless exists $self->{adjustFor16BelowJButton};
    $self->{floatPercentJTextField} = undef unless exists $self->{floatPercentJTextField};
    $self->{jComboBox1} = undef unless exists $self->{jComboBox1};
    $self->{jLabel1} = undef unless exists $self->{jLabel1};
    $self->{jLabel2} = undef unless exists $self->{jLabel2};
    $self->{jLabel3} = undef unless exists $self->{jLabel3};
    $self->{jTextField1} = undef unless exists $self->{jTextField1};
    $self->{jTextField2} = undef unless exists $self->{jTextField2};
    $self->{updateJButton} = undef unless exists $self->{updateJButton};
}


sub new {
    my ($class, $imageProcessorInput) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        # super(...) made $self above
        $self->initComponents();
        $self->{imageProcessorInput} = $imageProcessorInput;
        my $numberStringArray = [(undef) x (101)];
        $numberStringArray->[0] = ("" . (-1));
        for (my $index = 1; $index < 100; $index++) {
            $numberStringArray->[$index] = ("" . ($index));
        }
        $self->{jComboBox1}->setModel('javax::swing::DefaultComboBoxModel'->new($numberStringArray));
        my $araster = $self->{imageProcessorInput}->getBufferedImageArray()->[0]->getAlphaRaster();
        if (!defined($araster)) {
            print("there is no Alpha channel!!!!!!!!!", "\n");
        } else {
            print("Alpha channel found !", "\n");
        }
    return $self;
}


sub process {
    my ($self) = @_;
    return $self->SUPER::process(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::process');
        do {
            package org::allbinary::image::gui::ResizeImageJPanel::AnonymousN66834 { our @ISA = ('java::lang::Thread', 'java::lang::Object');
            

            sub run {
                my ($self) = @_;
                my $logUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
                try {
                    my $imageUtil = ($java::lang::Object::jloaded{'org::allbinary::media::image::ImageUtil'} // java::lang::Object::jload('org::allbinary::media::image::ImageUtil'))->getInstance();
                    my $percent = ("" . ($self->{jouter}->{jComboBox1}->getSelectedItem()));
                    my $percentAsFloat = ($self->{jouter}->{floatPercentJTextField}->getText() + 0);
                    my $imageProcessorInput = $self->{jouter}->getImageProcessorInput();
                    my $files = $imageProcessorInput->getFiles();
                    my $generatedBufferedImageArray = undef;
                    if (int($percentAsFloat // java::lang::Object::jnpe()) != -1) {
                        $generatedBufferedImageArray = $imageUtil->createBufferedImage2($imageProcessorInput->getBufferedImageArray(), $percentAsFloat, 1);
                    } elsif (int($percent // java::lang::Object::jnpe()) != -1) {
                        $generatedBufferedImageArray = $imageUtil->createBufferedImageForResize($imageProcessorInput->getBufferedImageArray(), $percent, 1);
                    } else {
                        my $width = ("" . ($self->{jouter}->{jTextField1}->getText()));
                        my $height = ("" . ($self->{jouter}->{jTextField2}->getText()));
                        $generatedBufferedImageArray = $imageUtil->createBufferedImage3($imageProcessorInput->getBufferedImageArray(), $width, $height, 1);
                    }
                    my $araster = $generatedBufferedImageArray->[0]->getAlphaRaster();
                    if (!defined($araster)) {
                        print("No Alpha Channel In Result", "\n");
                    } else {
                        print("Found Alpha Channel In Result", "\n");
                    }
                    my $imagePersistanceUtil = ($java::lang::Object::jloaded{'org::allbinary::media::image::ImagePersistanceUtil'} // java::lang::Object::jload('org::allbinary::media::image::ImagePersistanceUtil'))->getInstance();
                    for (my $index = 0; $index < scalar(@{$generatedBufferedImageArray}); $index++) {
                        $imagePersistanceUtil->saveWithBatik(($java::lang::Object::jloaded{'org::allbinary::logic::io::file::FileWrapperUtil'} // java::lang::Object::jload('org::allbinary::logic::io::file::FileWrapperUtil'))->wrapFile($files->[$index]), $generatedBufferedImageArray->[$index]);
                    }
                    $self->{jouter}->getParent()->repaint();
                } catch ($jexception) {
                    $jexception = java::lang::Throwable::jwrap($jexception);
                    if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
                    $logUtil->put($self->{jouter}->{commonStrings}->{EXCEPTION}, $self, $self->{jouter}->{commonStrings}->{RUN}, $e);
                    } else { die $jexception; }
        }
            }
            }
            my $anonymous = 'org::allbinary::image::gui::ResizeImageJPanel::AnonymousN66834'->can('new') ? 'org::allbinary::image::gui::ResizeImageJPanel::AnonymousN66834'->new() : bless({}, 'org::allbinary::image::gui::ResizeImageJPanel::AnonymousN66834'); $anonymous->{jouter} = $self; $anonymous
        }->start();
}


sub update {
    my ($self) = @_;
    return $self->SUPER::update(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::update');
        do {
            package org::allbinary::image::gui::ResizeImageJPanel::AnonymousN68307 { our @ISA = ('java::lang::Thread', 'java::lang::Object');
            

            sub run {
                my ($self) = @_;
                my $logUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
                try {
                    my $imageProcessorInput = $self->{jouter}->getImageProcessorInput();
                    my $size = scalar(@{$imageProcessorInput->getBufferedImageArray()});
                    my $bufferedImageArray = $imageProcessorInput->getBufferedImageArray();
                    my $bufferedImage = undef;
                    for (my $index = 0; $index < $size; $index++) {
                        $bufferedImage = $bufferedImageArray->[0];
                        $self->{jouter}->{jTextField1}->setText(("" . ($bufferedImage->getWidth())));
                        $self->{jouter}->{jTextField2}->setText(("" . ($bufferedImage->getHeight())));
                    }
                    $self->{jouter}->getParent()->repaint();
                } catch ($jexception) {
                    $jexception = java::lang::Throwable::jwrap($jexception);
                    if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
                    $logUtil->put($self->{jouter}->{commonStrings}->{EXCEPTION}, $self, $self->{jouter}->{commonStrings}->{RUN}, $e);
                    } else { die $jexception; }
        }
            }
            }
            my $anonymous = 'org::allbinary::image::gui::ResizeImageJPanel::AnonymousN68307'->can('new') ? 'org::allbinary::image::gui::ResizeImageJPanel::AnonymousN68307'->new() : bless({}, 'org::allbinary::image::gui::ResizeImageJPanel::AnonymousN68307'); $anonymous->{jouter} = $self; $anonymous
        }->start();
}


sub updateFor16Above {
    my ($self) = @_;
    return $self->SUPER::updateFor16Above(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::updateFor16Above');
        do {
            package org::allbinary::image::gui::ResizeImageJPanel::AnonymousN69006 { our @ISA = ('java::lang::Thread', 'java::lang::Object');
            

            sub run {
                my ($self) = @_;
                my $logUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
                try {
                    my $imageProcessorInput = $self->{jouter}->getImageProcessorInput();
                    my $size = scalar(@{$imageProcessorInput->getBufferedImageArray()});
                    my $bufferedImageArray = $imageProcessorInput->getBufferedImageArray();
                    my $bufferedImage = undef;
                    for (my $index = 0; $index < $size; $index++) {
                        $bufferedImage = $bufferedImageArray->[0];
                        $self->{jouter}->{jTextField1}->setText(("" . ($bufferedImage->getWidth() / 16 * 16)));
                        $self->{jouter}->{jTextField2}->setText(("" . ($bufferedImage->getHeight() / 16 * 16)));
                    }
                    $self->{jouter}->getParent()->repaint();
                } catch ($jexception) {
                    $jexception = java::lang::Throwable::jwrap($jexception);
                    if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
                    $logUtil->put($self->{jouter}->{commonStrings}->{EXCEPTION}, $self, $self->{jouter}->{commonStrings}->{RUN}, $e);
                    } else { die $jexception; }
        }
            }
            }
            my $anonymous = 'org::allbinary::image::gui::ResizeImageJPanel::AnonymousN69006'->can('new') ? 'org::allbinary::image::gui::ResizeImageJPanel::AnonymousN69006'->new() : bless({}, 'org::allbinary::image::gui::ResizeImageJPanel::AnonymousN69006'); $anonymous->{jouter} = $self; $anonymous
        }->start();
}


sub updateFor16Below {
    my ($self) = @_;
    return $self->SUPER::updateFor16Below(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::updateFor16Below');
        do {
            package org::allbinary::image::gui::ResizeImageJPanel::AnonymousN69741 { our @ISA = ('java::lang::Thread', 'java::lang::Object');
            

            sub run {
                my ($self) = @_;
                my $logUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
                try {
                    my $imageProcessorInput = $self->{jouter}->getImageProcessorInput();
                    my $size = scalar(@{$imageProcessorInput->getBufferedImageArray()});
                    my $bufferedImageArray = $imageProcessorInput->getBufferedImageArray();
                    my $bufferedImage = undef;
                    for (my $index = 0; $index < $size; $index++) {
                        $bufferedImage = $bufferedImageArray->[0];
                        $self->{jouter}->{jTextField1}->setText(("" . ((($bufferedImage->getWidth() / 16) + 1) * 16)));
                        $self->{jouter}->{jTextField2}->setText(("" . ((($bufferedImage->getHeight() / 16) + 1) * 16)));
                    }
                    $self->{jouter}->getParent()->repaint();
                } catch ($jexception) {
                    $jexception = java::lang::Throwable::jwrap($jexception);
                    if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
                    $logUtil->put($self->{jouter}->{commonStrings}->{EXCEPTION}, $self, $self->{jouter}->{commonStrings}->{RUN}, $e);
                    } else { die $jexception; }
        }
            }
            }
            my $anonymous = 'org::allbinary::image::gui::ResizeImageJPanel::AnonymousN69741'->can('new') ? 'org::allbinary::image::gui::ResizeImageJPanel::AnonymousN69741'->new() : bless({}, 'org::allbinary::image::gui::ResizeImageJPanel::AnonymousN69741'); $anonymous->{jouter} = $self; $anonymous
        }->start();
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


sub initComponents {
    my ($self) = @_;
    return $self->SUPER::initComponents(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::initComponents');
        $self->{jLabel1} = 'javax::swing::JLabel'->new();
        $self->{jComboBox1} = 'javax::swing::JComboBox'->new();
        $self->{aboveJButton} = 'javax::swing::JButton'->new();
        $self->{jTextField1} = 'javax::swing::JTextField'->new();
        $self->{jLabel2} = 'javax::swing::JLabel'->new();
        $self->{jLabel3} = 'javax::swing::JLabel'->new();
        $self->{jTextField2} = 'javax::swing::JTextField'->new();
        $self->{updateJButton} = 'javax::swing::JButton'->new();
        $self->{floatPercentJTextField} = 'javax::swing::JTextField'->new();
        $self->{adjustFor16AboveJButton} = 'javax::swing::JButton'->new();
        $self->{adjustFor16BelowJButton} = 'javax::swing::JButton'->new();
        $self->{jLabel1}->setText("Percent:");
        $self->{jComboBox1}->setModel('javax::swing::DefaultComboBoxModel'->new(["Item 1", "Item 2", "Item 3", "Item 4"]));
        $self->{aboveJButton}->setText("Process");
        $self->{aboveJButton}->addActionListener(do {
            package org::allbinary::image::gui::ResizeImageJPanel::AnonymousN71139 { our @ISA = ('java::awt::event::ActionListener', 'java::lang::Object');
            

            sub actionPerformed {
                my ($self, $evt) = @_;
                $self->{jouter}->aboveJButtonActionPerformed($evt);
            }
            }
            my $anonymous = 'org::allbinary::image::gui::ResizeImageJPanel::AnonymousN71139'->can('new') ? 'org::allbinary::image::gui::ResizeImageJPanel::AnonymousN71139'->new() : bless({}, 'org::allbinary::image::gui::ResizeImageJPanel::AnonymousN71139'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->{jLabel2}->setText("Width:");
        $self->{jLabel3}->setText("Height:");
        $self->{updateJButton}->setText("Update");
        $self->{updateJButton}->addActionListener(do {
            package org::allbinary::image::gui::ResizeImageJPanel::AnonymousN71338 { our @ISA = ('java::awt::event::ActionListener', 'java::lang::Object');
            

            sub actionPerformed {
                my ($self, $evt) = @_;
                $self->{jouter}->updateJButtonActionPerformed($evt);
            }
            }
            my $anonymous = 'org::allbinary::image::gui::ResizeImageJPanel::AnonymousN71338'->can('new') ? 'org::allbinary::image::gui::ResizeImageJPanel::AnonymousN71338'->new() : bless({}, 'org::allbinary::image::gui::ResizeImageJPanel::AnonymousN71338'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->{floatPercentJTextField}->setText("-1.000000");
        $self->{floatPercentJTextField}->setMinimumSize('java::awt::Dimension'->new(120, 22));
        $self->{adjustFor16AboveJButton}->setText("Adjust for 16 Above");
        $self->{adjustFor16AboveJButton}->addActionListener(do {
            package org::allbinary::image::gui::ResizeImageJPanel::AnonymousN71556 { our @ISA = ('java::awt::event::ActionListener', 'java::lang::Object');
            

            sub actionPerformed {
                my ($self, $evt) = @_;
                $self->{jouter}->adjustFor16AboveJButtonActionPerformed($evt);
            }
            }
            my $anonymous = 'org::allbinary::image::gui::ResizeImageJPanel::AnonymousN71556'->can('new') ? 'org::allbinary::image::gui::ResizeImageJPanel::AnonymousN71556'->new() : bless({}, 'org::allbinary::image::gui::ResizeImageJPanel::AnonymousN71556'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->{adjustFor16BelowJButton}->setText("Adjust for 16 Below");
        $self->{adjustFor16BelowJButton}->addActionListener(do {
            package org::allbinary::image::gui::ResizeImageJPanel::AnonymousN71695 { our @ISA = ('java::awt::event::ActionListener', 'java::lang::Object');
            

            sub actionPerformed {
                my ($self, $evt) = @_;
                $self->{jouter}->adjustFor16BelowJButtonActionPerformed($evt);
            }
            }
            my $anonymous = 'org::allbinary::image::gui::ResizeImageJPanel::AnonymousN71695'->can('new') ? 'org::allbinary::image::gui::ResizeImageJPanel::AnonymousN71695'->new() : bless({}, 'org::allbinary::image::gui::ResizeImageJPanel::AnonymousN71695'); $anonymous->{jouter} = $self; $anonymous
        });
        my $layout = 'javax::swing::GroupLayout'->new($self);
        $self->setLayout($layout);
        $layout->setHorizontalGroup($layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGroup($layout->createSequentialGroup()->addContainerGap()->addGroup($layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addComponent($self->{jLabel1})->addComponent($self->{jLabel2})->addComponent($self->{jLabel3}))->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED})->addGroup($layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING}, 0)->addComponent($self->{jComboBox1}, 0, ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), 32767)->addComponent($self->{jTextField1})->addComponent($self->{jTextField2}))->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{UNRELATED})->addGroup($layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addComponent($self->{floatPercentJTextField}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')))->addComponent($self->{adjustFor16AboveJButton})->addComponent($self->{adjustFor16BelowJButton}))->addContainerGap(($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), 32767))->addGroup($layout->createSequentialGroup()->addComponent($self->{updateJButton})->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED})->addComponent($self->{aboveJButton})->addGap(0, 250, 32767)));
        $layout->setVerticalGroup($layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGroup($layout->createSequentialGroup()->addContainerGap()->addGroup($layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{BASELINE})->addComponent($self->{jLabel1})->addComponent($self->{jComboBox1}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')))->addComponent($self->{floatPercentJTextField}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE'))))->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED})->addGroup($layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{BASELINE})->addComponent($self->{jTextField1}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')))->addComponent($self->{jLabel2})->addComponent($self->{adjustFor16AboveJButton}))->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED})->addGroup($layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{BASELINE})->addComponent($self->{jLabel3})->addComponent($self->{jTextField2}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')))->addComponent($self->{adjustFor16BelowJButton}))->addGap(18, 18, 18)->addGroup($layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{BASELINE})->addComponent($self->{aboveJButton})->addComponent($self->{updateJButton}))->addContainerGap(175, 32767)));
}


sub aboveJButtonActionPerformed {
    my ($self, $evt) = @_;
    return $self->SUPER::aboveJButtonActionPerformed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::aboveJButtonActionPerformed');
        $self->process();
}


sub updateJButtonActionPerformed {
    my ($self, $evt) = @_;
    return $self->SUPER::updateJButtonActionPerformed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::updateJButtonActionPerformed');
        $self->update();
}


sub adjustFor16AboveJButtonActionPerformed {
    my ($self, $evt) = @_;
    return $self->SUPER::adjustFor16AboveJButtonActionPerformed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::adjustFor16AboveJButtonActionPerformed');
        $self->updateFor16Above();
}


sub adjustFor16BelowJButtonActionPerformed {
    my ($self, $evt) = @_;
    return $self->SUPER::adjustFor16BelowJButtonActionPerformed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::adjustFor16BelowJButtonActionPerformed');
        $self->updateFor16Below();
}

use java::lang::Object ();
# use java::awt::image::BufferedImage ();
# use java::awt::image::Raster ();
use java::io::File ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::io::file::FileWrapperUtil ();
# lazy: use org::allbinary::media::image::ImagePersistanceUtil ();
# lazy: use org::allbinary::media::image::ImageProcessorInput ();
use org::allbinary::media::image::ImageProcessorInputCompositeInterface ();
# lazy: use org::allbinary::media::image::ImageUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# use java::awt::Dimension ();
# use java::awt::event::ActionEvent ();
# use java::awt::event::ActionListener ();
# use javax::swing::DefaultComboBoxModel ();
# use javax::swing::GroupLayout ();
# use javax::swing::JButton ();
# use javax::swing::JComboBox ();
# use javax::swing::JLabel ();
# use javax::swing::JPanel ();
# use javax::swing::JTextField ();
# use javax::swing::LayoutStyle ();
use java::lang::System ();
use java::lang::Thread ();

1;

