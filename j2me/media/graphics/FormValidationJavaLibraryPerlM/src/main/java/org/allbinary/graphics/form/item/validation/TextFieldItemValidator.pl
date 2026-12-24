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

package org::allbinary::graphics::form::item::validation::TextFieldItemValidator;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::control::validate::ValidatorBase';


sub _init_fields {
    my ($self) = @_;
    $self->{textFieldItem} = undef unless exists $self->{textFieldItem};
    $self->{min} = 0 unless exists $self->{min};
    $self->{max} = 0 unless exists $self->{max};
    $self->{allowOnEmpty} = 0 unless exists $self->{allowOnEmpty};
}


sub new {
    my ($class, $textFieldItem, $min, $max, $allowOnEmpty) = @_;
    @{$java::lang::Object::jpre{$class}}{'min', 'max', 'allowOnEmpty'} = (0, 0, 0); my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{textFieldItem} = $textFieldItem;
        $self->{min} = $min;
        $self->{max} = $max;
        $self->{allowOnEmpty} = $allowOnEmpty;
    return $self;
}


sub isValid {
    my ($self) = @_;
    return $self->SUPER::isValid(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isValid');
        my $booleanFactory = ($java::lang::Object::jloaded{'org::allbinary::logic::java::bool::BooleanFactory'} // java::lang::Object::jload('org::allbinary::logic::java::bool::BooleanFactory'))->getInstance();
        my $result = $booleanFactory->{TRUE};
        my $string = $self->{textFieldItem}->getString();
        my $textLength = length($string);
        if (($textLength == 0 && $self->{allowOnEmpty}) || $textLength > $self->{min} && $textLength < $self->{max}) {
        } else {
            if ($textLength < $self->{min}) {
                $result = $booleanFactory->{FALSE};
            } elsif ($textLength > $self->{max}) {
                $result = $booleanFactory->{FALSE};
            }
        }
        return $result;
}


sub toList {
    my ($self) = @_;
    return $self->SUPER::toList(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toList');
        my $list = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        my $string = $self->{textFieldItem}->getString();
        my $textLength = length($string);
        if ($textLength > $self->{min} && $textLength < $self->{max}) {
        } else {
            my $label = $self->{textFieldItem}->getLabel();
            my $name = ((length($label) - 2) <= length($label) && (length($label) - 2) >= 0 ? substr($label, 0, (length($label) - 2)) : java::lang::Object::jsubstring($label, 0, (length($label) - 2)));
            if ($textLength < $self->{min}) {
                $list->add(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($name)->append(" is to short")));
            } elsif ($textLength > $self->{max}) {
                $list->add(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($name)->append(" is to long")));
            }
        }
        return $list;
}

use java::lang::Object ();
# lazy: use org::allbinary::graphics::form::item::ABTextFieldItem ();
use org::allbinary::logic::control::validate::ValidatorBase ();
# lazy: use org::allbinary::logic::java::bool::BooleanFactory ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();

1;

