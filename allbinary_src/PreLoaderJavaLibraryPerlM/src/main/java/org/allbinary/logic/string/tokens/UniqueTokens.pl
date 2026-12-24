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

package org::allbinary::logic::string::tokens::UniqueTokens;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{specialCharacters} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{specialCharacters}->add("!");
        $self->{specialCharacters}->add("\@");
        $self->{specialCharacters}->add(($java::lang::Object::jloaded{'org::allbinary::string::CommonPhoneStrings'} // java::lang::Object::jload('org::allbinary::string::CommonPhoneStrings'))->getInstance()->{POUND});
        $self->{specialCharacters}->add("\$");
        $self->{specialCharacters}->add("%");
        $self->{specialCharacters}->add("^");
        $self->{specialCharacters}->add(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{AMPERSAND});
        $self->{specialCharacters}->add(($java::lang::Object::jloaded{'org::allbinary::string::CommonPhoneStrings'} // java::lang::Object::jload('org::allbinary::string::CommonPhoneStrings'))->getInstance()->{STAR});
        $self->{specialCharacters}->add("(");
        $self->{specialCharacters}->add(")");
        $self->{specialCharacters}->add("-");
        $self->{specialCharacters}->add("_");
        $self->{specialCharacters}->add("+");
        $self->{specialCharacters}->add("=");
        $self->{specialCharacters}->add("\\");
        $self->{specialCharacters}->add("|");
        $self->{specialCharacters}->add(($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPathData'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPathData'))->getInstance()->{EXTENSION_SEP});
        $self->{specialCharacters}->add(",");
        $self->{specialCharacters}->add("<");
        $self->{specialCharacters}->add(">");
        $self->{specialCharacters}->add("?");
        $self->{specialCharacters}->add("/");
        $self->{specialCharacters}->add("~");
        $self->{specialCharacters}->add("`");
    return $self;
}


# throws Exception
sub getWhithoutDashesAndSkipNumberOnlyTokens {
    my ($self, $stringVector) = @_;
        try {
            my $hashSet = 'java::util::HashSet'->new();
            my $index = 0;
            my $commonSeps = ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance();
            while ($index < $stringVector->size()) {
                my $keywords = $stringVector->get($index);
                my $tokenizer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::tokens::Tokenizer'} // java::lang::Object::jload('org::allbinary::logic::string::tokens::Tokenizer'))->new($commonSeps->{COMMA});
                my $keywordVector = $tokenizer->getTokensFromString($keywords, ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new());
                for (my $forIndex = 0; $forIndex < $keywordVector->size(); $forIndex++) {
                    my $cleanString = $keywordVector->get($forIndex);
                    $cleanString = ($cleanString =~ s/^\s+|\s+$//gr);
                    if (index($cleanString, "-") != -1) {
                        $cleanString = ($java::lang::Object::jloaded{'org::allbinary::logic::string::regex::replace::Replace'} // java::lang::Object::jload('org::allbinary::logic::string::regex::replace::Replace'))->_new2_1("-", $commonSeps->{SPACE})->all($cleanString);
                    }
                    $hashSet->add($cleanString);
                    if (index($cleanString, " ") != -1) {
                        my $spaceTokenizer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::tokens::Tokenizer'} // java::lang::Object::jload('org::allbinary::logic::string::tokens::Tokenizer'))->new($commonSeps->{SPACE});
                        my $subKeywordVector = $spaceTokenizer->getTokensFromString($cleanString, ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new());
                        for (my $spaceIndex = 0; $spaceIndex < $subKeywordVector->size(); $spaceIndex++) {
                            my $subCleanString = $subKeywordVector->get($spaceIndex);
                            if (!($self->isSpecialCharacter($subCleanString)) && !($self->numberOnly($subCleanString))) {
                                $hashSet->add($subCleanString);
                            }
                        }
                    }
                }
                (++$index > 2147483647 && ($index = -2147483648));
            }
            return $hashSet;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            die $e;
            } else { die $jexception; }}
}


sub numberOnly {
    my ($self, $subCleaningString) = @_;
        try {
            java::lang::Object::jparse_int($subCleaningString);
            return 1;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::NumberFormatException')) { my $e = $jexception;
            return 0;
            } else { die $jexception; }}
}


sub isSpecialCharacter {
    my ($self, $subCleaningString) = @_;
        for (my $index = 0; $index < $self->{specialCharacters}->size(); $index++) {
            if (($subCleaningString cmp $self->{specialCharacters}->get($index)) == 0) {
                return 1;
            }
        }
        return 0;
}

use java::lang::Object ();
use java::util::HashSet ();
# lazy: use org::allbinary::logic::io::path::AbPathData ();
# lazy: use org::allbinary::logic::string::regex::replace::Replace ();
# lazy: use org::allbinary::string::CommonPhoneStrings ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::logic::string::tokens::Tokenizer ();

1;

