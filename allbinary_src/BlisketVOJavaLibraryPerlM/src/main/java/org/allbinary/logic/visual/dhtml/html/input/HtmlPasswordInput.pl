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

package org::allbinary::logic::visual::dhtml::html::input::HtmlPasswordInput;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::visual::dhtml::html::input::HtmlLengthInput';



sub new {
    my ($class, $before, $name, $value, $after) = @_;
    my $self = $class->SUPER::new($before, ($java::lang::Object::jloaded{'org::allbinary::logic::visual::dhtml::html::input::HtmlInputData'} // java::lang::Object::jload('org::allbinary::logic::visual::dhtml::html::input::HtmlInputData'))->getInstance()->{PASSWORD}, $name, $value, $after);
        # super(...) made $self above
        $self->setSize(32);
        $self->setMaxLength(128);
    return $self;
}

use java::lang::Object ();
use org::allbinary::logic::visual::dhtml::html::input::HtmlLengthInput ();
# lazy: use org::allbinary::logic::visual::dhtml::html::input::HtmlInputData ();

1;

