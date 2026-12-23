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

package org::allbinary::image::gui::CanvasImageJPanel;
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
    $self->{heightReductionTextField1} = undef unless exists $self->{heightReductionTextField1};
    $self->{jLabel4} = undef unless exists $self->{jLabel4};
    $self->{jLabel5} = undef unless exists $self->{jLabel5};
    $self->{jLabel6} = undef unless exists $self->{jLabel6};
    $self->{jLabel7} = undef unless exists $self->{jLabel7};
    $self->{jLabel8} = undef unless exists $self->{jLabel8};
    $self->{jPanel1} = undef unless exists $self->{jPanel1};
    $self->{jPanel2} = undef unless exists $self->{jPanel2};
    $self->{widthReductionTextField} = undef unless exists $self->{widthReductionTextField};
    $self->{widthReductionTextField1} = undef unless exists $self->{widthReductionTextField1};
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
            package org::allbinary::image::gui::CanvasImageJPanel::AnonymousN66627 { our @ISA = ('java::lang::Thread', 'java::lang::Object');
            

            sub run {
                my ($self) = @_;
                my $logUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
                try {
                    my $canvasTrimUtil = ($java::lang::Object::jloaded{'org::allbinary::media::image::CanvasTrimUtil'} // java::lang::Object::jload('org::allbinary::media::image::CanvasTrimUtil'))->getInstance();
                    my $canvasExpandUtil = ($java::lang::Object::jloaded{'org::allbinary::media::image::CanvasExpandUtil'} // java::lang::Object::jload('org::allbinary::media::image::CanvasExpandUtil'))->getInstance();
                    my $leftReduction = ("" . ($self->{jouter}->{widthReductionTextField1}->getText()));
                    my $topReduction = ("" . ($self->{jouter}->{heightReductionTextField1}->getText()));
                    my $widthReduction = ("" . ($self->{jouter}->{widthReductionTextField}->getText()));
                    my $heightReduction = ("" . ($self->{jouter}->{heightReductionTextField}->getText()));
                    if ($leftReduction <= 0 || $topReduction <= 0 || $widthReduction <= 0 || $heightReduction <= 0) {
                        $canvasTrimUtil->process($self->{jouter}->getImageProcessorInput(), ((((-($leftReduction)) & 4294967295) ^ 2147483648) - 2147483648), ((((-($topReduction)) & 4294967295) ^ 2147483648) - 2147483648), ((((-($widthReduction)) & 4294967295) ^ 2147483648) - 2147483648), ((((-($heightReduction)) & 4294967295) ^ 2147483648) - 2147483648), $self->{jouter});
                    } else {
                        $canvasExpandUtil->process($self->{jouter}->getImageProcessorInput(), $leftReduction, $topReduction, $self->{jouter});
                    }
                } catch ($jexception) {
                    $jexception = java::lang::Throwable::jwrap($jexception);
                    if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
                    $logUtil->put($self->{jouter}->{commonStrings}->{EXCEPTION}, $self, $self->{jouter}->{commonStrings}->{RUN}, $e);
                    } else { die $jexception; }
        }
            }
            }
            my $anonymous = 'org::allbinary::image::gui::CanvasImageJPanel::AnonymousN66627'->can('new') ? 'org::allbinary::image::gui::CanvasImageJPanel::AnonymousN66627'->new() : bless({}, 'org::allbinary::image::gui::CanvasImageJPanel::AnonymousN66627'); $anonymous->{jouter} = $self; $anonymous
        }->start();
}


sub initComponents {
    my ($self) = @_;
    return $self->SUPER::initComponents(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::initComponents');
        $self->{writeOverOriginalJCheckBox} = 'javax::swing::JCheckBox'->new();
        $self->{jPanel1} = do {
            package org::allbinary::image::gui::CanvasImageJPanel::AnonymousN67525 { our @ISA = ('javax::swing::JPanel', 'java::lang::Object');
            

            sub paint {
                my ($self, $graphics) = @_;
                if (defined($self->{jouter}->{result})) {
                    $graphics->drawImage(do { my $jc = $self->{jouter}->{result}; $jc }, 0, 0, $self->{jouter}->{result}->getWidth(undef), $self->{jouter}->{result}->getHeight(undef), undef);
                }
            }
            }
            my $anonymous = 'org::allbinary::image::gui::CanvasImageJPanel::AnonymousN67525'->can('new') ? 'org::allbinary::image::gui::CanvasImageJPanel::AnonymousN67525'->new() : bless({}, 'org::allbinary::image::gui::CanvasImageJPanel::AnonymousN67525'); $anonymous->{jouter} = $self; $anonymous
        };
        $self->{generateJButton} = 'javax::swing::JButton'->new();
        $self->{jLabel4} = 'javax::swing::JLabel'->new();
        $self->{jPanel2} = 'javax::swing::JPanel'->new();
        $self->{jLabel5} = 'javax::swing::JLabel'->new();
        $self->{widthReductionTextField} = 'javax::swing::JTextField'->new();
        $self->{jLabel6} = 'javax::swing::JLabel'->new();
        $self->{heightReductionTextField} = 'javax::swing::JTextField'->new();
        $self->{widthReductionTextField1} = 'javax::swing::JTextField'->new();
        $self->{jLabel7} = 'javax::swing::JLabel'->new();
        $self->{jLabel8} = 'javax::swing::JLabel'->new();
        $self->{heightReductionTextField1} = 'javax::swing::JTextField'->new();
        $self->{writeOverOriginalJCheckBox}->setSelected(1);
        $self->{writeOverOriginalJCheckBox}->setText("Write Over Original");
        $self->{writeOverOriginalJCheckBox}->addActionListener(do {
            package org::allbinary::image::gui::CanvasImageJPanel::AnonymousN68167 { our @ISA = ('java::awt::event::ActionListener', 'java::lang::Object');
            

            sub actionPerformed {
                my ($self, $evt) = @_;
                $self->{jouter}->writeOverOriginalJCheckBoxActionPerformed($evt);
            }
            }
            my $anonymous = 'org::allbinary::image::gui::CanvasImageJPanel::AnonymousN68167'->can('new') ? 'org::allbinary::image::gui::CanvasImageJPanel::AnonymousN68167'->new() : bless({}, 'org::allbinary::image::gui::CanvasImageJPanel::AnonymousN68167'); $anonymous->{jouter} = $self; $anonymous
        });
        my $jPanel1Layout = 'javax::swing::GroupLayout'->new($self->{jPanel1});
        $self->{jPanel1}->setLayout($jPanel1Layout);
        $jPanel1Layout->setHorizontalGroup($jPanel1Layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGap(0, 0, 32767));
        $jPanel1Layout->setVerticalGroup($jPanel1Layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGap(0, 196, 32767));
        $self->{generateJButton}->setText("Generate");
        $self->{generateJButton}->addActionListener(do {
            package org::allbinary::image::gui::CanvasImageJPanel::AnonymousN68595 { our @ISA = ('java::awt::event::ActionListener', 'java::lang::Object');
            

            sub actionPerformed {
                my ($self, $evt) = @_;
                $self->{jouter}->generateJButtonActionPerformed($evt);
            }
            }
            my $anonymous = 'org::allbinary::image::gui::CanvasImageJPanel::AnonymousN68595'->can('new') ? 'org::allbinary::image::gui::CanvasImageJPanel::AnonymousN68595'->new() : bless({}, 'org::allbinary::image::gui::CanvasImageJPanel::AnonymousN68595'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->{jLabel4}->setText("Results:");
        $self->{jLabel5}->setText("Right:");
        $self->{widthReductionTextField}->setText(($java::lang::Object::jloaded{'org::allbinary::string::CommonPhoneStrings'} // java::lang::Object::jload('org::allbinary::string::CommonPhoneStrings'))->getInstance()->{ZERO});
        $self->{widthReductionTextField}->addActionListener(do {
            package org::allbinary::image::gui::CanvasImageJPanel::AnonymousN68814 { our @ISA = ('java::awt::event::ActionListener', 'java::lang::Object');
            

            sub actionPerformed {
                my ($self, $evt) = @_;
                $self->{jouter}->widthReductionTextFieldActionPerformed($evt);
            }
            }
            my $anonymous = 'org::allbinary::image::gui::CanvasImageJPanel::AnonymousN68814'->can('new') ? 'org::allbinary::image::gui::CanvasImageJPanel::AnonymousN68814'->new() : bless({}, 'org::allbinary::image::gui::CanvasImageJPanel::AnonymousN68814'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->{jLabel6}->setText("Bottom");
        $self->{heightReductionTextField}->setText(($java::lang::Object::jloaded{'org::allbinary::string::CommonPhoneStrings'} // java::lang::Object::jload('org::allbinary::string::CommonPhoneStrings'))->getInstance()->{ZERO});
        $self->{widthReductionTextField1}->setText(($java::lang::Object::jloaded{'org::allbinary::string::CommonPhoneStrings'} // java::lang::Object::jload('org::allbinary::string::CommonPhoneStrings'))->getInstance()->{ZERO});
        $self->{widthReductionTextField1}->addActionListener(do {
            package org::allbinary::image::gui::CanvasImageJPanel::AnonymousN69053 { our @ISA = ('java::awt::event::ActionListener', 'java::lang::Object');
            

            sub actionPerformed {
                my ($self, $evt) = @_;
                $self->{jouter}->widthReductionTextField1ActionPerformed($evt);
            }
            }
            my $anonymous = 'org::allbinary::image::gui::CanvasImageJPanel::AnonymousN69053'->can('new') ? 'org::allbinary::image::gui::CanvasImageJPanel::AnonymousN69053'->new() : bless({}, 'org::allbinary::image::gui::CanvasImageJPanel::AnonymousN69053'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->{jLabel7}->setText("Top");
        $self->{jLabel8}->setText("Left:");
        $self->{heightReductionTextField1}->setText(($java::lang::Object::jloaded{'org::allbinary::string::CommonPhoneStrings'} // java::lang::Object::jload('org::allbinary::string::CommonPhoneStrings'))->getInstance()->{ZERO});
        my $jPanel2Layout = 'javax::swing::GroupLayout'->new($self->{jPanel2});
        $self->{jPanel2}->setLayout($jPanel2Layout);
        $jPanel2Layout->setHorizontalGroup($jPanel2Layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGroup($jPanel2Layout->createSequentialGroup()->addContainerGap()->addComponent($self->{jLabel8})->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED})->addComponent($self->{widthReductionTextField1}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), 41, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')))->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED})->addComponent($self->{jLabel5})->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED})->addComponent($self->{widthReductionTextField}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), 41, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')))->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED})->addComponent($self->{jLabel7})->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED})->addComponent($self->{heightReductionTextField1}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), 46, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')))->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED})->addComponent($self->{jLabel6})->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED})->addComponent($self->{heightReductionTextField}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), 46, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')))->addContainerGap(140, 32767)));
        $jPanel2Layout->setVerticalGroup($jPanel2Layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{TRAILING}, $jPanel2Layout->createSequentialGroup()->addGap(0, 16, 32767)->addGroup($jPanel2Layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGroup($jPanel2Layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{BASELINE})->addComponent($self->{jLabel6})->addComponent($self->{heightReductionTextField}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE'))))->addGroup($jPanel2Layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{BASELINE})->addComponent($self->{jLabel8})->addComponent($self->{widthReductionTextField1}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), 22, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')))->addComponent($self->{jLabel7})->addComponent($self->{heightReductionTextField1}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE'))))->addGroup($jPanel2Layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{BASELINE})->addComponent($self->{jLabel5})->addComponent($self->{widthReductionTextField}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), 22, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')))))));
        my $layout = 'javax::swing::GroupLayout'->new($self);
        $self->setLayout($layout);
        $layout->setHorizontalGroup($layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGroup($layout->createSequentialGroup()->addComponent($self->{jPanel2}, ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), 32767)->addGap(78, 78, 78))->addGroup($layout->createSequentialGroup()->addGroup($layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGroup($layout->createSequentialGroup()->addContainerGap()->addComponent($self->{jPanel1}, ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), 32767))->addGroup($layout->createSequentialGroup()->addGroup($layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addComponent($self->{jLabel4})->addGroup($layout->createSequentialGroup()->addComponent($self->{writeOverOriginalJCheckBox})->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED})->addComponent($self->{generateJButton})))->addGap(0, 0, 32767)))->addContainerGap()));
        $layout->setVerticalGroup($layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGroup($layout->createSequentialGroup()->addComponent($self->{jPanel2}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')))->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED})->addGroup($layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addComponent($self->{generateJButton})->addComponent($self->{writeOverOriginalJCheckBox}))->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED})->addComponent($self->{jLabel4})->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED})->addComponent($self->{jPanel1}, ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), 32767)));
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


sub widthReductionTextFieldActionPerformed {
    my ($self, $evt) = @_;
    return $self->SUPER::widthReductionTextFieldActionPerformed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::widthReductionTextFieldActionPerformed');
}


sub widthReductionTextField1ActionPerformed {
    my ($self, $evt) = @_;
    return $self->SUPER::widthReductionTextField1ActionPerformed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::widthReductionTextField1ActionPerformed');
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
# lazy: use org::allbinary::media::image::CanvasExpandUtil ();
# lazy: use org::allbinary::media::image::CanvasTrimUtil ();
use org::allbinary::media::image::ImageProcessedVisitor ();
# lazy: use org::allbinary::media::image::ImageProcessorInput ();
# lazy: use org::allbinary::media::image::ImageStrings ();
# lazy: use org::allbinary::string::CommonPhoneStrings ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::string::CommonStrings ();
# use java::awt::event::ActionEvent ();
# use java::awt::event::ActionListener ();
# use javax::swing::GroupLayout ();
# use javax::swing::JButton ();
# use javax::swing::JCheckBox ();
# use javax::swing::JLabel ();
# use javax::swing::JPanel ();
# use javax::swing::JTextField ();
# use javax::swing::LayoutStyle ();
use java::lang::Thread ();

1;

