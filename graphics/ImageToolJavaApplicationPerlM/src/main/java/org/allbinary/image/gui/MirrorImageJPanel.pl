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

package org::allbinary::image::gui::MirrorImageJPanel;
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
    $self->{buttonGroup} = undef unless exists $self->{buttonGroup};
    $self->{generateJButton} = undef unless exists $self->{generateJButton};
    $self->{horizontalJCheckBox} = undef unless exists $self->{horizontalJCheckBox};
    $self->{jLabel2} = undef unless exists $self->{jLabel2};
    $self->{jLayeredPane1} = undef unless exists $self->{jLayeredPane1};
    $self->{jPanel1} = undef unless exists $self->{jPanel1};
    $self->{jPanel2} = undef unless exists $self->{jPanel2};
    $self->{jPanel3} = undef unless exists $self->{jPanel3};
    $self->{renameJRadioButton} = undef unless exists $self->{renameJRadioButton};
    $self->{verticleJCheckBox} = undef unless exists $self->{verticleJCheckBox};
    $self->{writeOverOriginalJRadioButton} = undef unless exists $self->{writeOverOriginalJRadioButton};
}


sub new {
    my ($class, $imageProcessorInput) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        # super(...) made $self above
        $self->{logUtil}->putF("Starting", $self, $self->{commonStrings}->{CONSTRUCTOR});
        $self->initComponents();
        $self->{imageProcessorInput} = $imageProcessorInput;
    return $self;
}


sub process {
    my ($self) = @_;
    return $self->SUPER::process(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::process');
        do {
            package org::allbinary::image::gui::MirrorImageJPanel::AnonymousN66511 { our @ISA = ('java::lang::Thread', 'java::lang::Object');
            

            sub run {
                my ($self) = @_;
                my $logUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
                try {
                    my $imageProcessorInput = $self->{jouter}->getImageProcessorInput();
                    my $bufferedImageArray = $imageProcessorInput->getBufferedImageArray();
                    for (my $index = 0; $index < scalar(@{$bufferedImageArray}); $index++) {
                        $self->{jouter}->{result} = ($java::lang::Object::jloaded{'org::allbinary::media::image::MirrorImageUtil'} // java::lang::Object::jload('org::allbinary::media::image::MirrorImageUtil'))->getInstance()->getImage($bufferedImageArray->[$index], $self->{jouter}->{verticleJCheckBox}->isSelected(), $self->{jouter}->{horizontalJCheckBox}->isSelected());
                        my $file = $imageProcessorInput->getFiles()->[$index];
                        if ($self->{jouter}->{writeOverOriginalJRadioButton}->isSelected()) {
                        } elsif ($self->{jouter}->{renameJRadioButton}->isSelected()) {
                            my $filePath = $file->getAbsolutePath();
                            my $extensionIndex = index($filePath, $self->{jouter}->{imageStrings}->{PNG_EXTENSION});
                            $filePath = ((($extensionIndex) <= length($filePath) && ($extensionIndex) >= 0 ? substr($filePath, 0, ($extensionIndex)) : java::lang::Object::jsubstring($filePath, 0, ($extensionIndex))) // 'null') . "_mirror" . ($self->{jouter}->{imageStrings}->{PNG_EXTENSION} // 'null');
                            $logUtil->putF("Renamed File: " . ($filePath // 'null'), $self, $self->{jouter}->{commonStrings}->{RUN});
                            $file = 'java::io::File'->new($filePath);
                        }
                        my $isWritten = 'javax::imageio::ImageIO'->write($self->{jouter}->{result}, $self->{jouter}->{imageStrings}->{PNG}, $file);
                        $logUtil->putF("File: " . ($file // 'null') . " Wrote: " . ($isWritten ? "true" : "false"), $self, $self->{jouter}->{commonStrings}->{RUN});
                        $self->{jouter}->getParent()->repaint();
                    }
                } catch ($jexception) {
                    $jexception = java::lang::Throwable::jwrap($jexception);
                    if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
                    $logUtil->put($self->{jouter}->{commonStrings}->{EXCEPTION}, $self, $self->{jouter}->{commonStrings}->{RUN}, $e);
                    } else { die $jexception; }
        }
            }
            }
            my $anonymous = 'org::allbinary::image::gui::MirrorImageJPanel::AnonymousN66511'->can('new') ? 'org::allbinary::image::gui::MirrorImageJPanel::AnonymousN66511'->new() : bless({}, 'org::allbinary::image::gui::MirrorImageJPanel::AnonymousN66511'); $anonymous->{jouter} = $self; $anonymous
        }->start();
}


sub initComponents {
    my ($self) = @_;
    return $self->SUPER::initComponents(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::initComponents');
        $self->{jLayeredPane1} = 'javax::swing::JLayeredPane'->new();
        $self->{buttonGroup} = 'javax::swing::ButtonGroup'->new();
        $self->{jPanel1} = do {
            package org::allbinary::image::gui::MirrorImageJPanel::AnonymousN67732 { our @ISA = ('javax::swing::JPanel', 'java::lang::Object');
            

            sub paint {
                my ($self, $graphics) = @_;
                if (defined($self->{jouter}->{result})) {
                    $graphics->drawImage(do { my $jc = $self->{jouter}->{result}; $jc }, 0, 0, $self->{jouter}->{result}->getWidth(undef), $self->{jouter}->{result}->getHeight(undef), undef);
                }
            }
            }
            my $anonymous = 'org::allbinary::image::gui::MirrorImageJPanel::AnonymousN67732'->can('new') ? 'org::allbinary::image::gui::MirrorImageJPanel::AnonymousN67732'->new() : bless({}, 'org::allbinary::image::gui::MirrorImageJPanel::AnonymousN67732'); $anonymous->{jouter} = $self; $anonymous
        };
        $self->{jPanel2} = 'javax::swing::JPanel'->new();
        $self->{horizontalJCheckBox} = 'javax::swing::JCheckBox'->new();
        $self->{verticleJCheckBox} = 'javax::swing::JCheckBox'->new();
        $self->{generateJButton} = 'javax::swing::JButton'->new();
        $self->{renameJRadioButton} = 'javax::swing::JRadioButton'->new();
        $self->{writeOverOriginalJRadioButton} = 'javax::swing::JRadioButton'->new();
        $self->{jPanel3} = 'javax::swing::JPanel'->new();
        $self->{jLabel2} = 'javax::swing::JLabel'->new();
        my $jPanel1Layout = 'org::jdesktop::layout::GroupLayout'->new($self->{jPanel1});
        $self->{jPanel1}->setLayout($jPanel1Layout);
        $jPanel1Layout->setHorizontalGroup($jPanel1Layout->createParallelGroup(($org::jdesktop::layout::GroupLayout::LEADING // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'LEADING')))->add(0, 522, 32767));
        $jPanel1Layout->setVerticalGroup($jPanel1Layout->createParallelGroup(($org::jdesktop::layout::GroupLayout::LEADING // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'LEADING')))->add(0, 230, 32767));
        $self->{horizontalJCheckBox}->setSelected(1);
        $self->{horizontalJCheckBox}->setText("Horizontal");
        $self->{horizontalJCheckBox}->setEnabled(0);
        $self->{verticleJCheckBox}->setText("Verticle");
        $self->{verticleJCheckBox}->setEnabled(0);
        $self->{generateJButton}->setText("Generate");
        $self->{generateJButton}->addActionListener(do {
            package org::allbinary::image::gui::MirrorImageJPanel::AnonymousN68671 { our @ISA = ('java::awt::event::ActionListener', 'java::lang::Object');
            

            sub actionPerformed {
                my ($self, $evt) = @_;
                $self->{jouter}->generateJButtonActionPerformed($evt);
            }
            }
            my $anonymous = 'org::allbinary::image::gui::MirrorImageJPanel::AnonymousN68671'->can('new') ? 'org::allbinary::image::gui::MirrorImageJPanel::AnonymousN68671'->new() : bless({}, 'org::allbinary::image::gui::MirrorImageJPanel::AnonymousN68671'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->{renameJRadioButton}->setText("Save As filename_mirror");
        $self->{renameJRadioButton}->addActionListener(do {
            package org::allbinary::image::gui::MirrorImageJPanel::AnonymousN68810 { our @ISA = ('java::awt::event::ActionListener', 'java::lang::Object');
            

            sub actionPerformed {
                my ($self, $evt) = @_;
                $self->{jouter}->renameJRadioButtonActionPerformed($evt);
            }
            }
            my $anonymous = 'org::allbinary::image::gui::MirrorImageJPanel::AnonymousN68810'->can('new') ? 'org::allbinary::image::gui::MirrorImageJPanel::AnonymousN68810'->new() : bless({}, 'org::allbinary::image::gui::MirrorImageJPanel::AnonymousN68810'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->{writeOverOriginalJRadioButton}->setText("Write Over Original");
        my $jPanel2Layout = 'org::jdesktop::layout::GroupLayout'->new($self->{jPanel2});
        $self->{jPanel2}->setLayout($jPanel2Layout);
        $jPanel2Layout->setHorizontalGroup($jPanel2Layout->createParallelGroup(($org::jdesktop::layout::GroupLayout::LEADING // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'LEADING')))->add($jPanel2Layout->createSequentialGroup()->addContainerGap(($org::jdesktop::layout::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'DEFAULT_SIZE')), 32767)->add($self->{verticleJCheckBox})->addPreferredGap(($org::jdesktop::layout::LayoutStyle::UNRELATED // java::lang::Object::jstatic('org::jdesktop::layout::LayoutStyle', 'UNRELATED')))->add($self->{horizontalJCheckBox})->addPreferredGap(($org::jdesktop::layout::LayoutStyle::RELATED // java::lang::Object::jstatic('org::jdesktop::layout::LayoutStyle', 'RELATED')))->add($self->{writeOverOriginalJRadioButton})->addPreferredGap(($org::jdesktop::layout::LayoutStyle::UNRELATED // java::lang::Object::jstatic('org::jdesktop::layout::LayoutStyle', 'UNRELATED')))->add($self->{renameJRadioButton})->addPreferredGap(($org::jdesktop::layout::LayoutStyle::RELATED // java::lang::Object::jstatic('org::jdesktop::layout::LayoutStyle', 'RELATED')))->add($self->{generateJButton})->add(37, 37, 37)));
        $jPanel2Layout->setVerticalGroup($jPanel2Layout->createParallelGroup(($org::jdesktop::layout::GroupLayout::LEADING // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'LEADING')))->add($jPanel2Layout->createSequentialGroup()->add($jPanel2Layout->createParallelGroup(($org::jdesktop::layout::GroupLayout::BASELINE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'BASELINE')))->add($self->{horizontalJCheckBox})->add($self->{verticleJCheckBox})->add($self->{writeOverOriginalJRadioButton})->add($self->{renameJRadioButton})->add($self->{generateJButton}))->addContainerGap()));
        $self->{jLabel2}->setText("Results:");
        my $jPanel3Layout = 'org::jdesktop::layout::GroupLayout'->new($self->{jPanel3});
        $self->{jPanel3}->setLayout($jPanel3Layout);
        $jPanel3Layout->setHorizontalGroup($jPanel3Layout->createParallelGroup(($org::jdesktop::layout::GroupLayout::LEADING // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'LEADING')))->add($jPanel3Layout->createSequentialGroup()->add($self->{jLabel2})->addContainerGap(433, 32767)));
        $jPanel3Layout->setVerticalGroup($jPanel3Layout->createParallelGroup(($org::jdesktop::layout::GroupLayout::LEADING // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'LEADING')))->add($self->{jLabel2}));
        my $layout = 'org::jdesktop::layout::GroupLayout'->new($self);
        $self->setLayout($layout);
        $layout->setHorizontalGroup($layout->createParallelGroup(($org::jdesktop::layout::GroupLayout::LEADING // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'LEADING')))->add(($org::jdesktop::layout::GroupLayout::TRAILING // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'TRAILING')), $layout->createSequentialGroup()->addContainerGap()->add($self->{jPanel3}, ($org::jdesktop::layout::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'DEFAULT_SIZE')), ($org::jdesktop::layout::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'DEFAULT_SIZE')), 32767)->addContainerGap())->add($self->{jPanel1}, ($org::jdesktop::layout::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'DEFAULT_SIZE')), ($org::jdesktop::layout::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'DEFAULT_SIZE')), 32767)->add($layout->createSequentialGroup()->add($self->{jPanel2}, ($org::jdesktop::layout::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'DEFAULT_SIZE')), ($org::jdesktop::layout::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'DEFAULT_SIZE')), 32767)->addContainerGap(($org::jdesktop::layout::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'DEFAULT_SIZE')), 32767)));
        $layout->setVerticalGroup($layout->createParallelGroup(($org::jdesktop::layout::GroupLayout::LEADING // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'LEADING')))->add($layout->createSequentialGroup()->add($self->{jPanel2}, ($org::jdesktop::layout::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'PREFERRED_SIZE')), 25, ($org::jdesktop::layout::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'PREFERRED_SIZE')))->addPreferredGap(($org::jdesktop::layout::LayoutStyle::RELATED // java::lang::Object::jstatic('org::jdesktop::layout::LayoutStyle', 'RELATED')))->add($self->{jPanel3}, ($org::jdesktop::layout::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'PREFERRED_SIZE')), ($org::jdesktop::layout::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'DEFAULT_SIZE')), ($org::jdesktop::layout::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'PREFERRED_SIZE')))->addPreferredGap(($org::jdesktop::layout::LayoutStyle::RELATED // java::lang::Object::jstatic('org::jdesktop::layout::LayoutStyle', 'RELATED')))->add($self->{jPanel1}, ($org::jdesktop::layout::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'DEFAULT_SIZE')), ($org::jdesktop::layout::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'DEFAULT_SIZE')), 32767)));
}


sub generateJButtonActionPerformed {
    my ($self, $evt) = @_;
    return $self->SUPER::generateJButtonActionPerformed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::generateJButtonActionPerformed');
        $self->process();
}


sub renameJRadioButtonActionPerformed {
    my ($self, $evt) = @_;
    return $self->SUPER::renameJRadioButtonActionPerformed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::renameJRadioButtonActionPerformed');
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
# lazy: use org::allbinary::media::image::ImageProcessorInput ();
use org::allbinary::media::image::ImageProcessorInputCompositeInterface ();
# lazy: use org::allbinary::media::image::ImageStrings ();
# lazy: use org::allbinary::media::image::MirrorImageUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# use java::awt::event::ActionEvent ();
# use java::awt::event::ActionListener ();
# use javax::swing::ButtonGroup ();
# use javax::swing::JButton ();
# use javax::swing::JCheckBox ();
# use javax::swing::JLabel ();
# use javax::swing::JLayeredPane ();
# use javax::swing::JPanel ();
# use javax::swing::JRadioButton ();
use org::jdesktop::layout::GroupLayout ();
use org::jdesktop::layout::LayoutStyle ();
use java::lang::Thread ();

1;

