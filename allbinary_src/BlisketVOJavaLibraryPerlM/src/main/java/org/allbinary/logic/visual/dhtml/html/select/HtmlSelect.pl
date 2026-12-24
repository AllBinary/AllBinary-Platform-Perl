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

package org::allbinary::logic::visual::dhtml::html::select::HtmlSelect;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::visual::dhtml::html::HtmlTag';


sub _init_fields {
    my ($self) = @_;
    $self->{END} = ">";
    $self->{STARTSELECT} = "<SELECT ";
    $self->{ENDSELECT} = "</SELECT>";
    $self->{SIZE} = "SIZE=\"";
    $self->{NAME} = "NAME=\"";
    $self->{STARTOPTION} = "<OPTION";
    $self->{SELETED} = "SELECTED";
    $self->{ENDOPTION} = "</OPTION>";
    $self->{before} = undef unless exists $self->{before};
    $self->{name} = undef unless exists $self->{name};
    $self->{after} = undef unless exists $self->{after};
    $self->{size} = undef unless exists $self->{size};
    $self->{selected} = undef unless exists $self->{selected};
    $self->{options} = undef unless exists $self->{options};
    $self->{multiple} = "multiple";
    $self->{isMultipleSelect} = 0;
}


sub new {
    my ($class, $before, $size, $name, $after) = @_;
    @{$java::lang::Object::jpre{$class}}{'isMultipleSelect'} = (0); my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{before} = $before;
        $self->{size} = $size;
        $self->{name} = $name;
        $self->{after} = $after;
        $self->{options} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    return $self;
}


sub addOption {
    my ($self, $key) = @_;
    return $self->SUPER::addOption(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::addOption');
        $self->{options}->add($key);
}


sub addOptions {
    my ($self, $fileName) = @_;
    return $self->SUPER::addOptions(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::addOptions');
        try {
            my $lineReader = ($java::lang::Object::jloaded{'org::allbinary::logic::io::LineReader'} // java::lang::Object::jload('org::allbinary::logic::io::LineReader'))->new($fileName);
            while ($lineReader->hasNext()) {
                my $option = $lineReader->next();
                $self->addOption($option);
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->addOption("Error");
            } else { die $jexception; }}
}


sub setSelected {
    my ($self, $selected) = @_;
    return $self->SUPER::setSelected(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setSelected');
        $self->{selected} = $selected;
}


sub isMultiple {
    my ($self) = @_;
    return $self->SUPER::isMultiple(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isMultiple');
        return $self->{isMultipleSelect};
}


sub setMultiple {
    my ($self, $value) = @_;
    return $self->SUPER::setMultiple(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setMultiple');
        $self->{isMultipleSelect} = $value;
}


sub getOptions {
    my ($self) = @_;
    return $self->SUPER::getOptions(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getOptions');
        my $stringUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance();
        my $result = $stringUtil->{EMPTY_STRING};
        my $optionsArray = $self->{options}->toArray();
        my $optionsSize = scalar(@{$optionsArray});
        for (my $i = 0; $i < $optionsSize; $i++) {
            my $value = $optionsArray->[$i];
            if (defined($value) && ($value cmp $stringUtil->{EMPTY_STRING}) != 0) {
                ($result //= 'null') .= ($self->{STARTOPTION} // 'null');
                ($result //= 'null') .= ($self->{END} // 'null');
                ($result //= 'null') .= ($value // 'null');
                ($result //= 'null') .= ($self->{ENDOPTION} // 'null');
            }
        }
        return $result;
}


sub toString {
    my ($self) = @_;
    return $self->SUPER::toString(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toString');
        my $stringUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance();
        my $result = $stringUtil->{EMPTY_STRING};
        my $attributeKeys = $self->{otherAttributes}->keySet()->toArray();
        my $attributeSize = scalar(@{$attributeKeys});
        $result = $self->{before};
        ($result //= 'null') .= ($self->{STARTSELECT} // 'null');
        ($result //= 'null') .= ($self->{NAME} // 'null');
        ($result //= 'null') .= ($self->{name} // 'null');
        ($result //= 'null') .= "\" ";
        ($result //= 'null') .= ($self->{SIZE} // 'null');
        ($result //= 'null') .= ($self->{size} // 'null');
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
        if ($self->isMultiple()) {
            ($result //= 'null') .= " " . ($self->{multiple} // 'null') . " ";
        }
        ($result //= 'null') .= ($self->{END} // 'null');
        ($result //= 'null') .= ($self->getOptions() // 'null');
        ($result //= 'null') .= ($self->{ENDSELECT} // 'null');
        ($result //= 'null') .= ($self->{after} // 'null');
        return $result;
}

use java::lang::Object ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::io::LineReader ();
# lazy: use org::allbinary::logic::string::StringUtil ();
use org::allbinary::logic::visual::dhtml::html::HtmlTag ();

1;

