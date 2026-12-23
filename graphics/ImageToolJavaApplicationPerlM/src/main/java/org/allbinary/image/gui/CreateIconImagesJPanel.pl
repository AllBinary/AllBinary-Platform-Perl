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
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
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
                my $logUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
                try {
                    my $imageUtil = ($java::lang::Object::jloaded{'org::allbinary::media::image::ImageUtil'} // java::lang::Object::jload('org::allbinary::media::image::ImageUtil'))->getInstance();
                    my $stringMaker = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
                    my $imageProcessorInput = $self->{jouter}->getImageProcessorInput();
                    my $files = $imageProcessorInput->getFiles();
                    my $iconWidthList = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
                    my $iconHeightList = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
                    $iconWidthList->add(864);
                    $iconHeightList->add(864);
                    my $ANDROID = "android-icon-";
                    my $IOS = "ios-icon-";
                    my $size = $iconWidthList->size();
                    my $width = 0;
                    my $height = 0;
                    for (my $index2 = 0; $index2 < $size; $index2++) {
                        $width = int(($iconWidthList->get($index2)) // java::lang::Object::jnpe());
                        $height = int(($iconHeightList->get($index2)) // java::lang::Object::jnpe());
                        my $generatedBufferedImageArray = $imageUtil->createBufferedImage3($imageProcessorInput->getBufferedImageArray(), $width, $height, 1);
                        my $imagePersistanceUtil = ($java::lang::Object::jloaded{'org::allbinary::media::image::ImagePersistanceUtil'} // java::lang::Object::jload('org::allbinary::media::image::ImagePersistanceUtil'))->getInstance();
                        for (my $index = 0; $index < scalar(@{$generatedBufferedImageArray}); $index++) {
                            my $filePath = $files->[$index]->getAbsolutePath();
                            my $endIndex = rindex($filePath, "\\");
                            my $path = (($endIndex + 1) <= length($filePath) && ($endIndex + 1) >= 0 ? substr($filePath, 0, ($endIndex + 1)) : java::lang::Object::jsubstring($filePath, 0, ($endIndex + 1)));
                            $stringMaker->delete(0, java::lang::Object::jstring_call($stringMaker, 'length'));
                            $stringMaker->append($path)->append($ANDROID)->appendint($width)->append(($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::CanvasStrings'} // java::lang::Object::jload('org::allbinary::graphics::displayable::CanvasStrings'))->getInstance()->{_PNG});
                            my $newFilePath = java::lang::Object::jstring($stringMaker);
                            $imagePersistanceUtil->saveWithBatik(($java::lang::Object::jloaded{'org::allbinary::logic::io::file::AbFile'} // java::lang::Object::jload('org::allbinary::logic::io::file::AbFile'))->createAbFile($newFilePath), $generatedBufferedImageArray->[$index]);
                            $stringMaker->delete(0, java::lang::Object::jstring_call($stringMaker, 'length'));
                            $stringMaker->append($path)->append($IOS)->appendint($width)->append(($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::CanvasStrings'} // java::lang::Object::jload('org::allbinary::graphics::displayable::CanvasStrings'))->getInstance()->{_PNG});
                            $newFilePath = java::lang::Object::jstring($stringMaker);
                            $imagePersistanceUtil->saveWithBatik(($java::lang::Object::jloaded{'org::allbinary::logic::io::file::AbFile'} // java::lang::Object::jload('org::allbinary::logic::io::file::AbFile'))->createAbFile($newFilePath), $generatedBufferedImageArray->[$index]);
                        }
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
# lazy: use org::allbinary::graphics::displayable::CanvasStrings ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::io::file::AbFile ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::media::image::ImagePersistanceUtil ();
# lazy: use org::allbinary::media::image::ImageProcessorInput ();
use org::allbinary::media::image::ImageProcessorInputCompositeInterface ();
# lazy: use org::allbinary::media::image::ImageUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# use java::awt::event::ActionEvent ();
# use java::awt::event::ActionListener ();
# use javax::swing::GroupLayout ();
# use javax::swing::JButton ();
# use javax::swing::JPanel ();
use java::lang::System ();
use java::lang::Thread ();

1;

