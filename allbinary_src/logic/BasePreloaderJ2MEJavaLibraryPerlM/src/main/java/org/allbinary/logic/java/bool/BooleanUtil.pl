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

package org::allbinary::logic::java::bool::BooleanUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::logic::java::bool::BooleanUtil'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{tsUtil} = ($java::lang::Object::jloaded{'org::allbinary::TsUtil'} // java::lang::Object::jload('org::allbinary::TsUtil'))->getInstance();
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::logic::java::bool::BooleanUtil::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


# throws Exception
sub getFromString {
    my ($self, $booleanString) = @_;
        my $stringValidationUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance();
        my $booleanFactory = ($java::lang::Object::jloaded{'org::allbinary::logic::java::bool::BooleanFactory'} // java::lang::Object::jload('org::allbinary::logic::java::bool::BooleanFactory'))->getInstance();
        if ($stringValidationUtil->isEmpty($booleanString)) {
            return 0;
        }
        my $booleanStringLowerCase = lc($booleanString);
        if ($self->{tsUtil}->compareTo($booleanStringLowerCase, $booleanFactory->{TRUE_STRING}) == 0) {
            return 1;
        } elsif ($self->{tsUtil}->compareTo($booleanStringLowerCase, $booleanFactory->{FALSE_STRING}) == 0) {
            return 0;
        } else {
            die java::lang::Throwable::jnew('java::lang::Exception', "Invalid booleanString - Must be true or false");
        }
}


# throws Exception
sub isStringBoolean {
    my ($self, $booleanString) = @_;
        my $booleanFactory = ($java::lang::Object::jloaded{'org::allbinary::logic::java::bool::BooleanFactory'} // java::lang::Object::jload('org::allbinary::logic::java::bool::BooleanFactory'))->getInstance();
        my $booleanStringLowerCase = lc($booleanString);
        if (($booleanStringLowerCase cmp $booleanFactory->{TRUE_STRING}) == 0 || ($booleanStringLowerCase cmp $booleanFactory->{FALSE_STRING}) == 0) {
            return 1;
        }
        return 0;
}


sub toStringFromBooleanArray {
    my ($self, $booleanArray) = @_;
        my $stringMaker = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        my $size = scalar(@{$booleanArray});
        for (my $index = 0; $index < $size; $index++) {
            $stringMaker->appendboolean($booleanArray->[$index]);
        }
        return java::lang::Object::jstring($stringMaker);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::TsUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringValidationUtil ();
# lazy: use org::allbinary::logic::java::bool::BooleanFactory ();

1;

