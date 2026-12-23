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

package org::allbinary::graphics::j2me::dialog::NewWorkAreaJDialog;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{parent} = undef unless exists $self->{parent};
    $self->{dimension} = undef unless exists $self->{dimension};
    $self->{xSizeJTextField} = undef unless exists $self->{xSizeJTextField};
    $self->{ySizeJTextField} = undef unless exists $self->{ySizeJTextField};
    $self->{nameJTextField} = undef unless exists $self->{nameJTextField};
}


sub new {
    my ($class, $parent, $modal, $dimension, $newName) = @_;
    my $self = $class->SUPER::new($parent, $modal);
    _init_fields($self);
        # super(...) made $self above
        try {
            $self->initComponents();
            $self->{parent} = $parent;
            $self->{xSizeJTextField} = 'javax::swing::JTextField'->new("12");
            $self->{ySizeJTextField} = 'javax::swing::JTextField'->new("12");
            $self->{nameJTextField} = 'javax::swing::JTextField'->new($newName);
            $self->{dimension} = $dimension;
            my $submitButton = 'javax::swing::JButton'->new("Ok");
            $submitButton->addActionListener(do {
                package org::allbinary::graphics::j2me::dialog::NewWorkAreaJDialog::AnonymousN66406 { our @ISA = ('java::awt::event::ActionListener', 'java::lang::Object');
                

                sub actionPerformed {
                    my ($self, $evt) = @_;
                    try {
                        $self->{jouter}->disposeNewDialog();
                    } catch ($jexception) {
                        $jexception = java::lang::Throwable::jwrap($jexception);
                        if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
                        } else { die $jexception; }
            }
                }
                }
                my $anonymous = 'org::allbinary::graphics::j2me::dialog::NewWorkAreaJDialog::AnonymousN66406'->can('new') ? 'org::allbinary::graphics::j2me::dialog::NewWorkAreaJDialog::AnonymousN66406'->new() : bless({}, 'org::allbinary::graphics::j2me::dialog::NewWorkAreaJDialog::AnonymousN66406'); $anonymous->{jouter} = $self; $anonymous
            });
            $self->setSize(150, 100);
            $self->getContentPane()->setLayout('java::awt::GridLayout'->new(5, 2));
            $self->getContentPane()->add('javax::swing::JLabel'->new("Please enter"));
            $self->getContentPane()->add('javax::swing::JLabel'->new(" the size."));
            $self->getContentPane()->add('javax::swing::JLabel'->new("Name:"));
            $self->getContentPane()->add($self->{nameJTextField});
            $self->getContentPane()->add('javax::swing::JLabel'->new("X: "));
            $self->getContentPane()->add($self->{xSizeJTextField});
            $self->getContentPane()->add('javax::swing::JLabel'->new("Y: "));
            $self->getContentPane()->add($self->{ySizeJTextField});
            $self->getContentPane()->add($submitButton);
            $self->show();
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            die $e;
            } else { die $jexception; }}
    return $self;
}


# throws Exception
sub disposeNewDialog {
    my ($self) = @_;
    return $self->SUPER::disposeNewDialog(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::disposeNewDialog');
        try {
            my $canvasWidth = $self->{xSizeJTextField}->getText();
            my $canvasHeight = $self->{ySizeJTextField}->getText();
            my $newName = $self->{nameJTextField}->getText();
            if (!defined($newName)) {
                die ($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::GraphicsException'} // java::lang::Object::jload('org::allbinary::graphics::j2me::GraphicsException'))->_new3_1("No Name", $self, "disposeNewDialog");
            }
            my $workAreaJPanel = ($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::workarea::WorkAreaJPanel'} // java::lang::Object::jload('org::allbinary::graphics::j2me::workarea::WorkAreaJPanel'))->new($newName, do { my $jc = $self->{dimension}; $jc }, int($canvasWidth // java::lang::Object::jnpe()), int($canvasHeight // java::lang::Object::jnpe()));
            $workAreaJPanel->setLayout('java::awt::GridLayout'->new(1, 1));
            $self->{parent}->add($workAreaJPanel);
            $self->dispose();
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            die $e;
            } else { die $jexception; }}
}


sub initComponents {
    my ($self) = @_;
    return $self->SUPER::initComponents(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::initComponents');
        $self->addWindowListener(do {
            package org::allbinary::graphics::j2me::dialog::NewWorkAreaJDialog::AnonymousN67645 { our @ISA = ('java::awt::event::WindowAdapter', 'java::lang::Object');
            

            sub windowClosing {
                my ($self, $evt) = @_;
                $self->{jouter}->closeDialog($evt);
            }
            }
            my $anonymous = 'org::allbinary::graphics::j2me::dialog::NewWorkAreaJDialog::AnonymousN67645'->can('new') ? 'org::allbinary::graphics::j2me::dialog::NewWorkAreaJDialog::AnonymousN67645'->new() : bless({}, 'org::allbinary::graphics::j2me::dialog::NewWorkAreaJDialog::AnonymousN67645'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->pack();
}


sub closeDialog {
    my ($self, $evt) = @_;
    return $self->SUPER::closeDialog(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::closeDialog');
        $self->setVisible(0);
        $self->dispose();
}


sub main {
    my ($class, $args) = @_;
        try {
            'org::allbinary::graphics::j2me::dialog::NewWorkAreaJDialog'->new(($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::MyFrame'} // java::lang::Object::jload('org::allbinary::graphics::j2me::MyFrame'))->new(), 1, 'java::awt::Dimension'->new(100, 100), "testing")->show();
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            } else { die $jexception; }}
}

use java::lang::Object ();
# use java::awt::Dimension ();
# use java::awt::GridLayout ();
# use java::awt::event::ActionEvent ();
# use java::awt::event::ActionListener ();
# use javax::swing::JTextField ();
# use javax::swing::JButton ();
# use javax::swing::JLabel ();
# lazy: use org::allbinary::graphics::j2me::GraphicsException ();
# lazy: use org::allbinary::graphics::j2me::MyFrame ();
# lazy: use org::allbinary::graphics::j2me::workarea::WorkAreaJPanel ();
# lazy: use org::allbinary::graphics::j2me::workarea::WorkAreaJPanelInterface ();
# use java::awt::Frame ();
# use java::awt::event::WindowAdapter ();
# use java::awt::event::WindowEvent ();
# use javax::swing::JDialog ();

1;

