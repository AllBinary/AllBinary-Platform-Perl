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

package org::allbinary::logic::visual::dhtml::html::table::HtmlCell;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::visual::dhtml::html::HtmlTag';


sub _init_fields {
    my ($self) = @_;
    $self->{END} = ">";
    $self->{START} = "<td ";
    $self->{ENDTAG} = "</td>";
    $self->{HEIGHT} = "height";
    $self->{WIDTH} = "width";
    $self->{height} = undef unless exists $self->{height};
    $self->{width} = undef unless exists $self->{width};
    $self->{before} = undef unless exists $self->{before};
    $self->{body} = undef unless exists $self->{body};
    $self->{after} = undef unless exists $self->{after};
}


sub new {
    my ($class, $before, $width, $height, $after) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{before} = ("" . $before);
        $self->{after} = ("" . $after);
        $self->{height} = ("" . $height);
        $self->{width} = ("" . $width);
        $self->addAttribute($self->{HEIGHT}, $self->{height});
        $self->addAttribute($self->{WIDTH}, $self->{width});
    return $self;
}


sub addText {
    my ($self, $body) = @_;
    return $self->SUPER::addText(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::addText');
        $self->{body} = $body;
}


sub toString {
    my ($self) = @_;
    return $self->SUPER::toString(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toString');
        my $stringUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance();
        my $result = $stringUtil->{EMPTY_STRING};
        my $attributeKeys = $self->{otherAttributes}->keySet()->toArray();
        my $attributeSize = scalar(@{$attributeKeys});
        $result = $self->{before};
        ($result //= 'null') .= ($self->{START} // 'null');
        ($result //= 'null') .= " ";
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
        ($result //= 'null') .= ($self->{body} // 'null');
        ($result //= 'null') .= ($self->{ENDTAG} // 'null');
        ($result //= 'null') .= ($self->{after} // 'null');
        return $result;
}

use java::lang::Object ();
# lazy: use org::allbinary::logic::string::StringUtil ();
use org::allbinary::logic::visual::dhtml::html::HtmlTag ();

1;

