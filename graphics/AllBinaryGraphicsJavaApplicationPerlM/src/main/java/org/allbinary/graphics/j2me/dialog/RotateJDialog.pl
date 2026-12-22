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

package org::allbinary::graphics::j2me::dialog::RotateJDialog;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{hashMap} = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
    $self->{angleIncrementJTextField} = undef unless exists $self->{angleIncrementJTextField};
    $self->{jButton1} = undef unless exists $self->{jButton1};
    $self->{jLabel1} = undef unless exists $self->{jLabel1};
    $self->{jLabel2} = undef unless exists $self->{jLabel2};
    $self->{jPanel1} = undef unless exists $self->{jPanel1};
    $self->{totalRotationJTextField} = undef unless exists $self->{totalRotationJTextField};
}


sub new {
    my ($class, $parent, $modal) = @_;
    my $self = $class->SUPER::new($parent, $modal);
    _init_fields($self);
        # super(...) made $self above
        $self->initComponents();
    return $self;
}


sub initComponents {
    my ($self) = @_;
    return $self->SUPER::initComponents(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::initComponents');
        $self->{angleIncrementJTextField} = 'javax::swing::JTextField'->new();
        $self->{jLabel1} = 'javax::swing::JLabel'->new();
        $self->{totalRotationJTextField} = 'javax::swing::JTextField'->new();
        $self->{jLabel2} = 'javax::swing::JLabel'->new();
        $self->{jPanel1} = 'javax::swing::JPanel'->new();
        $self->{jButton1} = 'javax::swing::JButton'->new();
        $self->setDefaultCloseOperation(($javax::swing::WindowConstants::DISPOSE_ON_CLOSE // java::lang::Object::jstatic('javax::swing::WindowConstants', 'DISPOSE_ON_CLOSE')));
        $self->{angleIncrementJTextField}->setText("36");
        $self->{jLabel1}->setText("Angle Increment:");
        $self->{totalRotationJTextField}->setText("360");
        $self->{jLabel2}->setText("Total Angular Rotation:");
        $self->{jButton1}->setText("OK");
        $self->{jButton1}->addActionListener(do {
            package org::allbinary::graphics::j2me::dialog::RotateJDialog::AnonymousN66686 { our @ISA = ('java::awt::event::ActionListener', 'java::lang::Object');
            

            sub actionPerformed {
                my ($self, $evt) = @_;
                $self->{jouter}->jButton1ActionPerformed($evt);
            }
            }
            my $anonymous = 'org::allbinary::graphics::j2me::dialog::RotateJDialog::AnonymousN66686'->can('new') ? 'org::allbinary::graphics::j2me::dialog::RotateJDialog::AnonymousN66686'->new() : bless({}, 'org::allbinary::graphics::j2me::dialog::RotateJDialog::AnonymousN66686'); $anonymous->{jouter} = $self; $anonymous
        });
        my $jPanel1Layout = 'javax::swing::GroupLayout'->new($self->{jPanel1});
        $self->{jPanel1}->setLayout($jPanel1Layout);
        $jPanel1Layout->setHorizontalGroup($jPanel1Layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGroup($jPanel1Layout->createSequentialGroup()->addGap(62, 62, 62)->addComponent($self->{jButton1})->addContainerGap(62, 32767)));
        $jPanel1Layout->setVerticalGroup($jPanel1Layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addComponent($self->{jButton1}));
        my $layout = 'javax::swing::GroupLayout'->new($self->getContentPane());
        $self->getContentPane()->setLayout($layout);
        $layout->setHorizontalGroup($layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGroup($layout->createSequentialGroup()->addContainerGap()->addGroup($layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{TRAILING})->addComponent($self->{jLabel1})->addComponent($self->{jLabel2}))->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{UNRELATED})->addGroup($layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addComponent($self->{totalRotationJTextField}, ($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{TRAILING}, ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), 31, 32767)->addComponent($self->{angleIncrementJTextField}, ($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{TRAILING}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), 31, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE'))))->addContainerGap())->addComponent($self->{jPanel1}, ($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{TRAILING}, ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), 32767));
        $layout->setVerticalGroup($layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGroup($layout->createSequentialGroup()->addContainerGap()->addGroup($layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{BASELINE})->addComponent($self->{angleIncrementJTextField}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')))->addComponent($self->{jLabel1}))->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED})->addGroup($layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{BASELINE})->addComponent($self->{totalRotationJTextField}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')))->addComponent($self->{jLabel2}))->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED}, 16, 32767)->addComponent($self->{jPanel1}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')))->addContainerGap()));
        $self->pack();
}


sub jButton1ActionPerformed {
    my ($self, $evt) = @_;
    return $self->SUPER::jButton1ActionPerformed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::jButton1ActionPerformed');
        try {
            $self->{hashMap}->put(("" . (0)), ("" . ($self->{angleIncrementJTextField}->getText())));
            $self->{hashMap}->put(("" . (1)), ("" . ($self->{totalRotationJTextField}->getText())));
            ($self->getParent())->onHashMap($self->{hashMap});
            $self->setVisible(0);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            $self->{logUtil}->putF($commonStrings->{EXCEPTION}, $self, "jButton1ActionPerformed");
            } else { die $jexception; }}
}


sub main {
    my ($class, $args) = @_;
        'java::awt::EventQueue'->invokeLater(do {
            package org::allbinary::graphics::j2me::dialog::RotateJDialog::AnonymousN68780 { our @ISA = ('org::allbinary::thread::ARunnable', 'java::lang::Object');
            

            sub run {
                my ($self) = @_;
                my $dialog = 'org::allbinary::graphics::j2me::dialog::RotateJDialog'->new('javax::swing::JFrame'->new(), 1);
                $dialog->addWindowListener(do {
                    package org::allbinary::graphics::j2me::dialog::RotateJDialog::AnonymousN68879 { our @ISA = ('java::awt::event::WindowAdapter', 'java::lang::Object');
                    

                    sub windowClosing {
                        my ($self, $e) = @_;
                        'java::lang::System'->exit(0);
                    }
                    }
                    my $anonymous = 'org::allbinary::graphics::j2me::dialog::RotateJDialog::AnonymousN68879'->can('new') ? 'org::allbinary::graphics::j2me::dialog::RotateJDialog::AnonymousN68879'->new() : bless({}, 'org::allbinary::graphics::j2me::dialog::RotateJDialog::AnonymousN68879'); $anonymous
                });
                $dialog->setVisible(1);
            }
            }
            my $anonymous = 'org::allbinary::graphics::j2me::dialog::RotateJDialog::AnonymousN68780'->can('new') ? 'org::allbinary::graphics::j2me::dialog::RotateJDialog::AnonymousN68780'->new() : bless({}, 'org::allbinary::graphics::j2me::dialog::RotateJDialog::AnonymousN68780'); $anonymous
        });
}

use java::lang::Object ();
use org::allbinary::thread::ARunnable ();
use java::util::HashMap ();
# lazy: use org::allbinary::gui::dialog::HashMapJDialogListenerInterface ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# use java::awt::EventQueue ();
# use java::awt::Frame ();
# use java::awt::event::ActionEvent ();
# use java::awt::event::ActionListener ();
# use java::awt::event::WindowAdapter ();
# use java::awt::event::WindowEvent ();
# use javax::swing::GroupLayout ();
# use javax::swing::JButton ();
# use javax::swing::JDialog ();
# use javax::swing::JFrame ();
# use javax::swing::JLabel ();
# use javax::swing::JPanel ();
# use javax::swing::JTextField ();
# use javax::swing::LayoutStyle ();
# use javax::swing::WindowConstants ();
use java::lang::System ();

1;

