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

package org::allbinary::image::gui::CreateIconImagesJPanel;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::media::image::ImageProcessorInputCompositeInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = 'org::allbinary::logic::communication::log::LogUtil'->getInstance();
    $self->{commonStrings} = 'org::allbinary::string::CommonStrings'->getInstance();
    $self->{imageProcessorInput} = undef unless exists $self->{imageProcessorInput};
    $self->{aboveJButton} = undef unless exists $self->{aboveJButton};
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
            package org::allbinary::image::gui::CreateIconImagesJPanel::AnonymousN66773 { our @ISA = ('java::lang::Thread', 'java::lang::Object');
            

            sub run {
                my ($self) = @_;
                my $logUtil = 'org::allbinary::logic::communication::log::LogUtil'->getInstance();
                try {
                    my $imageUtil = 'org::allbinary::media::image::ImageUtil'->getInstance();
                    my $stringMaker = 'org::allbinary::logic::string::StringMaker'->new();
                    my $imageProcessorInput = $self->{jouter}->getImageProcessorInput();
                    my $files = $imageProcessorInput->getFiles();
                    my $iconWidthList = 'org::allbinary::util::BasicArrayListD'->new();
                    my $iconHeightList = 'org::allbinary::util::BasicArrayListD'->new();
                    $iconWidthList->add(864);
                    $iconHeightList->add(864);
                    my $ANDROID = "android-icon-";
                    my $IOS = "ios-icon-";
                    my $size = $iconWidthList->size();
                    my $width = 0;
                    my $height = 0;
                    for (my $index2 = 0; $index2 < $size; $index2++) {
                        $width = int(($iconWidthList->get($index2)));
                        $height = int(($iconHeightList->get($index2)));
                        my $generatedBufferedImageArray = $imageUtil->createBufferedImage3($imageProcessorInput->getBufferedImageArray(), $width, $height, 1);
                        my $imagePersistanceUtil = 'org::allbinary::media::image::ImagePersistanceUtil'->getInstance();
                        for (my $index = 0; $index < scalar(@{$generatedBufferedImageArray}); $index++) {
                            my $filePath = $files->[$index]->getAbsolutePath();
                            my $endIndex = rindex($filePath, "\\");
                            my $path = substr($filePath, 0, ($endIndex + 1) - (0));
                            $stringMaker->delete(0, java::lang::Object::jstring_call($stringMaker, 'length'));
                            $stringMaker->append($path)->append($ANDROID)->appendint($width)->append('org::allbinary::graphics::displayable::CanvasStrings'->getInstance()->{_PNG});
                            my $newFilePath = java::lang::Object::jstring($stringMaker);
                            $imagePersistanceUtil->saveWithBatik('org::allbinary::logic::io::file::AbFile'->createAbFile($newFilePath), $generatedBufferedImageArray->[$index]);
                            $stringMaker->delete(0, java::lang::Object::jstring_call($stringMaker, 'length'));
                            $stringMaker->append($path)->append($IOS)->appendint($width)->append('org::allbinary::graphics::displayable::CanvasStrings'->getInstance()->{_PNG});
                            $newFilePath = java::lang::Object::jstring($stringMaker);
                            $imagePersistanceUtil->saveWithBatik('org::allbinary::logic::io::file::AbFile'->createAbFile($newFilePath), $generatedBufferedImageArray->[$index]);
                        }
                    }
                    $self->{jouter}->getParent()->repaint();
                } catch ($e) {
                    $logUtil->put($self->{jouter}->{commonStrings}->{EXCEPTION}, $self, $self->{jouter}->{commonStrings}->{RUN}, $e);
                }
            }
            }
            my $anonymous = 'org::allbinary::image::gui::CreateIconImagesJPanel::AnonymousN66773'->can('new') ? 'org::allbinary::image::gui::CreateIconImagesJPanel::AnonymousN66773'->new() : bless({}, 'org::allbinary::image::gui::CreateIconImagesJPanel::AnonymousN66773'); $anonymous->{jouter} = $self; $anonymous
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
        $self->{aboveJButton} = 'javax::swing::JButton'->new();
        $self->{aboveJButton}->setText("Process");
        $self->{aboveJButton}->addActionListener(do {
            package org::allbinary::image::gui::CreateIconImagesJPanel::AnonymousN68899 { our @ISA = ('java::awt::event::ActionListener', 'java::lang::Object');
            

            sub actionPerformed {
                my ($self, $evt) = @_;
                $self->{jouter}->aboveJButtonActionPerformed($evt);
            }
            }
            my $anonymous = 'org::allbinary::image::gui::CreateIconImagesJPanel::AnonymousN68899'->can('new') ? 'org::allbinary::image::gui::CreateIconImagesJPanel::AnonymousN68899'->new() : bless({}, 'org::allbinary::image::gui::CreateIconImagesJPanel::AnonymousN68899'); $anonymous->{jouter} = $self; $anonymous
        });
        my $layout = 'javax::swing::GroupLayout'->new($self);
        $self->setLayout($layout);
        $layout->setHorizontalGroup($layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGroup($layout->createSequentialGroup()->addComponent($self->{aboveJButton})->addGap(0, 335, 32767)));
        $layout->setVerticalGroup($layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGroup($layout->createSequentialGroup()->addContainerGap()->addComponent($self->{aboveJButton})->addContainerGap(286, 32767)));
}


sub aboveJButtonActionPerformed {
    my ($self, $evt) = @_;
    return $self->SUPER::aboveJButtonActionPerformed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::aboveJButtonActionPerformed');
        $self->process();
}

use java::lang::Object ();
# use java::awt::image::BufferedImage ();
# use java::awt::image::Raster ();
use java::io::File ();
use org::allbinary::graphics::displayable::CanvasStrings ();
use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::logic::io::file::AbFile ();
use org::allbinary::logic::string::StringMaker ();
use org::allbinary::media::image::ImagePersistanceUtil ();
use org::allbinary::media::image::ImageProcessorInput ();
use org::allbinary::media::image::ImageProcessorInputCompositeInterface ();
use org::allbinary::media::image::ImageUtil ();
use org::allbinary::string::CommonStrings ();
use org::allbinary::util::BasicArrayList ();
use org::allbinary::util::BasicArrayListD ();
# use java::awt::event::ActionEvent ();
# use java::awt::event::ActionListener ();
# use javax::swing::GroupLayout ();
# use javax::swing::JButton ();
# use javax::swing::JPanel ();
use java::lang::System ();
use java::lang::Thread ();

1;

