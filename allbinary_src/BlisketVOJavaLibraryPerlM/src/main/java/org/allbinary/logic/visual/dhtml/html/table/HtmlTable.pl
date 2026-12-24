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

package org::allbinary::logic::visual::dhtml::html::table::HtmlTable;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::visual::dhtml::html::HtmlTag';


sub _init_fields {
    my ($self) = @_;
    $self->{END} = ">";
    $self->{START} = "<table ";
    $self->{ENDTAG} = "</table>";
    $self->{CLASS} = "class";
    $self->{DIRECTION} = "dir";
    $self->{ID} = "id";
    $self->{LANG} = "lang";
    $self->{UNITS} = "units";
    $self->{BORDER} = "border";
    $self->{CELLPADDING} = "cellpadding";
    $self->{CELLSPACING} = "cellspacing";
    $self->{COLS} = "cols";
    $self->{FLOAT} = "float";
    $self->{FRAME} = "frame";
    $self->{RULES} = "rules";
    $self->{STYLE} = "style";
    $self->{BORDERCOLLAPSE} = "border-collapse: collapse";
    $self->{numberOfColumns} = 0;
    $self->{before} = undef unless exists $self->{before};
    $self->{border} = undef unless exists $self->{border};
    $self->{cellpadding} = undef unless exists $self->{cellpadding};
    $self->{cellspacing} = undef unless exists $self->{cellspacing};
    $self->{style} = undef unless exists $self->{style};
    $self->{name} = undef unless exists $self->{name};
    $self->{after} = undef unless exists $self->{after};
    $self->{htmlRowsVector} = undef unless exists $self->{htmlRowsVector};
}


sub new {
    my ($class, $before, $cellpadding, $cellspacing, $after) = @_;
    @{$java::lang::Object::jpre{$class}}{'numberOfColumns'} = (0); my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{before} = $before;
        $self->{cellpadding} = $cellpadding;
        $self->{cellspacing} = $cellspacing;
        $self->{after} = $after;
        $self->{htmlRowsVector} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        $self->addAttribute($self->{BORDER}, ($java::lang::Object::jloaded{'org::allbinary::string::CommonPhoneStrings'} // java::lang::Object::jload('org::allbinary::string::CommonPhoneStrings'))->getInstance()->{ZERO});
        $self->addAttribute($self->{CELLPADDING}, $self->{cellpadding});
        $self->addAttribute($self->{CELLSPACING}, $self->{cellspacing});
        $self->addAttribute($self->{STYLE}, $self->{BORDERCOLLAPSE});
    return $self;
}


sub addRow {
    my ($self, $htmlRow) = @_;
    return $self->SUPER::addRow(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::addRow');
        if ((0 + $self->{numberOfColumns}) < $htmlRow->getNumberOfColumns()) {
            $self->{numberOfColumns} = $htmlRow->getNumberOfColumns();
        }
        $self->{htmlRowsVector}->add($htmlRow);
}


sub toString {
    my ($self) = @_;
    return $self->SUPER::toString(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toString');
        my $stringUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance();
        my $result = $stringUtil->{EMPTY_STRING};
        my $attributeKeys = $self->{otherAttributes}->keySet()->toArray();
        $result = $self->{before};
        ($result //= 'null') .= ($self->{START} // 'null');
        ($result //= 'null') .= " ";
        for (my $i = 0; $i < scalar(@{$attributeKeys}); $i++) {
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
        my $size = $self->{htmlRowsVector}->size();
        for (my $i = 0; $i < $size; $i++) {
            ($result //= 'null') .= (java::lang::Object::jstring($self->{htmlRowsVector}->get($i)) // 'null');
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
# lazy: use org::allbinary::string::CommonPhoneStrings ();

1;

