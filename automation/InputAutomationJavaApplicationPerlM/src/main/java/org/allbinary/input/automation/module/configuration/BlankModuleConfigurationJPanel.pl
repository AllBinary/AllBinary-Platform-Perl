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

package org::allbinary::input::automation::module::configuration::BlankModuleConfigurationJPanel;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{jLabel1} = undef unless exists $self->{jLabel1};
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->initComponents();
    return $self;
}


sub initComponents {
    my ($self) = @_;
    return $self->SUPER::initComponents(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::initComponents');
        $self->{jLabel1} = 'javax::swing::JLabel'->new();
        $self->{jLabel1}->setText("No Configuration Available");
        my $layout = 'javax::swing::GroupLayout'->new($self);
        $self->setLayout($layout);
        $layout->setHorizontalGroup($layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{TRAILING}, $layout->createSequentialGroup()->addContainerGap(231, 32767)->addComponent($self->{jLabel1})->addGap(225, 225, 225)));
        $layout->setVerticalGroup($layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGroup($layout->createSequentialGroup()->addContainerGap()->addComponent($self->{jLabel1})->addContainerGap(362, 32767)));
}

use java::lang::Object ();
# use javax::swing::GroupLayout ();
# use javax::swing::JLabel ();
# use javax::swing::JPanel ();

1;

