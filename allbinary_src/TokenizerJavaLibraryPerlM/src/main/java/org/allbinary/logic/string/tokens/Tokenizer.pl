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

package org::allbinary::logic::string::tokens::Tokenizer;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{sep} = undef unless exists $self->{sep};
    $self->{endSep} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
}


sub new {
    my ($class, $sep) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        if (($java::lang::Object::jloaded{'org::allbinary::TsUtil'} // java::lang::Object::jload('org::allbinary::TsUtil'))->getInstance()->compareTo($sep, ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}) == 0) {
            die java::lang::Throwable::jnew('java::lang::Exception', "Sep provided is not valid");
        }
        $self->{sep} = $sep;
    return $self;
}


sub setSep {
    my ($self, $sep) = @_;
        $self->{sep} = $sep;
}


sub setEndSep {
    my ($self, $endSep) = @_;
        $self->{endSep} = $endSep;
}


sub getInsideSep {
    my ($self, $string) = @_;
        my $tokenList = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        my $index = 0;
        my $size = length($string);
        while ($index < $size) {
            $index = index($string, $self->{sep}, $index);
            if ($index != -1) {
                my $end = index($string, $self->{endSep}, (((($index + length($self->{sep})) & 4294967295) ^ 2147483648) - 2147483648));
                if ($end != -1) {
                    $tokenList->add((($index + length($self->{sep})) >= 0 && ($end - (length($self->{endSep}) - 1)) <= length($string) && ($index + length($self->{sep})) <= ($end - (length($self->{endSep}) - 1)) ? substr($string, ($index + length($self->{sep})), ($end - (length($self->{endSep}) - 1)) - ($index + length($self->{sep}))) : java::lang::Object::jsubstring($string, ($index + length($self->{sep})), ($end - (length($self->{endSep}) - 1)))));
                    $index = (((($end + length($self->{endSep})) & 4294967295) ^ 2147483648) - 2147483648);
                } else {
                }
            } else {
                last;
            }
        }
        return $tokenList;
}


sub getTokensFromString {
    my ($self, $string, $tokenVector) = @_;
        my $index = 0;
        my $end = 0;
        while ($index < length($string)) {
            $end = index($string, $self->{sep}, $index);
            if ($end != -1) {
                $tokenVector->add((($index) >= 0 && ($end) <= length($string) && ($index) <= ($end) ? substr($string, ($index), ($end) - ($index)) : java::lang::Object::jsubstring($string, ($index), ($end))));
                $index = (((($end + length($self->{sep})) & 4294967295) ^ 2147483648) - 2147483648);
            } else {
                $tokenVector->add((($index) >= 0 && (length($string)) <= length($string) && ($index) <= (length($string)) ? substr($string, ($index), (length($string)) - ($index)) : java::lang::Object::jsubstring($string, ($index), (length($string)))));
                last;
            }
        }
        return $tokenVector;
}


sub getTokens {
    my ($self, $stringVector) = @_;
        my $tokenHashtable = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashtable();
        my $string = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
        my $end = 0;
        my $size = $stringVector->size();
        for (my $index = 0; $index < $size; $index++) {
            $string = $stringVector->{objectArray}->[$index];
            $end = index($string, $self->{sep});
            if ($end >= 0) {
                $tokenHashtable->put((($end) <= length($string) && ($end) >= 0 ? substr($string, 0, ($end)) : java::lang::Object::jsubstring($string, 0, ($end))), (($end + 1) >= 0 && (length($string)) <= length($string) && ($end + 1) <= (length($string)) ? substr($string, ($end + 1), (length($string)) - ($end + 1)) : java::lang::Object::jsubstring($string, ($end + 1), (length($string)))));
            }
        }
        return $tokenHashtable;
}

use java::lang::Object ();
# lazy: use org::allbinary::TsUtil ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::util::ABHashtable ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();

1;

