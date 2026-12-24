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

package org::allbinary::graphics::form::FormTypeFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::graphics::form::FormTypeFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{UNK} = "Unknown FormType";
    $self->{NULL_FORM_TYPE} = ($java::lang::Object::jloaded{'org::allbinary::graphics::form::FormType'} // java::lang::Object::jload('org::allbinary::graphics::form::FormType'))->new(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{NULL_STRING});
    $self->{TEMP_HORIZONTAL_FORM} = ($java::lang::Object::jloaded{'org::allbinary::graphics::form::FormType'} // java::lang::Object::jload('org::allbinary::graphics::form::FormType'))->new("TempHorizontal");
    $self->{HORIZONTAL_FORM} = ($java::lang::Object::jloaded{'org::allbinary::graphics::form::FormType'} // java::lang::Object::jload('org::allbinary::graphics::form::FormType'))->new("Horizontal");
    $self->{VERTICAL_CENTER_FORM} = ($java::lang::Object::jloaded{'org::allbinary::graphics::form::FormType'} // java::lang::Object::jload('org::allbinary::graphics::form::FormType'))->new("Vertical");
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::graphics::form::FormTypeFactory::instance;
}


sub getFormType {
    my ($self) = @_;
        my $displayInfo = ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::DisplayInfoSingleton'} // java::lang::Object::jload('org::allbinary::graphics::displayable::DisplayInfoSingleton'))->getInstance();
        my $formType = undef;
        if ($displayInfo->isPortrait()) {
            $formType = $self->{VERTICAL_CENTER_FORM};
        } else {
            $formType = $self->{HORIZONTAL_FORM};
        }
        return $formType;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::graphics::displayable::DisplayInfoSingleton ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::graphics::form::FormType ();

1;

