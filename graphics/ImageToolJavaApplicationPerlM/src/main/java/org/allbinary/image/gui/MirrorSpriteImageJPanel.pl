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

package org::allbinary::image::gui::MirrorSpriteImageJPanel;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::media::image::ImageProcessorInputCompositeInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = 'org::allbinary::logic::communication::log::LogUtil'->getInstance();
    $self->{commonStrings} = 'org::allbinary::string::CommonStrings'->getInstance();
    $self->{imageStrings} = 'org::allbinary::media::image::ImageStrings'->getInstance();
    $self->{imageProcessorInput} = undef unless exists $self->{imageProcessorInput};
    $self->{result} = undef unless exists $self->{result};
    $self->{generateJButton} = undef unless exists $self->{generateJButton};
    $self->{horizontalJCheckBox} = undef unless exists $self->{horizontalJCheckBox};
    $self->{imageHeightIsFrameSizeJCheckBox} = undef unless exists $self->{imageHeightIsFrameSizeJCheckBox};
    $self->{jLabel2} = undef unless exists $self->{jLabel2};
    $self->{jLayeredPane1} = undef unless exists $self->{jLayeredPane1};
    $self->{jPanel1} = undef unless exists $self->{jPanel1};
    $self->{jPanel2} = undef unless exists $self->{jPanel2};
    $self->{jPanel3} = undef unless exists $self->{jPanel3};
    $self->{verticleJCheckBox} = undef unless exists $self->{verticleJCheckBox};
    $self->{writeOverOriginalJCheckBox} = undef unless exists $self->{writeOverOriginalJCheckBox};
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
            package org::allbinary::image::gui::MirrorSpriteImageJPanel::AnonymousN66451 { our @ISA = ('java::lang::Thread', 'java::lang::Object');
            

            sub run {
                my ($self) = @_;
                my $logUtil = 'org::allbinary::logic::communication::log::LogUtil'->getInstance();
                try {
                    my $generatedBufferedImageArray = undef;
                    my $imageProcessorInput = $self->{jouter}->getImageProcessorInput();
                    my $bufferedImageArray = $imageProcessorInput->getBufferedImageArray();
                    for (my $index = 0; $index < scalar(@{$bufferedImageArray}); $index++) {
                        $generatedBufferedImageArray = 'org::allbinary::media::image::MirrorImageUtil'->getInstance()->getImages($bufferedImageArray->[$index], $self->{jouter}->{verticleJCheckBox}->isSelected(), $self->{jouter}->{horizontalJCheckBox}->isSelected());
                        $self->{jouter}->{result} = 'org::allbinary::media::image::BufferedImageUtil2'->getInstance()->createSpriteImage($generatedBufferedImageArray);
                        $self->{jouter}->getParent()->repaint();
                        my $file = $imageProcessorInput->getFiles()->[$index];
                        if (!($self->{jouter}->{writeOverOriginalJCheckBox}->isSelected())) {
                            my $filePath = $file->getAbsolutePath();
                            my $extensionIndex = index($filePath, $self->{jouter}->{imageStrings}->{PNG_EXTENSION});
                            $filePath = substr($filePath, 0, ($extensionIndex) - (0)) . "_mirror" . $self->{jouter}->{imageStrings}->{PNG_EXTENSION};
                            $logUtil->putF("Renamed File: " . $filePath, $self, $self->{jouter}->{commonStrings}->{RUN});
                            $file = 'java::io::File'->new($filePath);
                        }
                        my $isWritten = 'javax::imageio::ImageIO'->write($self->{jouter}->{result}, $self->{jouter}->{imageStrings}->{PNG}, $file);
                        $logUtil->putF("File: " . $file . " Wrote: " . $isWritten, $self, $self->{jouter}->{commonStrings}->{RUN});
                    }
                } catch ($e) {
                    $logUtil->put($self->{jouter}->{commonStrings}->{EXCEPTION}, $self, $self->{jouter}->{commonStrings}->{RUN}, $e);
                }
            }
            }
            my $anonymous = 'org::allbinary::image::gui::MirrorSpriteImageJPanel::AnonymousN66451'->can('new') ? 'org::allbinary::image::gui::MirrorSpriteImageJPanel::AnonymousN66451'->new() : bless({}, 'org::allbinary::image::gui::MirrorSpriteImageJPanel::AnonymousN66451'); $anonymous->{jouter} = $self; $anonymous
        }->start();
}


sub initComponents {
    my ($self) = @_;
    return $self->SUPER::initComponents(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::initComponents');
        $self->{jLayeredPane1} = 'javax::swing::JLayeredPane'->new();
        $self->{jPanel1} = do {
            package org::allbinary::image::gui::MirrorSpriteImageJPanel::AnonymousN67690 { our @ISA = ('javax::swing::JPanel', 'java::lang::Object');
            

            sub paint {
                my ($self, $graphics) = @_;
                if (defined($self->{jouter}->{result})) {
                    $graphics->drawImage($self->{jouter}->{result}, 0, 0, $self->{jouter}->{result}->getWidth(undef), $self->{jouter}->{result}->getHeight(undef), undef);
                }
            }
            }
            my $anonymous = 'org::allbinary::image::gui::MirrorSpriteImageJPanel::AnonymousN67690'->can('new') ? 'org::allbinary::image::gui::MirrorSpriteImageJPanel::AnonymousN67690'->new() : bless({}, 'org::allbinary::image::gui::MirrorSpriteImageJPanel::AnonymousN67690'); $anonymous->{jouter} = $self; $anonymous
        };
        $self->{jPanel2} = 'javax::swing::JPanel'->new();
        $self->{imageHeightIsFrameSizeJCheckBox} = 'javax::swing::JCheckBox'->new();
        $self->{horizontalJCheckBox} = 'javax::swing::JCheckBox'->new();
        $self->{verticleJCheckBox} = 'javax::swing::JCheckBox'->new();
        $self->{writeOverOriginalJCheckBox} = 'javax::swing::JCheckBox'->new();
        $self->{generateJButton} = 'javax::swing::JButton'->new();
        $self->{jPanel3} = 'javax::swing::JPanel'->new();
        $self->{jLabel2} = 'javax::swing::JLabel'->new();
        my $jPanel1Layout = 'org::jdesktop::layout::GroupLayout'->new($self->{jPanel1});
        $self->{jPanel1}->setLayout($jPanel1Layout);
        $jPanel1Layout->setHorizontalGroup($jPanel1Layout->createParallelGroup((do { require org::jdesktop::layout::GroupLayout; java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'LEADING') }))->add(0, 507, 32767));
        $jPanel1Layout->setVerticalGroup($jPanel1Layout->createParallelGroup((do { require org::jdesktop::layout::GroupLayout; java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'LEADING') }))->add(0, 230, 32767));
        $self->{imageHeightIsFrameSizeJCheckBox}->setSelected(1);
        $self->{imageHeightIsFrameSizeJCheckBox}->setText("Image Height Is Frame Size");
        $self->{imageHeightIsFrameSizeJCheckBox}->setEnabled(0);
        $self->{imageHeightIsFrameSizeJCheckBox}->addActionListener(do {
            package org::allbinary::image::gui::MirrorSpriteImageJPanel::AnonymousN68635 { our @ISA = ('java::awt::event::ActionListener', 'java::lang::Object');
            

            sub actionPerformed {
                my ($self, $evt) = @_;
                $self->{jouter}->imageHeightIsFrameSizeJCheckBoxActionPerformed($evt);
            }
            }
            my $anonymous = 'org::allbinary::image::gui::MirrorSpriteImageJPanel::AnonymousN68635'->can('new') ? 'org::allbinary::image::gui::MirrorSpriteImageJPanel::AnonymousN68635'->new() : bless({}, 'org::allbinary::image::gui::MirrorSpriteImageJPanel::AnonymousN68635'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->{horizontalJCheckBox}->setSelected(1);
        $self->{horizontalJCheckBox}->setText("Horizontal");
        $self->{horizontalJCheckBox}->setEnabled(0);
        $self->{verticleJCheckBox}->setText("Verticle");
        $self->{verticleJCheckBox}->setEnabled(0);
        $self->{writeOverOriginalJCheckBox}->setText("Write Over Original");
        $self->{generateJButton}->setText("Generate");
        $self->{generateJButton}->addActionListener(do {
            package org::allbinary::image::gui::MirrorSpriteImageJPanel::AnonymousN68958 { our @ISA = ('java::awt::event::ActionListener', 'java::lang::Object');
            

            sub actionPerformed {
                my ($self, $evt) = @_;
                $self->{jouter}->generateJButtonActionPerformed($evt);
            }
            }
            my $anonymous = 'org::allbinary::image::gui::MirrorSpriteImageJPanel::AnonymousN68958'->can('new') ? 'org::allbinary::image::gui::MirrorSpriteImageJPanel::AnonymousN68958'->new() : bless({}, 'org::allbinary::image::gui::MirrorSpriteImageJPanel::AnonymousN68958'); $anonymous->{jouter} = $self; $anonymous
        });
        my $jPanel2Layout = 'org::jdesktop::layout::GroupLayout'->new($self->{jPanel2});
        $self->{jPanel2}->setLayout($jPanel2Layout);
        $jPanel2Layout->setHorizontalGroup($jPanel2Layout->createParallelGroup((do { require org::jdesktop::layout::GroupLayout; java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'LEADING') }))->add($jPanel2Layout->createSequentialGroup()->addContainerGap((do { require org::jdesktop::layout::GroupLayout; java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'DEFAULT_SIZE') }), 32767)->add($self->{verticleJCheckBox})->addPreferredGap((do { require org::jdesktop::layout::LayoutStyle; java::lang::Object::jstatic('org::jdesktop::layout::LayoutStyle', 'UNRELATED') }))->add($self->{horizontalJCheckBox})->addPreferredGap((do { require org::jdesktop::layout::LayoutStyle; java::lang::Object::jstatic('org::jdesktop::layout::LayoutStyle', 'RELATED') }))->add($self->{imageHeightIsFrameSizeJCheckBox})->addPreferredGap((do { require org::jdesktop::layout::LayoutStyle; java::lang::Object::jstatic('org::jdesktop::layout::LayoutStyle', 'RELATED') }))->add($self->{writeOverOriginalJCheckBox})->addPreferredGap((do { require org::jdesktop::layout::LayoutStyle; java::lang::Object::jstatic('org::jdesktop::layout::LayoutStyle', 'RELATED') }))->add($self->{generateJButton})));
        $jPanel2Layout->setVerticalGroup($jPanel2Layout->createParallelGroup((do { require org::jdesktop::layout::GroupLayout; java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'LEADING') }))->add($jPanel2Layout->createSequentialGroup()->add($jPanel2Layout->createParallelGroup((do { require org::jdesktop::layout::GroupLayout; java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'BASELINE') }))->add($self->{imageHeightIsFrameSizeJCheckBox}, (do { require org::jdesktop::layout::GroupLayout; java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'DEFAULT_SIZE') }), (do { require org::jdesktop::layout::GroupLayout; java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'DEFAULT_SIZE') }), 32767)->add($self->{horizontalJCheckBox})->add($self->{verticleJCheckBox})->add($self->{writeOverOriginalJCheckBox})->add($self->{generateJButton}, (do { require org::jdesktop::layout::GroupLayout; java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'PREFERRED_SIZE') }), 25, (do { require org::jdesktop::layout::GroupLayout; java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'PREFERRED_SIZE') })))->addContainerGap()));
        $self->{jLabel2}->setText("Results:");
        my $jPanel3Layout = 'org::jdesktop::layout::GroupLayout'->new($self->{jPanel3});
        $self->{jPanel3}->setLayout($jPanel3Layout);
        $jPanel3Layout->setHorizontalGroup($jPanel3Layout->createParallelGroup((do { require org::jdesktop::layout::GroupLayout; java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'LEADING') }))->add($jPanel3Layout->createSequentialGroup()->add($self->{jLabel2})->addContainerGap(448, 32767)));
        $jPanel3Layout->setVerticalGroup($jPanel3Layout->createParallelGroup((do { require org::jdesktop::layout::GroupLayout; java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'LEADING') }))->add($self->{jLabel2}));
        my $layout = 'org::jdesktop::layout::GroupLayout'->new($self);
        $self->setLayout($layout);
        $layout->setHorizontalGroup($layout->createParallelGroup((do { require org::jdesktop::layout::GroupLayout; java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'LEADING') }))->add((do { require org::jdesktop::layout::GroupLayout; java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'TRAILING') }), $layout->createSequentialGroup()->addContainerGap()->add($self->{jPanel3}, (do { require org::jdesktop::layout::GroupLayout; java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'DEFAULT_SIZE') }), (do { require org::jdesktop::layout::GroupLayout; java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'DEFAULT_SIZE') }), 32767)->addContainerGap())->add($self->{jPanel1}, (do { require org::jdesktop::layout::GroupLayout; java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'DEFAULT_SIZE') }), (do { require org::jdesktop::layout::GroupLayout; java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'DEFAULT_SIZE') }), 32767)->add($layout->createSequentialGroup()->add($self->{jPanel2}, (do { require org::jdesktop::layout::GroupLayout; java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'PREFERRED_SIZE') }), (do { require org::jdesktop::layout::GroupLayout; java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'DEFAULT_SIZE') }), (do { require org::jdesktop::layout::GroupLayout; java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'PREFERRED_SIZE') }))->addContainerGap((do { require org::jdesktop::layout::GroupLayout; java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'DEFAULT_SIZE') }), 32767)));
        $layout->setVerticalGroup($layout->createParallelGroup((do { require org::jdesktop::layout::GroupLayout; java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'LEADING') }))->add($layout->createSequentialGroup()->add($self->{jPanel2}, (do { require org::jdesktop::layout::GroupLayout; java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'PREFERRED_SIZE') }), 25, (do { require org::jdesktop::layout::GroupLayout; java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'PREFERRED_SIZE') }))->addPreferredGap((do { require org::jdesktop::layout::LayoutStyle; java::lang::Object::jstatic('org::jdesktop::layout::LayoutStyle', 'RELATED') }))->add($self->{jPanel3}, (do { require org::jdesktop::layout::GroupLayout; java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'PREFERRED_SIZE') }), (do { require org::jdesktop::layout::GroupLayout; java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'DEFAULT_SIZE') }), (do { require org::jdesktop::layout::GroupLayout; java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'PREFERRED_SIZE') }))->addPreferredGap((do { require org::jdesktop::layout::LayoutStyle; java::lang::Object::jstatic('org::jdesktop::layout::LayoutStyle', 'RELATED') }))->add($self->{jPanel1}, (do { require org::jdesktop::layout::GroupLayout; java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'DEFAULT_SIZE') }), (do { require org::jdesktop::layout::GroupLayout; java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'DEFAULT_SIZE') }), 32767)));
}


sub generateJButtonActionPerformed {
    my ($self, $evt) = @_;
    return $self->SUPER::generateJButtonActionPerformed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::generateJButtonActionPerformed');
        $self->process();
}


sub imageHeightIsFrameSizeJCheckBoxActionPerformed {
    my ($self, $evt) = @_;
    return $self->SUPER::imageHeightIsFrameSizeJCheckBoxActionPerformed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::imageHeightIsFrameSizeJCheckBoxActionPerformed');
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
use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::media::image::BufferedImageUtil2 ();
use org::allbinary::media::image::ImageProcessorInput ();
use org::allbinary::media::image::ImageProcessorInputCompositeInterface ();
use org::allbinary::media::image::ImageStrings ();
use org::allbinary::media::image::MirrorImageUtil ();
use org::allbinary::string::CommonStrings ();
# use java::awt::event::ActionEvent ();
# use java::awt::event::ActionListener ();
# use javax::swing::JButton ();
# use javax::swing::JCheckBox ();
# use javax::swing::JLabel ();
# use javax::swing::JLayeredPane ();
# use javax::swing::JPanel ();
use java::lang::Thread ();

1;

