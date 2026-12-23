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

package org::allbinary::logic::visual::dhtml::html::input::HtmlInput;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::visual::dhtml::html::HtmlTag';


sub _init_fields {
    my ($self) = @_;
    $self->{END} = ">";
    $self->{STARTINPUT} = "<INPUT ";
    $self->{ENDINPUT} = "</INPUT>";
    $self->{TYPE} = "TYPE=\"";
    $self->{NAME} = "NAME=\"";
    $self->{before} = undef unless exists $self->{before};
    $self->{type} = undef unless exists $self->{type};
    $self->{name} = undef unless exists $self->{name};
    $self->{after} = undef unless exists $self->{after};
}


sub new {
    my ($class, $before, $type, $name, $after) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{before} = $before;
        $self->{type} = $type;
        $self->{name} = $name;
        $self->{after} = $after;
    return $self;
}


sub toString {
    my ($self) = @_;
    return $self->SUPER::toString(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toString');
        my $stringUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance();
        my $result = $stringUtil->{EMPTY_STRING};
        my $attributeKeys = $self->{otherAttributes}->keySet()->toArray();
        my $attributeSize = scalar(@{$attributeKeys});
        $result = $self->{before};
        ($result //= 'null') .= ($self->{STARTINPUT} // 'null');
        ($result //= 'null') .= ($self->{TYPE} // 'null');
        ($result //= 'null') .= ($self->{type} // 'null');
        ($result //= 'null') .= "\" ";
        ($result //= 'null') .= ($self->{NAME} // 'null');
        ($result //= 'null') .= ($self->{name} // 'null');
        ($result //= 'null') .= "\" ";
        for (my $i = 0; $i < $attributeSize; $i++) {
            my $key = $attributeKeys->[$i];
            my $value = $self->{otherAttributes}->get($key);
            if (defined($value) && ($value cmp $stringUtil->{EMPTY_STRING}) != 0) {
                ($result //= 'null') .= ($key // 'null');
                ($result //= 'null') .= "=\"";
                ($result //= 'null') .= ($value // 'null');
                ($result //= 'null') .= "\" ";
            }
        }
        ($result //= 'null') .= ($self->{END} // 'null');
        ($result //= 'null') .= ($self->{ENDINPUT} // 'null');
        ($result //= 'null') .= ($self->{after} // 'null');
        return $result;
}

use java::lang::Object ();
# lazy: use org::allbinary::logic::string::StringUtil ();
use org::allbinary::logic::visual::dhtml::html::HtmlTag ();

1;

