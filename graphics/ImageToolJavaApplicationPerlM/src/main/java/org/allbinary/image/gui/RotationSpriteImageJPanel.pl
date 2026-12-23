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

package org::allbinary::image::gui::RotationSpriteImageJPanel;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::media::image::ImageProcessorInputCompositeInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{imageStrings} = ($java::lang::Object::jloaded{'org::allbinary::media::image::ImageStrings'} // java::lang::Object::jload('org::allbinary::media::image::ImageStrings'))->getInstance();
    $self->{imageProcessorInput} = undef unless exists $self->{imageProcessorInput};
    $self->{result} = undef unless exists $self->{result};
    $self->{generateJButton} = undef unless exists $self->{generateJButton};
    $self->{jLabel1} = undef unless exists $self->{jLabel1};
    $self->{jLabel2} = undef unless exists $self->{jLabel2};
    $self->{jLabel3} = undef unless exists $self->{jLabel3};
    $self->{jPanel1} = undef unless exists $self->{jPanel1};
    $self->{jPanel2} = undef unless exists $self->{jPanel2};
    $self->{jPanel3} = undef unless exists $self->{jPanel3};
    $self->{totalAngleJComboBox} = undef unless exists $self->{totalAngleJComboBox};
    $self->{totalFramesJComboBox} = undef unless exists $self->{totalFramesJComboBox};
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
            package org::allbinary::image::gui::RotationSpriteImageJPanel::AnonymousN66519 { our @ISA = ('java::lang::Thread', 'java::lang::Object');
            

            sub run {
                my ($self) = @_;
                my $logUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
                try {
                    my $generatedBufferedImageArray = undef;
                    my $imageProcessorInput = $self->{jouter}->getImageProcessorInput();
                    my $bufferedImageArray = $imageProcessorInput->getBufferedImageArray();
                    for (my $index = 0; $index < scalar(@{$bufferedImageArray}); $index++) {
                        my $totalFrames = ("" . ($self->{jouter}->{totalFramesJComboBox}->getSelectedItem()));
                        my $totalAngle = ("" . ($self->{jouter}->{totalAngleJComboBox}->getSelectedItem()));
                        $generatedBufferedImageArray = ($java::lang::Object::jloaded{'org::allbinary::media::image::ImageJ2SERotationUtil'} // java::lang::Object::jload('org::allbinary::media::image::ImageJ2SERotationUtil'))->getInstance()->getRotatedImages($bufferedImageArray->[$index], $totalFrames, $totalAngle);
                        $self->{jouter}->{result} = ($java::lang::Object::jloaded{'org::allbinary::media::image::ImageJ2SERotationUtil'} // java::lang::Object::jload('org::allbinary::media::image::ImageJ2SERotationUtil'))->getInstance()->createSpriteImage($generatedBufferedImageArray);
                        $self->{jouter}->getParent()->repaint();
                        my $file = $imageProcessorInput->getFiles()->[$index];
                        if (!($self->{jouter}->{writeOverOriginalJCheckBox}->isSelected())) {
                            my $filePath = $file->getAbsolutePath();
                            my $extensionIndex = index($filePath, $self->{jouter}->{imageStrings}->{PNG_EXTENSION});
                            $filePath = java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append((($extensionIndex) <= length($filePath) && ($extensionIndex) >= 0 ? substr($filePath, 0, ($extensionIndex)) : java::lang::Object::jsubstring($filePath, 0, ($extensionIndex))))->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{UNDERSCORE})->append("sprite")->append($self->{jouter}->{imageStrings}->{PNG_EXTENSION}));
                            $logUtil->putF("New File Path: " . ($filePath // 'null'), $self, $self->{jouter}->{commonStrings}->{RUN});
                            $file = 'java::io::File'->new($filePath);
                        }
                        my $isWritten = 'javax::imageio::ImageIO'->write($self->{jouter}->{result}, $self->{jouter}->{imageStrings}->{PNG}, $file);
                        $logUtil->putF("File: " . ($file // 'null') . " Wrote: " . ($isWritten ? "true" : "false"), $self, $self->{jouter}->{commonStrings}->{RUN});
                    }
                } catch ($jexception) {
                    $jexception = java::lang::Throwable::jwrap($jexception);
                    if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
                    $logUtil->put($self->{jouter}->{commonStrings}->{EXCEPTION}, $self, $self->{jouter}->{commonStrings}->{RUN}, $e);
                    } else { die $jexception; }
        }
            }
            }
            my $anonymous = 'org::allbinary::image::gui::RotationSpriteImageJPanel::AnonymousN66519'->can('new') ? 'org::allbinary::image::gui::RotationSpriteImageJPanel::AnonymousN66519'->new() : bless({}, 'org::allbinary::image::gui::RotationSpriteImageJPanel::AnonymousN66519'); $anonymous->{jouter} = $self; $anonymous
        }->start();
}


sub initComponents {
    my ($self) = @_;
    return $self->SUPER::initComponents(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::initComponents');
        $self->{jPanel1} = do {
            package org::allbinary::image::gui::RotationSpriteImageJPanel::AnonymousN67932 { our @ISA = ('javax::swing::JPanel', 'java::lang::Object');
            

            sub paint {
                my ($self, $graphics) = @_;
                if (defined($self->{jouter}->{result})) {
                    $graphics->drawImage(do { my $jc = $self->{jouter}->{result}; $jc }, 0, 0, $self->{jouter}->{result}->getWidth(undef), $self->{jouter}->{result}->getHeight(undef), undef);
                }
            }
            }
            my $anonymous = 'org::allbinary::image::gui::RotationSpriteImageJPanel::AnonymousN67932'->can('new') ? 'org::allbinary::image::gui::RotationSpriteImageJPanel::AnonymousN67932'->new() : bless({}, 'org::allbinary::image::gui::RotationSpriteImageJPanel::AnonymousN67932'); $anonymous->{jouter} = $self; $anonymous
        };
        $self->{jPanel2} = 'javax::swing::JPanel'->new();
        $self->{totalFramesJComboBox} = 'javax::swing::JComboBox'->new();
        $self->{jLabel1} = 'javax::swing::JLabel'->new();
        $self->{generateJButton} = 'javax::swing::JButton'->new();
        $self->{totalAngleJComboBox} = 'javax::swing::JComboBox'->new();
        $self->{jLabel3} = 'javax::swing::JLabel'->new();
        $self->{writeOverOriginalJCheckBox} = 'javax::swing::JCheckBox'->new();
        $self->{jPanel3} = 'javax::swing::JPanel'->new();
        $self->{jLabel2} = 'javax::swing::JLabel'->new();
        my $jPanel1Layout = 'org::jdesktop::layout::GroupLayout'->new($self->{jPanel1});
        $self->{jPanel1}->setLayout($jPanel1Layout);
        $jPanel1Layout->setHorizontalGroup($jPanel1Layout->createParallelGroup(($org::jdesktop::layout::GroupLayout::LEADING // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'LEADING')))->add(0, 436, 32767));
        $jPanel1Layout->setVerticalGroup($jPanel1Layout->createParallelGroup(($org::jdesktop::layout::GroupLayout::LEADING // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'LEADING')))->add(0, 227, 32767));
        $self->{totalFramesJComboBox}->setModel('javax::swing::DefaultComboBoxModel'->new([($java::lang::Object::jloaded{'org::allbinary::string::CommonPhoneStrings'} // java::lang::Object::jload('org::allbinary::string::CommonPhoneStrings'))->getInstance()->{FOUR}, ($java::lang::Object::jloaded{'org::allbinary::string::CommonPhoneStrings'} // java::lang::Object::jload('org::allbinary::string::CommonPhoneStrings'))->getInstance()->{NINE}, "18", "20", "36"]));
        $self->{jLabel1}->setText("Total Frames:");
        $self->{generateJButton}->setText("Generate");
        $self->{generateJButton}->addActionListener(do {
            package org::allbinary::image::gui::RotationSpriteImageJPanel::AnonymousN68909 { our @ISA = ('java::awt::event::ActionListener', 'java::lang::Object');
            

            sub actionPerformed {
                my ($self, $evt) = @_;
                $self->{jouter}->generateJButtonActionPerformed($evt);
            }
            }
            my $anonymous = 'org::allbinary::image::gui::RotationSpriteImageJPanel::AnonymousN68909'->can('new') ? 'org::allbinary::image::gui::RotationSpriteImageJPanel::AnonymousN68909'->new() : bless({}, 'org::allbinary::image::gui::RotationSpriteImageJPanel::AnonymousN68909'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->{totalAngleJComboBox}->setModel('javax::swing::DefaultComboBoxModel'->new(["360", "90"]));
        $self->{totalAngleJComboBox}->addActionListener(do {
            package org::allbinary::image::gui::RotationSpriteImageJPanel::AnonymousN69092 { our @ISA = ('java::awt::event::ActionListener', 'java::lang::Object');
            

            sub actionPerformed {
                my ($self, $evt) = @_;
                $self->{jouter}->totalAngleJComboBoxActionPerformed($evt);
            }
            }
            my $anonymous = 'org::allbinary::image::gui::RotationSpriteImageJPanel::AnonymousN69092'->can('new') ? 'org::allbinary::image::gui::RotationSpriteImageJPanel::AnonymousN69092'->new() : bless({}, 'org::allbinary::image::gui::RotationSpriteImageJPanel::AnonymousN69092'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->{jLabel3}->setText("Total Angle:");
        $self->{writeOverOriginalJCheckBox}->setText("Write Over Original");
        my $jPanel2Layout = 'org::jdesktop::layout::GroupLayout'->new($self->{jPanel2});
        $self->{jPanel2}->setLayout($jPanel2Layout);
        $jPanel2Layout->setHorizontalGroup($jPanel2Layout->createParallelGroup(($org::jdesktop::layout::GroupLayout::LEADING // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'LEADING')))->add($jPanel2Layout->createSequentialGroup()->add(8, 8, 8)->add($self->{jLabel1})->addPreferredGap(($org::jdesktop::layout::LayoutStyle::RELATED // java::lang::Object::jstatic('org::jdesktop::layout::LayoutStyle', 'RELATED')))->add($self->{totalFramesJComboBox}, ($org::jdesktop::layout::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'PREFERRED_SIZE')), ($org::jdesktop::layout::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'DEFAULT_SIZE')), ($org::jdesktop::layout::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'PREFERRED_SIZE')))->addPreferredGap(($org::jdesktop::layout::LayoutStyle::RELATED // java::lang::Object::jstatic('org::jdesktop::layout::LayoutStyle', 'RELATED')))->add($self->{jLabel3})->addPreferredGap(($org::jdesktop::layout::LayoutStyle::RELATED // java::lang::Object::jstatic('org::jdesktop::layout::LayoutStyle', 'RELATED')))->add($self->{totalAngleJComboBox}, ($org::jdesktop::layout::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'PREFERRED_SIZE')), ($org::jdesktop::layout::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'DEFAULT_SIZE')), ($org::jdesktop::layout::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'PREFERRED_SIZE')))->addPreferredGap(($org::jdesktop::layout::LayoutStyle::RELATED // java::lang::Object::jstatic('org::jdesktop::layout::LayoutStyle', 'RELATED')))->add($self->{writeOverOriginalJCheckBox})->addPreferredGap(($org::jdesktop::layout::LayoutStyle::RELATED // java::lang::Object::jstatic('org::jdesktop::layout::LayoutStyle', 'RELATED')))->add($self->{generateJButton})->addContainerGap(($org::jdesktop::layout::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'DEFAULT_SIZE')), 32767)));
        $jPanel2Layout->setVerticalGroup($jPanel2Layout->createParallelGroup(($org::jdesktop::layout::GroupLayout::LEADING // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'LEADING')))->add($jPanel2Layout->createParallelGroup(($org::jdesktop::layout::GroupLayout::BASELINE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'BASELINE')))->add($self->{jLabel1})->add($self->{totalFramesJComboBox}, ($org::jdesktop::layout::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'PREFERRED_SIZE')), ($org::jdesktop::layout::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'DEFAULT_SIZE')), ($org::jdesktop::layout::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'PREFERRED_SIZE')))->add($self->{generateJButton})->add($self->{totalAngleJComboBox}, ($org::jdesktop::layout::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'PREFERRED_SIZE')), ($org::jdesktop::layout::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'DEFAULT_SIZE')), ($org::jdesktop::layout::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'PREFERRED_SIZE')))->add($self->{jLabel3})->add($self->{writeOverOriginalJCheckBox})));
        $self->{jLabel2}->setText("Results:");
        my $jPanel3Layout = 'org::jdesktop::layout::GroupLayout'->new($self->{jPanel3});
        $self->{jPanel3}->setLayout($jPanel3Layout);
        $jPanel3Layout->setHorizontalGroup($jPanel3Layout->createParallelGroup(($org::jdesktop::layout::GroupLayout::LEADING // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'LEADING')))->add($jPanel3Layout->createSequentialGroup()->add($self->{jLabel2})->addContainerGap(377, 32767)));
        $jPanel3Layout->setVerticalGroup($jPanel3Layout->createParallelGroup(($org::jdesktop::layout::GroupLayout::LEADING // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'LEADING')))->add($self->{jLabel2}));
        my $layout = 'org::jdesktop::layout::GroupLayout'->new($self);
        $self->setLayout($layout);
        $layout->setHorizontalGroup($layout->createParallelGroup(($org::jdesktop::layout::GroupLayout::LEADING // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'LEADING')))->add(($org::jdesktop::layout::GroupLayout::TRAILING // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'TRAILING')), $self->{jPanel2}, ($org::jdesktop::layout::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'DEFAULT_SIZE')), ($org::jdesktop::layout::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'DEFAULT_SIZE')), 32767)->add($layout->createSequentialGroup()->addContainerGap()->add($self->{jPanel3}, ($org::jdesktop::layout::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'DEFAULT_SIZE')), ($org::jdesktop::layout::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'DEFAULT_SIZE')), 32767)->addContainerGap())->add($self->{jPanel1}, ($org::jdesktop::layout::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'DEFAULT_SIZE')), ($org::jdesktop::layout::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'DEFAULT_SIZE')), 32767));
        $layout->setVerticalGroup($layout->createParallelGroup(($org::jdesktop::layout::GroupLayout::LEADING // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'LEADING')))->add($layout->createSequentialGroup()->add($self->{jPanel2}, ($org::jdesktop::layout::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'PREFERRED_SIZE')), ($org::jdesktop::layout::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'DEFAULT_SIZE')), ($org::jdesktop::layout::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'PREFERRED_SIZE')))->addPreferredGap(($org::jdesktop::layout::LayoutStyle::UNRELATED // java::lang::Object::jstatic('org::jdesktop::layout::LayoutStyle', 'UNRELATED')))->add($self->{jPanel3}, ($org::jdesktop::layout::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'PREFERRED_SIZE')), ($org::jdesktop::layout::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'DEFAULT_SIZE')), ($org::jdesktop::layout::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'PREFERRED_SIZE')))->addPreferredGap(($org::jdesktop::layout::LayoutStyle::RELATED // java::lang::Object::jstatic('org::jdesktop::layout::LayoutStyle', 'RELATED')))->add($self->{jPanel1}, ($org::jdesktop::layout::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'DEFAULT_SIZE')), ($org::jdesktop::layout::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'DEFAULT_SIZE')), 32767)));
}


sub generateJButtonActionPerformed {
    my ($self, $evt) = @_;
    return $self->SUPER::generateJButtonActionPerformed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::generateJButtonActionPerformed');
        $self->process();
}


sub totalAngleJComboBoxActionPerformed {
    my ($self, $evt) = @_;
    return $self->SUPER::totalAngleJComboBoxActionPerformed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::totalAngleJComboBoxActionPerformed');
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

use java::lang::Object ();
# use java::awt::Graphics ();
# use java::awt::image::BufferedImage ();
# use java::awt::image::RenderedImage ();
use java::io::File ();
# use javax::imageio::ImageIO ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::media::image::ImageJ2SERotationUtil ();
# lazy: use org::allbinary::media::image::ImageProcessorInput ();
use org::allbinary::media::image::ImageProcessorInputCompositeInterface ();
# lazy: use org::allbinary::media::image::ImageStrings ();
# lazy: use org::allbinary::string::CommonPhoneStrings ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::string::CommonStrings ();
# use java::awt::event::ActionEvent ();
# use java::awt::event::ActionListener ();
# use javax::swing::DefaultComboBoxModel ();
# use javax::swing::JButton ();
# use javax::swing::JCheckBox ();
# use javax::swing::JComboBox ();
# use javax::swing::JLabel ();
# use javax::swing::JPanel ();
use org::jdesktop::layout::GroupLayout ();
use org::jdesktop::layout::LayoutStyle ();
use java::lang::Thread ();

1;

