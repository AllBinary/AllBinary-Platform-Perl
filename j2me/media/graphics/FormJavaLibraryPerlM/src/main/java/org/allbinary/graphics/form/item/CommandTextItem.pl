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

package org::allbinary::graphics::form::item::CommandTextItem;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::graphics::form::item::ABTextItem';


sub _init_fields {
    my ($self) = @_;
    $self->{command} = undef unless exists $self->{command};
}


sub new {
    my ($class, $command, $layout, $altText, $backgroundBasicColor, $foregroundBasicColor) = @_;
    my $self = $class->SUPER::new($command->getLabel(), $layout, $altText, $backgroundBasicColor, $foregroundBasicColor);
    _init_fields($self);
        # super(...) made $self above
        $self->{command} = $command;
    return $self;
}


sub isFocusable {
    my ($self) = @_;
    return $self->SUPER::isFocusable(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isFocusable');
        return 1;
}


sub getCommand {
    my ($self) = @_;
    return $self->SUPER::getCommand(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getCommand');
        return $self->{command};
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Command ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
use org::allbinary::graphics::form::item::ABTextItem ();

1;

