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

package org::allbinary::util::BasicArrayListUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::util::BasicArrayListUtil'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{NULL_ARRAY_OF_ARRAY} = [map { [(undef) x (0)] } 1 .. (0)];
    $self->{myRandomFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::rand::MyRandomFactory'} // java::lang::Object::jload('org::allbinary::game::rand::MyRandomFactory'))->getInstance();
    $self->{immutableInstance} = ($java::lang::Object::jloaded{'org::allbinary::util::ImmutableBasicArrayList'} // java::lang::Object::jload('org::allbinary::util::ImmutableBasicArrayList'))->new("Immutable", 0);
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::util::BasicArrayListUtil::instance;
}


sub getRandom {
    my ($self, $list) = @_;
        my $i_random = $self->getRandomIndex($list);
        return $list->{objectArray}->[$i_random];
}


sub getRandomIndex {
    my ($self, $list) = @_;
        return $self->{myRandomFactory}->getAbsoluteNextInt($list->size());
}


sub reverse {
    my ($self, $list) = @_;
        my $lastMinusOneIndex = (((($list->size() - 2) & 4294967295) ^ 2147483648) - 2147483648);
        my $temp = undef;
        my $size = int($lastMinusOneIndex / 2);
        my $secondSwapIndex = 0;
        for (my $index = 0; $index <= $size; $index++) {
            $secondSwapIndex = (((($lastMinusOneIndex - $index) & 4294967295) ^ 2147483648) - 2147483648);
            $temp = $list->removeAt($index);
            $list->addAt($index, $list->removeAt($secondSwapIndex));
            $list->addAt((((($secondSwapIndex + 1) & 4294967295) ^ 2147483648) - 2147483648), $temp);
        }
}


sub log {
    my ($self, $list) = @_;
        my $S_LABEL = " s: ";
        my $size = $list->size();
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonLabels'} // java::lang::Object::jload('org::allbinary::string::CommonLabels'))->getInstance()->{TOTAL_LABEL});
        $stringBuffer->appendint($size);
        for (my $index = (((($size - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
            my $usedList = $list->{objectArray}->[$index];
            $stringBuffer->append($S_LABEL);
            $stringBuffer->appendint($usedList->size());
        }
        return java::lang::Object::jstring($stringBuffer);
}


sub getImmutableInstance {
    my ($self) = @_;
        return $self->{immutableInstance};
}


sub main {
    my ($class, $args) = @_;
        my $commonPhoneStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonPhoneStrings'} // java::lang::Object::jload('org::allbinary::string::CommonPhoneStrings'))->getInstance();
        my $list = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        $list->add($commonPhoneStrings->{ONE});
        $list->add($commonPhoneStrings->{TWO});
        $list->add($commonPhoneStrings->{THREE});
        $list->add($commonPhoneStrings->{FOUR});
        $list->add($commonPhoneStrings->{FIVE});
        $list->add($commonPhoneStrings->{SIX});
        $list->add($commonPhoneStrings->{SEVEN});
        $list->add($commonPhoneStrings->{EIGHT});
        $list->add($commonPhoneStrings->{NINE});
        'org::allbinary::util::BasicArrayListUtil'->getInstance()->reverse($list);
        print(java::lang::Object::jstring($list), "\n");
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# use jsinterop::annotations::JsType ();
# lazy: use org::allbinary::game::rand::MyRandomFactory ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::string::CommonLabels ();
# lazy: use org::allbinary::string::CommonPhoneStrings ();
# use jsinterop::annotations::JsMethod ();
# use jsinterop::annotations::JsProperty ();
# lazy: use org::allbinary::util::ImmutableBasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
use java::lang::System ();

1;

