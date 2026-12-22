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

package org::allbinary::logic::visual::dhtml::html::input::HtmlRadioInput;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::visual::dhtml::html::input::HtmlValueInput';


sub _init_fields {
    my ($self) = @_;
    $self->{CHECKED} = "checked";
}


sub new {
    my ($class, $before, $name, $value, $after) = @_;
    my $self = $class->SUPER::new($before, ($java::lang::Object::jloaded{'org::allbinary::logic::visual::dhtml::html::input::HtmlInputData'} // java::lang::Object::jload('org::allbinary::logic::visual::dhtml::html::input::HtmlInputData'))->getInstance()->{RADIO}, $name, $value, $after);
    _init_fields($self);
        # super(...) made $self above
    return $self;
}


sub setSelected {
    my ($self) = @_;
    return $self->SUPER::setSelected(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::setSelected');
        $self->SUPER::addAttribute($self->{CHECKED}, ($java::lang::Object::jloaded{'org::allbinary::logic::java::bool::BooleanFactory'} // java::lang::Object::jload('org::allbinary::logic::java::bool::BooleanFactory'))->getInstance()->{TRUE_STRING});
}

use java::lang::Object ();
# lazy: use org::allbinary::logic::java::bool::BooleanFactory ();
use org::allbinary::logic::visual::dhtml::html::input::HtmlValueInput ();
# lazy: use org::allbinary::logic::visual::dhtml::html::input::HtmlInputData ();

1;

