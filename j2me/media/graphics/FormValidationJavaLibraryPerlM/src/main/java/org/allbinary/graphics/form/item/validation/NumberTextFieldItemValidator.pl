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
    $self->{min} = 0 unless exists $self->{min};
    $self->{max} = 0 unless exists $self->{max};
    $self->{maxChars} = 0 unless exists $self->{maxChars};
}


sub new {
    my ($class, $textFieldItem, $maxChars, $min, $max) = @_;
    @{$java::lang::Object::jpre{$class}}{'min', 'max', 'maxChars'} = (0, 0, 0); my $self = $class->SUPER::new();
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
        return ($java::lang::Object::jloaded{'org::allbinary::logic::java::bool::BooleanFactory'} // java::lang::Object::jload('org::allbinary::logic::java::bool::BooleanFactory'))->getInstance()->{TRUE};
}


sub toNumberVector {
    my ($self, $value) = @_;
    return $self->SUPER::toNumberVector(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::toNumberVector');
        return ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
}


sub isValid {
    my ($self) = @_;
    return $self->SUPER::isValid(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isValid');
        my $result = ($java::lang::Object::jloaded{'org::allbinary::logic::java::bool::BooleanFactory'} // java::lang::Object::jload('org::allbinary::logic::java::bool::BooleanFactory'))->getInstance()->{TRUE};
        my $string = $self->{textFieldItem}->getString();
        my $textLength = length($string);
        if ($textLength > 0 && $textLength < $self->{maxChars}) {
            try {
                java::lang::Object::jparse_int($self->{textFieldItem}->getString());
            } catch ($jexception) {
                $jexception = java::lang::Throwable::jwrap($jexception);
                if ($jexception->isa('java::lang::NumberFormatException')) { my $e = $jexception;
                $result = ($java::lang::Object::jloaded{'org::allbinary::logic::java::bool::BooleanFactory'} // java::lang::Object::jload('org::allbinary::logic::java::bool::BooleanFactory'))->getInstance()->{FALSE};
                } else { die $jexception; }
        }
        } else {
            if ($textLength < 1) {
                $result = ($java::lang::Object::jloaded{'org::allbinary::logic::java::bool::BooleanFactory'} // java::lang::Object::jload('org::allbinary::logic::java::bool::BooleanFactory'))->getInstance()->{FALSE};
            } elsif ($textLength > $self->{maxChars}) {
                $result = ($java::lang::Object::jloaded{'org::allbinary::logic::java::bool::BooleanFactory'} // java::lang::Object::jload('org::allbinary::logic::java::bool::BooleanFactory'))->getInstance()->{FALSE};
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
        my $label = $self->{textFieldItem}->getLabel();
        my $name = ((length($label) - 2) <= length($label) && (length($label) - 2) >= 0 ? substr($label, 0, (length($label) - 2)) : java::lang::Object::jsubstring($label, 0, (length($label) - 2)));
        my $smallIntegerSingletonFactory = ($java::lang::Object::jloaded{'org::allbinary::logic::math::SmallIntegerSingletonFactory'} // java::lang::Object::jload('org::allbinary::logic::math::SmallIntegerSingletonFactory'))->getInstance();
        my $stringMaker = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        if ($textLength > 0 && $textLength < $self->{maxChars}) {
            try {
                my $number = $smallIntegerSingletonFactory->createInstance(java::lang::Object::jparse_int($self->{textFieldItem}->getString()));
                if (int($number // java::lang::Object::jnpe()) > $self->{min}) {
                    $stringMaker->delete(0, java::lang::Object::jstring_call($stringMaker, 'length'));
                    $list->add(java::lang::Object::jstring($stringMaker->append($name)->append(" is to small")));
                } elsif (int($number // java::lang::Object::jnpe()) > $self->{max}) {
                    $stringMaker->delete(0, java::lang::Object::jstring_call($stringMaker, 'length'));
                    $list->add(java::lang::Object::jstring($stringMaker->append($name)->append(" is to large")));
                }
            } catch ($jexception) {
                $jexception = java::lang::Throwable::jwrap($jexception);
                if ($jexception->isa('java::lang::NumberFormatException')) { my $e = $jexception;
                $stringMaker->delete(0, java::lang::Object::jstring_call($stringMaker, 'length'));
                $list->add(java::lang::Object::jstring($stringMaker->append($name)->append(" is not a number")));
                } else { die $jexception; }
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
# lazy: use org::allbinary::graphics::form::item::ABTextFieldItem ();
use org::allbinary::logic::control::validate::ValidatorBase ();
# lazy: use org::allbinary::logic::java::bool::BooleanFactory ();
# lazy: use org::allbinary::logic::math::SmallIntegerSingletonFactory ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();

1;

