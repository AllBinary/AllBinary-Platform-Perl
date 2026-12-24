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

package org::allbinary::business::user::commerce::money::payment::types::BasicPaymentTypeUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::business::user::commerce::money::payment::types::BasicPaymentTypeUtil'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{paymentTypeVector} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
}


{ # Java static initializer
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::business::user::commerce::money::payment::types::BasicPaymentTypeUtil::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub add {
    my ($self, $paymentType) = @_;
        $self->{paymentTypeVector}->add($paymentType);
}


# throws Exception
sub get {
    my ($self, $paymentTypeString) = @_;
        my $size = $self->{paymentTypeVector}->size();
        for (my $i = 0; $i < $size; $i++) {
            my $paymentType = $self->{paymentTypeVector}->get($i);
            if (($paymentType->getName() cmp $paymentTypeString) == 0) {
                return $paymentType;
            }
        }
        die java::lang::Throwable::jnew('java::lang::Exception', "Unknown PaymentType: " . ($paymentTypeString // 'null'));
}


sub isContain {
    my ($self, $paymentType) = @_;
        return $self->{paymentTypeVector}->contains($paymentType);
}


sub difference {
    my ($self, $a_PaymentTypeVector) = @_;
        my $diff = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        my $size = $self->{paymentTypeVector}->size();
        for (my $i = 0; $i < $size; $i++) {
            my $paymentType = $self->{paymentTypeVector}->get($i);
            if (!($a_PaymentTypeVector->contains($paymentType))) {
                $diff->add($paymentType);
            }
        }
        return $diff;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::logic::StdUtil ();

1;

