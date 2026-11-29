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

package org::allbinary::graphics::form::item::validation::NumberTextFieldItemValidator;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::control::validate::ValidatorBase';


sub _init_fields {
    my ($self) = @_;
    $self->{textFieldItem} = undef unless exists $self->{textFieldItem};
    $self->{min} = undef unless exists $self->{min};
    $self->{max} = undef unless exists $self->{max};
    $self->{maxChars} = undef unless exists $self->{maxChars};
}


sub new {
    my ($class, $textFieldItem, $maxChars, $min, $max) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{textFieldItem} = $textFieldItem;
        $self->{min} = $min;
        $self->{max} = $max;
        $self->{maxChars} = $maxChars;
    return $self;
}


sub isNumberValid {
    my ($self, $value) = @_;
    return $self->SUPER::isNumberValid(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::isNumberValid');
        return 'org::allbinary::logic::java::bool::BooleanFactory'->getInstance()->{TRUE};
}


sub toNumberVector {
    my ($self, $value) = @_;
    return $self->SUPER::toNumberVector(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::toNumberVector');
        return 'org::allbinary::util::BasicArrayListD'->new();
}


sub isValid {
    my ($self) = @_;
    return $self->SUPER::isValid(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isValid');
        my $result = 'org::allbinary::logic::java::bool::BooleanFactory'->getInstance()->{TRUE};
        my $string = $self->{textFieldItem}->getString();
        my $textLength = length($string);
        if ($textLength > 0 && $textLength < $self->{maxChars}) {
            try {
                java::lang::Object::jparse_int($self->{textFieldItem}->getString());
            } catch ($e) {
                $result = 'org::allbinary::logic::java::bool::BooleanFactory'->getInstance()->{FALSE};
            }
        } else {
            if ($textLength < 1) {
                $result = 'org::allbinary::logic::java::bool::BooleanFactory'->getInstance()->{FALSE};
            } elsif ($textLength > $self->{maxChars}) {
                $result = 'org::allbinary::logic::java::bool::BooleanFactory'->getInstance()->{FALSE};
            }
        }
        return $result;
}


sub toList {
    my ($self) = @_;
    return $self->SUPER::toList(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toList');
        my $list = 'org::allbinary::util::BasicArrayListD'->new();
        my $string = $self->{textFieldItem}->getString();
        my $textLength = length($string);
        my $label = $self->{textFieldItem}->getLabel();
        my $name = substr($label, 0, (length($label) - 2) - (0));
        my $smallIntegerSingletonFactory = 'org::allbinary::logic::math::SmallIntegerSingletonFactory'->getInstance();
        my $stringMaker = 'org::allbinary::logic::string::StringMaker'->new();
        if ($textLength > 0 && $textLength < $self->{maxChars}) {
            try {
                my $number = $smallIntegerSingletonFactory->createInstance(java::lang::Object::jparse_int($self->{textFieldItem}->getString()));
                if (int($number) > $self->{min}) {
                    $stringMaker->delete(0, java::lang::Object::jstring_call($stringMaker, 'length'));
                    $list->add(java::lang::Object::jstring($stringMaker->append($name)->append(" is to small")));
                } elsif (int($number) > $self->{max}) {
                    $stringMaker->delete(0, java::lang::Object::jstring_call($stringMaker, 'length'));
                    $list->add(java::lang::Object::jstring($stringMaker->append($name)->append(" is to large")));
                }
            } catch ($e) {
                $stringMaker->delete(0, java::lang::Object::jstring_call($stringMaker, 'length'));
                $list->add(java::lang::Object::jstring($stringMaker->append($name)->append(" is not a number")));
            }
        } else {
            if ($textLength < 1) {
                $stringMaker->delete(0, java::lang::Object::jstring_call($stringMaker, 'length'));
                $list->add(java::lang::Object::jstring($stringMaker->append($name)->append(" is to short")));
            } elsif ($textLength > $self->{maxChars}) {
                $stringMaker->delete(0, java::lang::Object::jstring_call($stringMaker, 'length'));
                $list->add(java::lang::Object::jstring($stringMaker->append($name)->append(" is to long")));
            }
        }
        return $list;
}

use java::lang::Object ();
use org::allbinary::graphics::form::item::ABTextFieldItem ();
use org::allbinary::logic::control::validate::ValidatorBase ();
use org::allbinary::logic::java::bool::BooleanFactory ();
use org::allbinary::logic::math::SmallIntegerSingletonFactory ();
use org::allbinary::logic::string::StringMaker ();
use org::allbinary::util::BasicArrayList ();
use org::allbinary::util::BasicArrayListD ();

1;

