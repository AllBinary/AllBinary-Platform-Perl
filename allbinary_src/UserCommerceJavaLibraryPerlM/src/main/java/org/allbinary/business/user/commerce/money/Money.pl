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

package org::allbinary::business::user::commerce::money::Money;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{units} = undef unless exists $self->{units};
    $self->{DEFAULT_CURRENCY} = "USD";
}

sub new {
    my ($class, @arguments) = @_;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    return _new0($class, @arguments) if scalar(@arguments) == 0;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    die "No constructor of Money takes " . scalar(@arguments) . " arguments";
}

sub _new1 {
    my ($class, @arguments) = @_;
    return _new1_1($class, @arguments) if 1 && (!defined($arguments[0]) || UNIVERSAL::isa($arguments[0], 'org::allbinary::business::user::commerce::money::Money'));
    return _new1_2($class, @arguments) if 1 && !ref($arguments[0]);
    return _new1_3($class, @arguments);
}


sub _new1_1 {
    my ($class, $money) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{units} = $money->getUnits();
    return $self;
}


sub _new0 {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{units} = 0;
    return $self;
}


sub _new1_2 {
    my ($class, $usDollarStr) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        if (defined($usDollarStr) && ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance()->isNumber($usDollarStr)) {
            $self->{units} = $self->convertUsdToUnits($usDollarStr);
        }
    return $self;
}


sub _new1_3 {
    my ($class, $units) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{units} = $units;
    return $self;
}


sub isValid {
    my ($self) = @_;
        if (defined($self->{units}) && int($self->{units} // java::lang::Object::jnpe()) > 0 && int($self->{units} // java::lang::Object::jnpe()) < 9223372036854775807) {
            return 1;
        } else {
            return 0;
        }
}


sub add_j1_1 {
    my ($self, $moreMoney) = @_;
        $self->add_jsig_String(java::lang::Object::jstring($moreMoney));
}
BEGIN { *add_jsig_Money = \&add_j1_1; }


sub add_j1_2 {
    my ($self, $usDollarStr) = @_;
        $self->{units} = do { use integer; int($self->{units} // java::lang::Object::jnpe()) + $self->convertUsdToUnits($usDollarStr) };
}
BEGIN { *add_jsig_String = \&add_j1_2; }

sub add {
    my ($invocant, @arguments) = @_;
    return add_j1($invocant, @arguments) if scalar(@arguments) == 1;
    die "No method add takes " . scalar(@arguments) . " arguments";
}

sub add_j1 {
    my ($invocant, @arguments) = @_;
    return add_j1_1($invocant, @arguments) if 1 && (!defined($arguments[0]) || UNIVERSAL::isa($arguments[0], 'org::allbinary::business::user::commerce::money::Money'));
    return add_j1_2($invocant, @arguments);
}


sub subtract {
    my ($self, $usDollarStr) = @_;
        $self->{units} = do { use integer; int($self->{units} // java::lang::Object::jnpe()) - $self->convertUsdToUnits($usDollarStr) };
}


sub multiply_j1_1 {
    my ($self, $multiplier) = @_;
        $self->{units} = int(int($self->{units} // java::lang::Object::jnpe()) * ($multiplier // java::lang::Object::jnpe()) // java::lang::Object::jnpe());
}
BEGIN { *multiply_jsig_Float = \&multiply_j1_1; }


sub multiply_j1_2 {
    my ($self, $multiplier) = @_;
        $self->{units} = do { use integer; int($self->{units} // java::lang::Object::jnpe()) * $multiplier };
}
BEGIN { *multiply_jsig_INT = \&multiply_j1_2; }

sub multiply {
    my ($invocant, @arguments) = @_;
    return multiply_j1($invocant, @arguments) if scalar(@arguments) == 1;
    die "No method multiply takes " . scalar(@arguments) . " arguments";
}

sub multiply_j1 {
    my ($invocant, @arguments) = @_;
    return multiply_j1_1($invocant, @arguments) if 1 && (!defined($arguments[0]) || (ref($arguments[0]) && ref($arguments[0]) ne 'ARRAY'));
    return multiply_j1_2($invocant, @arguments);
}


sub convertUnitsTo {
    my ($self, $currency) = @_;
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        if (($currency cmp $self->{DEFAULT_CURRENCY}) == 0) {
            my $dollar = do { use integer; int($self->{units} // java::lang::Object::jnpe()) / 100 };
            my $cents = do { use integer; int($self->{units} // java::lang::Object::jnpe()) - (do { use integer; $dollar * 100 }) };
            $stringBuffer->append(("" . ($dollar)));
            $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPathData'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPathData'))->getInstance()->{EXTENSION_SEP});
            if ($cents < 10) {
                $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonPhoneStrings'} // java::lang::Object::jload('org::allbinary::string::CommonPhoneStrings'))->getInstance()->{ZERO});
            }
            $stringBuffer->append(("" . ($cents)));
        }
        return java::lang::Object::jstring($stringBuffer);
}


sub convertUsdToUnits {
    my ($self, $usDollarStr) = @_;
        my $localUnit = 0;
        my $index = index($usDollarStr, ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPathData'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPathData'))->getInstance()->{EXTENSION_SEP});
        my $stringUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance();
        my $dollarStr = $stringUtil->{EMPTY_STRING};
        my $centsStr = $stringUtil->{EMPTY_STRING};
        if ($index < 1) {
            $dollarStr = ("" . $usDollarStr);
            $centsStr = "00";
        } else {
            $dollarStr = ("" . (($index) <= length($usDollarStr) && ($index) >= 0 ? substr($usDollarStr, 0, ($index)) : java::lang::Object::jsubstring($usDollarStr, 0, ($index))));
            $centsStr = ("" . (($index + 1) >= 0 && ($index + 1) <= length($usDollarStr) ? substr($usDollarStr, ($index + 1)) : java::lang::Object::jsubstring($usDollarStr, ($index + 1))));
        }
        $localUnit = int(do { use integer; int($dollarStr // java::lang::Object::jnpe()) * 100 } // java::lang::Object::jnpe());
        $localUnit = do { use integer; $localUnit + (int($centsStr // java::lang::Object::jnpe())) };
        return $localUnit;
}


sub getUnits {
    my ($self) = @_;
        return int($self->{units} // java::lang::Object::jnpe());
}


sub getUnitsLong {
    my ($self) = @_;
        return $self->{units};
}


sub toString {
    my ($self) = @_;
        return ("" . $self->convertUnitsTo($self->{DEFAULT_CURRENCY}));
}

use java::lang::Object ();
# lazy: use org::allbinary::logic::io::path::AbPathData ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::string::StringValidationUtil ();
# lazy: use org::allbinary::string::CommonPhoneStrings ();

1;

