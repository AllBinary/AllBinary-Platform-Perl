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

package org::allbinary::input::automation::module::game::test::TestModuleFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::input::automation::module::AbstractInputAutomationFactory';

tie our $NAME, 'java::lang::LazyStatic', sub { "Test New Game" . (($org::allbinary::input::automation::module::InputAutomationModuleData::MODULE_NAME_END // java::lang::Object::jstatic('org::allbinary::input::automation::module::InputAutomationModuleData', 'MODULE_NAME_END')) // 'null') };

sub _init_fields {
    my ($self) = @_;
    $self->{blankModuleConfigurationJPanel} = undef unless exists $self->{blankModuleConfigurationJPanel};
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new($NAME, ($java::lang::Object::jloaded{'org::allbinary::input::automation::module::configuration::BlankModuleConfigurationJPanel'} // java::lang::Object::jload('org::allbinary::input::automation::module::configuration::BlankModuleConfigurationJPanel'))->new());
    _init_fields($self);
        # super(...) made $self above
    return $self;
}


sub getName {
    my ($self) = @_;
    return $self->SUPER::getName(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getName');
        return $org::allbinary::input::automation::module::game::test::TestModuleFactory::NAME;
}


sub getConfigurationJPanel {
    my ($self) = @_;
    return $self->SUPER::getConfigurationJPanel(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getConfigurationJPanel');
        return $self->{blankModuleConfigurationJPanel};
}


# throws Exception
sub getInstance {
    my ($self) = @_;
    return $self->SUPER::getInstance(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getInstance');
        return undef;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# use javax::swing::JPanel ();
use org::allbinary::input::automation::module::AbstractInputAutomationFactory ();
use org::allbinary::input::automation::module::InputAutomationModuleData ();
# lazy: use org::allbinary::input::automation::module::configuration::BlankModuleConfigurationJPanel ();
# lazy: use org::allbinary::thread::RunnableInterface ();

1;

