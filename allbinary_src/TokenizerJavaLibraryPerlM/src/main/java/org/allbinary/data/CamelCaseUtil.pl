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

package org::allbinary::data::CamelCaseUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::data::CamelCaseUtil'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{commonSeps} = 'org::allbinary::string::CommonSeps'->getInstance();
}

sub new {
    my ($class) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::data::CamelCaseUtil::instance;
}


# throws Exception
sub getAsCamelCase {
    my ($self, $string, $stringBuilder) = @_;
        my $stringValidationUtil = 'org::allbinary::logic::string::StringValidationUtil'->getInstance();
        $stringBuilder->delete(0, java::lang::Object::jstring_call($stringBuilder, 'length'));
        my $list = 'org::allbinary::util::BasicArrayListD'->new();
        my $tokenizer = 'org::allbinary::logic::string::tokens::Tokenizer'->new($self->{commonSeps}->{UNDERSCORE});
        $tokenizer->getTokensFromString($string, $list);
        my $size = $list->size();
        my $word = undef;
        for (my $i = 0; $i < $size; $i++) {
            $word = $list->get($i);
            $word = ($stringValidationUtil->isEmpty($word) ? $word : java::lang::Object::jstring('org::allbinary::logic::string::StringMaker'->new()->appendchar(uc(substr($word, 0, 1)))->append(lc(substr($word, 1)))));
            $stringBuilder->append($word);
        }
        return java::lang::Object::jstring($stringBuilder);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use org::allbinary::logic::string::StringMaker ();
use org::allbinary::logic::string::StringUtil ();
use org::allbinary::logic::string::StringValidationUtil ();
use org::allbinary::logic::string::tokens::Tokenizer ();
use org::allbinary::string::CommonSeps ();
use org::allbinary::util::BasicArrayList ();
use org::allbinary::util::BasicArrayListD ();

1;

