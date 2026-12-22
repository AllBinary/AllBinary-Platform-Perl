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

package org::allbinary::gui::dialog::FileJDialog;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{finishedListenerInterface} = undef unless exists $self->{finishedListenerInterface};
    $self->{jFileChooser1} = undef unless exists $self->{jFileChooser1};
}

sub new {
    my ($class, @arguments) = @_;
    return _new0($class, @arguments) if scalar(@arguments) == 0;
    return _new2($class, @arguments) if scalar(@arguments) == 2;
    die "No constructor of FileJDialog takes " . scalar(@arguments) . " arguments";
}


sub _new0 {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        # super(...) made $self above
        $self->initComponents();
        $self->getJFileChooser1()->setMultiSelectionEnabled(1);
    return $self;
}


sub _new2 {
    my ($class, $parent, $modal) = @_;
    my $self = $class->SUPER::new($parent, $modal);
    _init_fields($self);
        # super(...) made $self above
        $self->initComponents();
        $self->getJFileChooser1()->setMultiSelectionEnabled(1);
    return $self;
}


sub addFinishedListener {
    my ($self, $finishedListenerInterface) = @_;
    return $self->SUPER::addFinishedListener(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::addFinishedListener');
        $self->{finishedListenerInterface} = $finishedListenerInterface;
}


sub initComponents {
    my ($self) = @_;
    return $self->SUPER::initComponents(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::initComponents');
        $self->{jFileChooser1} = 'javax::swing::JFileChooser'->new();
        $self->setDefaultCloseOperation(($javax::swing::WindowConstants::DISPOSE_ON_CLOSE // java::lang::Object::jstatic('javax::swing::WindowConstants', 'DISPOSE_ON_CLOSE')));
        $self->{jFileChooser1}->addActionListener(do {
            package org::allbinary::gui::dialog::FileJDialog::AnonymousN66319 { our @ISA = ('java::awt::event::ActionListener', 'java::lang::Object');
            

            sub actionPerformed {
                my ($self, $evt) = @_;
                $self->{jouter}->jFileChooser1ActionPerformed($evt);
            }
            }
            my $anonymous = 'org::allbinary::gui::dialog::FileJDialog::AnonymousN66319'->can('new') ? 'org::allbinary::gui::dialog::FileJDialog::AnonymousN66319'->new() : bless({}, 'org::allbinary::gui::dialog::FileJDialog::AnonymousN66319'); $anonymous->{jouter} = $self; $anonymous
        });
        my $layout = 'org::jdesktop::layout::GroupLayout'->new($self->getContentPane());
        $self->getContentPane()->setLayout($layout);
        $layout->setHorizontalGroup($layout->createParallelGroup(($org::jdesktop::layout::GroupLayout::LEADING // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'LEADING')))->add(($org::jdesktop::layout::GroupLayout::TRAILING // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'TRAILING')), $layout->createSequentialGroup()->addContainerGap(($org::jdesktop::layout::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'DEFAULT_SIZE')), 32767)->add($self->{jFileChooser1}, ($org::jdesktop::layout::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'PREFERRED_SIZE')), ($org::jdesktop::layout::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'DEFAULT_SIZE')), ($org::jdesktop::layout::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'PREFERRED_SIZE')))->addContainerGap()));
        $layout->setVerticalGroup($layout->createParallelGroup(($org::jdesktop::layout::GroupLayout::LEADING // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'LEADING')))->add($layout->createSequentialGroup()->addContainerGap()->add($self->{jFileChooser1}, ($org::jdesktop::layout::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'PREFERRED_SIZE')), 357, ($org::jdesktop::layout::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'PREFERRED_SIZE')))->addContainerGap(($org::jdesktop::layout::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('org::jdesktop::layout::GroupLayout', 'DEFAULT_SIZE')), 32767)));
        $self->pack();
}


sub jFileChooser1ActionPerformed {
    my ($self, $evt) = @_;
    return $self->SUPER::jFileChooser1ActionPerformed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::jFileChooser1ActionPerformed');
        $self->{logUtil}->putF("Starting Action Command: " . ($evt->getActionCommand() // 'null'), $self, "ActionPerformed");
        my $files = $self->getJFileChooser1()->getSelectedFiles();
        if (java::lang::Object::jsame($evt->getActionCommand(), $self->getJFileChooser1()->{CANCEL_SELECTION})
            ) {
            $self->setVisible(0);
        }
        if (java::lang::Object::jsame($evt->getActionCommand(), $self->getJFileChooser1()->{APPROVE_SELECTION})
            ) {
            if (defined($files) && scalar(@{$files}) > 0) {
                $self->{finishedListenerInterface}->onFiles($files);
            }
        }
}


sub main {
    my ($class, $args) = @_;
        'java::awt::EventQueue'->invokeLater(do {
            package org::allbinary::gui::dialog::FileJDialog::AnonymousN67352 { our @ISA = ('org::allbinary::thread::ARunnable', 'java::lang::Object');
            

            sub run {
                my ($self) = @_;
                'org::allbinary::gui::dialog::FileJDialog'->new('javax::swing::JFrame'->new(), 1)->setVisible(1);
            }
            }
            my $anonymous = 'org::allbinary::gui::dialog::FileJDialog::AnonymousN67352'->can('new') ? 'org::allbinary::gui::dialog::FileJDialog::AnonymousN67352'->new() : bless({}, 'org::allbinary::gui::dialog::FileJDialog::AnonymousN67352'); $anonymous
        });
}


sub getJFileChooser1 {
    my ($self) = @_;
    return $self->SUPER::getJFileChooser1(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getJFileChooser1');
        return $self->{jFileChooser1};
}


sub setJFileChooser1 {
    my ($self, $jFileChooser1) = @_;
    return $self->SUPER::setJFileChooser1(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setJFileChooser1');
        $self->{jFileChooser1} = $jFileChooser1;
}

use java::lang::Object ();
use org::allbinary::thread::ARunnable ();
use java::io::File ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# use java::awt::EventQueue ();
# use java::awt::Frame ();
# use java::awt::event::ActionEvent ();
# use java::awt::event::ActionListener ();
# use javax::swing::JDialog ();
# use javax::swing::JFileChooser ();
# use javax::swing::JFrame ();
# use javax::swing::WindowConstants ();
use org::jdesktop::layout::GroupLayout ();

1;

