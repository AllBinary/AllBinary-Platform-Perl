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

package org::allbinary::input::automation::module::generic::configuration::profile::actions::script::RemoveActionScriptItemJPanel;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{genericProfileActionJPanel} = undef unless exists $self->{genericProfileActionJPanel};
    $self->{profileActionScriptConditionInterface} = undef unless exists $self->{profileActionScriptConditionInterface};
    $self->{removeJButton} = undef unless exists $self->{removeJButton};
}


sub new {
    my ($class, $genericProfileActionJPanel, $profileActionScriptConditionInterface) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->initComponents();
        $self->{genericProfileActionJPanel} = $genericProfileActionJPanel;
        $self->{profileActionScriptConditionInterface} = $profileActionScriptConditionInterface;
    return $self;
}


sub initComponents {
    my ($self) = @_;
    return $self->SUPER::initComponents(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::initComponents');
        $self->{removeJButton} = 'javax::swing::JButton'->new();
        $self->setLayout('java::awt::GridLayout'->new());
        $self->{removeJButton}->setText("Remove");
        $self->{removeJButton}->addActionListener(do {
            package org::allbinary::input::automation::module::generic::configuration::profile::actions::script::RemoveActionScriptItemJPanel::AnonymousN66292 { our @ISA = ('java::awt::event::ActionListener', 'java::lang::Object');
            

            sub actionPerformed {
                my ($self, $evt) = @_;
                $self->{jouter}->removeJButtonActionPerformed($evt);
            }
            }
            my $anonymous = 'org::allbinary::input::automation::module::generic::configuration::profile::actions::script::RemoveActionScriptItemJPanel::AnonymousN66292'->can('new') ? 'org::allbinary::input::automation::module::generic::configuration::profile::actions::script::RemoveActionScriptItemJPanel::AnonymousN66292'->new() : bless({}, 'org::allbinary::input::automation::module::generic::configuration::profile::actions::script::RemoveActionScriptItemJPanel::AnonymousN66292'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->add($self->{removeJButton});
}


sub removeJButtonActionPerformed {
    my ($self, $evt) = @_;
    return $self->SUPER::removeJButtonActionPerformed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::removeJButtonActionPerformed');
        my $genericProfileAction = $self->{genericProfileActionJPanel}->getGenericProfileAction();
        if (!defined($genericProfileAction)) {
            $self->{logUtil}->putF("GenericProfileAction was null", $self, "removeJButtonActionPerformed");
            return;
        }
        $genericProfileAction->getGenericProfileActionScript()->removeCondition($self->{profileActionScriptConditionInterface});
        $self->{genericProfileActionJPanel}->updateProfileActionUI();
}

use java::lang::Object ();
# lazy: use org::allbinary::input::automation::actions::script::condition::ProfileActionScriptConditionInterface ();
# lazy: use org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileAction ();
# lazy: use org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionJPanel ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# use java::awt::GridLayout ();
# use java::awt::Panel ();
# use java::awt::event::ActionEvent ();
# use java::awt::event::ActionListener ();
# use javax::swing::JButton ();

1;

