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

package org::allbinary::logic::visual::dhtml::html::table::HtmlRow;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::visual::dhtml::html::HtmlTag';


sub _init_fields {
    my ($self) = @_;
    $self->{END} = ">";
    $self->{START} = "<tr ";
    $self->{ENDTAG} = "</tr>";
    $self->{numberOfColumns} = 0;
    $self->{before} = undef unless exists $self->{before};
    $self->{after} = undef unless exists $self->{after};
    $self->{htmlCellsVector} = undef unless exists $self->{htmlCellsVector};
}


sub new {
    my ($class, $before, $after) = @_;
    @{$java::lang::Object::jpre{$class}}{'numberOfColumns'} = (0); my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{before} = ("" . $before);
        $self->{after} = ("" . $after);
        $self->{htmlCellsVector} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    return $self;
}


sub addCell {
    my ($self, $htmlCell) = @_;
    return $self->SUPER::addCell(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::addCell');
        $self->{htmlCellsVector}->add($htmlCell);
        (++$self->{numberOfColumns} > 2147483647 && ($self->{numberOfColumns} = -2147483648));
}


sub getNumberOfColumns {
    my ($self) = @_;
    return $self->SUPER::getNumberOfColumns(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getNumberOfColumns');
        return $self->{numberOfColumns};
}


sub toString {
    my ($self) = @_;
    return $self->SUPER::toString(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toString');
        my $stringUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance();
        my $result = $stringUtil->{EMPTY_STRING};
        my $attributeKeys = $self->{otherAttributes}->keySet()->toArray();
        my $attributeSize = scalar(@{$attributeKeys});
        my $cellSize = $self->{htmlCellsVector}->size();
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
        for (my $i = 0; $i < $cellSize; $i++) {
            ($result //= 'null') .= (java::lang::Object::jstring($self->{htmlCellsVector}->get($i)) // 'null');
            ($result //= 'null') .= " ";
        }
        ($result //= 'null') .= ($self->{ENDTAG} // 'null');
        ($result //= 'null') .= ($self->{after} // 'null');
        return $result;
}

use java::lang::Object ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::string::StringUtil ();
use org::allbinary::logic::visual::dhtml::html::HtmlTag ();

1;

