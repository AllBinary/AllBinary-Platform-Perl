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

package org::allbinary::image::gui::ImageAnalysisResultsJPanel;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{avgBlueJTextField} = undef unless exists $self->{avgBlueJTextField};
    $self->{avgGreenJTextField} = undef unless exists $self->{avgGreenJTextField};
    $self->{avgRedJTextField} = undef unless exists $self->{avgRedJTextField};
    $self->{jComboBox1} = undef unless exists $self->{jComboBox1};
    $self->{jLabel1} = undef unless exists $self->{jLabel1};
    $self->{jLabel10} = undef unless exists $self->{jLabel10};
    $self->{jLabel11} = undef unless exists $self->{jLabel11};
    $self->{jLabel12} = undef unless exists $self->{jLabel12};
    $self->{jLabel13} = undef unless exists $self->{jLabel13};
    $self->{jLabel2} = undef unless exists $self->{jLabel2};
    $self->{jLabel3} = undef unless exists $self->{jLabel3};
    $self->{jLabel4} = undef unless exists $self->{jLabel4};
    $self->{jLabel5} = undef unless exists $self->{jLabel5};
    $self->{jLabel6} = undef unless exists $self->{jLabel6};
    $self->{jLabel7} = undef unless exists $self->{jLabel7};
    $self->{jLabel8} = undef unless exists $self->{jLabel8};
    $self->{jLabel9} = undef unless exists $self->{jLabel9};
    $self->{matchingPixelsJTextField} = undef unless exists $self->{matchingPixelsJTextField};
    $self->{maxBlueJTextField} = undef unless exists $self->{maxBlueJTextField};
    $self->{maxGreenJTextField} = undef unless exists $self->{maxGreenJTextField};
    $self->{maxRedJTextField} = undef unless exists $self->{maxRedJTextField};
    $self->{minBlueJTextField} = undef unless exists $self->{minBlueJTextField};
    $self->{minGreenJTextField} = undef unless exists $self->{minGreenJTextField};
    $self->{minRedJTextField} = undef unless exists $self->{minRedJTextField};
    $self->{percentMatchingJTextField} = undef unless exists $self->{percentMatchingJTextField};
    $self->{totalPixelsJTextField} = undef unless exists $self->{totalPixelsJTextField};
}


sub new {
    my ($class, $imageAnalysisResultsArray) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->initComponents();
        my $imageAnalysisResults = $imageAnalysisResultsArray->[0];
        $self->updateImageColorRangeResults($imageAnalysisResults);
    return $self;
}


sub initComponents {
    my ($self) = @_;
    return $self->SUPER::initComponents(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::initComponents');
        $self->{jLabel1} = 'javax::swing::JLabel'->new();
        $self->{jLabel2} = 'javax::swing::JLabel'->new();
        $self->{jLabel3} = 'javax::swing::JLabel'->new();
        $self->{percentMatchingJTextField} = 'javax::swing::JTextField'->new();
        $self->{totalPixelsJTextField} = 'javax::swing::JTextField'->new();
        $self->{matchingPixelsJTextField} = 'javax::swing::JTextField'->new();
        $self->{jComboBox1} = 'javax::swing::JComboBox'->new();
        $self->{jLabel4} = 'javax::swing::JLabel'->new();
        $self->{jLabel5} = 'javax::swing::JLabel'->new();
        $self->{jLabel6} = 'javax::swing::JLabel'->new();
        $self->{jLabel7} = 'javax::swing::JLabel'->new();
        $self->{avgRedJTextField} = 'javax::swing::JTextField'->new();
        $self->{avgGreenJTextField} = 'javax::swing::JTextField'->new();
        $self->{avgBlueJTextField} = 'javax::swing::JTextField'->new();
        $self->{minGreenJTextField} = 'javax::swing::JTextField'->new();
        $self->{jLabel8} = 'javax::swing::JLabel'->new();
        $self->{jLabel9} = 'javax::swing::JLabel'->new();
        $self->{jLabel10} = 'javax::swing::JLabel'->new();
        $self->{minRedJTextField} = 'javax::swing::JTextField'->new();
        $self->{minBlueJTextField} = 'javax::swing::JTextField'->new();
        $self->{jLabel11} = 'javax::swing::JLabel'->new();
        $self->{jLabel12} = 'javax::swing::JLabel'->new();
        $self->{jLabel13} = 'javax::swing::JLabel'->new();
        $self->{maxRedJTextField} = 'javax::swing::JTextField'->new();
        $self->{maxGreenJTextField} = 'javax::swing::JTextField'->new();
        $self->{maxBlueJTextField} = 'javax::swing::JTextField'->new();
        $self->{jLabel1}->setText("Matching Pixels:");
        $self->{jLabel2}->setText("Total Pixels:");
        $self->{jLabel3}->setText("Percent Matching:");
        $self->{percentMatchingJTextField}->setEditable(0);
        $self->{totalPixelsJTextField}->setEditable(0);
        $self->{matchingPixelsJTextField}->setEditable(0);
        $self->{jComboBox1}->setModel('javax::swing::DefaultComboBoxModel'->new([($java::lang::Object::jloaded{'org::allbinary::string::CommonPhoneStrings'} // java::lang::Object::jload('org::allbinary::string::CommonPhoneStrings'))->getInstance()->{ONE}]));
        $self->{jComboBox1}->setEnabled(0);
        $self->{jLabel4}->setText("Image:");
        $self->{jLabel5}->setText("Average Red:");
        $self->{jLabel6}->setText("Average Green:");
        $self->{jLabel7}->setText("Average Blue:");
        $self->{avgRedJTextField}->setEditable(0);
        $self->{avgGreenJTextField}->setEditable(0);
        $self->{avgBlueJTextField}->setEditable(0);
        $self->{minGreenJTextField}->setEditable(0);
        $self->{jLabel8}->setText("Min Red:");
        $self->{jLabel9}->setText("Min Green:");
        $self->{jLabel10}->setText("Min Blue:");
        $self->{minRedJTextField}->setEditable(0);
        $self->{minBlueJTextField}->setEditable(0);
        $self->{jLabel11}->setText("Max Red:");
        $self->{jLabel12}->setText("Max Green:");
        $self->{jLabel13}->setText("Max Blue:");
        $self->{maxRedJTextField}->setEditable(0);
        $self->{maxGreenJTextField}->setEditable(0);
        $self->{maxBlueJTextField}->setEditable(0);
        my $layout = 'javax::swing::GroupLayout'->new($self);
        $self->setLayout($layout);
        $layout->setHorizontalGroup($layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGroup($layout->createSequentialGroup()->addContainerGap()->addGroup($layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addComponent($self->{jLabel3})->addComponent($self->{jLabel2})->addComponent($self->{jLabel1})->addComponent($self->{jLabel5})->addComponent($self->{jLabel6})->addComponent($self->{jLabel7})->addComponent($self->{jLabel4}))->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED})->addGroup($layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addComponent($self->{jComboBox1}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), 81, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')))->addComponent($self->{avgBlueJTextField}, ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), 81, 32767)->addComponent($self->{avgGreenJTextField}, ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), 81, 32767)->addComponent($self->{avgRedJTextField}, ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), 81, 32767)->addComponent($self->{totalPixelsJTextField}, ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), 81, 32767)->addComponent($self->{percentMatchingJTextField}, ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), 81, 32767)->addComponent($self->{matchingPixelsJTextField}, ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), 81, 32767))->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED})->addGroup($layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addComponent($self->{jLabel12})->addComponent($self->{jLabel13})->addComponent($self->{jLabel8})->addComponent($self->{jLabel9})->addComponent($self->{jLabel10})->addComponent($self->{jLabel11}))->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED})->addGroup($layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addComponent($self->{minRedJTextField}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), 82, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')))->addComponent($self->{maxGreenJTextField}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), 82, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')))->addComponent($self->{minGreenJTextField}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), 82, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')))->addComponent($self->{minBlueJTextField}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), 82, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')))->addComponent($self->{maxRedJTextField}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), 82, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')))->addComponent($self->{maxBlueJTextField}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), 82, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE'))))->addContainerGap(18, 32767)));
        $layout->setVerticalGroup($layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGroup($layout->createSequentialGroup()->addGroup($layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{BASELINE})->addComponent($self->{jLabel4})->addComponent($self->{jComboBox1}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE'))))->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED})->addGroup($layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{BASELINE})->addComponent($self->{jLabel1})->addComponent($self->{matchingPixelsJTextField}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')))->addComponent($self->{jLabel8})->addComponent($self->{minRedJTextField}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE'))))->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED})->addGroup($layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{BASELINE})->addComponent($self->{jLabel2})->addComponent($self->{totalPixelsJTextField}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')))->addComponent($self->{jLabel9})->addComponent($self->{minGreenJTextField}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE'))))->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED})->addGroup($layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{BASELINE})->addComponent($self->{jLabel3})->addComponent($self->{percentMatchingJTextField}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')))->addComponent($self->{jLabel10})->addComponent($self->{minBlueJTextField}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE'))))->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED})->addGroup($layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{BASELINE})->addComponent($self->{jLabel5})->addComponent($self->{avgRedJTextField}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')))->addComponent($self->{jLabel11})->addComponent($self->{maxRedJTextField}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE'))))->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED})->addGroup($layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{BASELINE})->addComponent($self->{jLabel6})->addComponent($self->{avgGreenJTextField}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')))->addComponent($self->{maxGreenJTextField}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')))->addComponent($self->{jLabel12}))->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED})->addGroup($layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{BASELINE})->addComponent($self->{jLabel7})->addComponent($self->{avgBlueJTextField}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')))->addComponent($self->{jLabel13})->addComponent($self->{maxBlueJTextField}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE'))))));
}


sub updateImageColorRangeResults {
    my ($self, $imageAnalysisResults) = @_;
    return $self->SUPER::updateImageColorRangeResults(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::media::image::analysis::ImageAnalysisResults'))) && __PACKAGE__->can('SUPER::updateImageColorRangeResults');
        my $imageColorRangeResults = $imageAnalysisResults->getImageColorRangeResults();
        $self->{matchingPixelsJTextField}->setText(java::lang::Object::jstring($imageColorRangeResults->getMatchingPixelsChecked()));
        $self->{totalPixelsJTextField}->setText(java::lang::Object::jstring($imageColorRangeResults->getTotalPixelsChecked()));
        $self->{percentMatchingJTextField}->setText(java::lang::Object::jstring($imageColorRangeResults->getPercent()));
        my $imageColorResults = $imageAnalysisResults->getImageColorResults();
        $self->{avgRedJTextField}->setText(java::lang::Object::jstring($imageColorResults->getColorAverage()->getAvgRed()));
        $self->{avgGreenJTextField}->setText(java::lang::Object::jstring($imageColorResults->getColorAverage()->getAvgGreen()));
        $self->{avgBlueJTextField}->setText(java::lang::Object::jstring($imageColorResults->getColorAverage()->getAvgBlue()));
        $self->{minRedJTextField}->setText(java::lang::Object::jstring($imageColorResults->getColorRange()->getMinRed()));
        $self->{minGreenJTextField}->setText(java::lang::Object::jstring($imageColorResults->getColorRange()->getMinGreen()));
        $self->{minBlueJTextField}->setText(java::lang::Object::jstring($imageColorResults->getColorRange()->getMinBlue()));
        $self->{maxRedJTextField}->setText(java::lang::Object::jstring($imageColorResults->getColorRange()->getMaxRed()));
        $self->{maxGreenJTextField}->setText(java::lang::Object::jstring($imageColorResults->getColorRange()->getMaxGreen()));
        $self->{maxBlueJTextField}->setText(java::lang::Object::jstring($imageColorResults->getColorRange()->getMaxBlue()));
}

use java::lang::Object ();
# lazy: use org::allbinary::media::image::analysis::ImageAnalysisResults ();
# lazy: use org::allbinary::media::image::analysis::ImageColorRangeResults ();
# lazy: use org::allbinary::media::image::analysis::ImageColorResults ();
# lazy: use org::allbinary::string::CommonPhoneStrings ();
# use javax::swing::DefaultComboBoxModel ();
# use javax::swing::GroupLayout ();
# use javax::swing::JComboBox ();
# use javax::swing::JLabel ();
# use javax::swing::JPanel ();
# use javax::swing::JTextField ();
# use javax::swing::LayoutStyle ();

1;

