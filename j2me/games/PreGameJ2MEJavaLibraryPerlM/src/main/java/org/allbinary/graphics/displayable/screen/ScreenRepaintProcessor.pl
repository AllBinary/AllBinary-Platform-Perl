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

package org::allbinary::graphics::displayable::screen::ScreenRepaintProcessor;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::canvas::Processor';


sub _init_fields {
    my ($self) = @_;
    $self->{displayable} = undef unless exists $self->{displayable};
}


sub new {
    my ($class, $displayable) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{displayable} = $displayable;
    return $self;
}


# throws Exception
sub process {
    my ($self) = @_;
    return $self->SUPER::process(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::process');
        ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::screen::ScreenRepaintUtil'} // java::lang::Object::jload('org::allbinary::graphics::displayable::screen::ScreenRepaintUtil'))->repaint($self->{displayable});
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Displayable ();
use org::allbinary::canvas::Processor ();
# lazy: use org::allbinary::graphics::displayable::screen::ScreenRepaintUtil ();

1;

