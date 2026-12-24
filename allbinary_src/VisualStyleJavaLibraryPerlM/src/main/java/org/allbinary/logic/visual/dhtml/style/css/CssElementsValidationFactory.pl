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

package org::allbinary::logic::visual::dhtml::style::css::CssElementsValidationFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';



sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


# throws Exception
sub getInstance_j1_1 {
    my ($class, $cssElementStyleNodeList) = @_;
        my $styles = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        my $size = $cssElementStyleNodeList->size();
        my $cssElementStyleNode = undef;
        my $cssValidationInterface = undef;
        for (my $index = 0; $index < $size; $index++) {
            $cssElementStyleNode = $cssElementStyleNodeList->get($index);
            $cssValidationInterface = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::dhtml::style::css::CssElementValidationFactory'} // java::lang::Object::jload('org::allbinary::logic::visual::dhtml::style::css::CssElementValidationFactory'))->getInstance($cssElementStyleNode);
            $styles->add($cssValidationInterface);
        }
        return $styles;
}
BEGIN { *getInstance_jsig_BasicArrayList = \&getInstance_j1_1; }


sub getInstance_j1_2 {
    my ($class, $hashMap) = @_;
        my $styles = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        return $styles;
}
BEGIN { *getInstance_jsig_HashMap = \&getInstance_j1_2; }

sub getInstance {
    my ($invocant, @arguments) = @_;
    return getInstance_j1($invocant, @arguments) if scalar(@arguments) == 1;
    die "No method getInstance takes " . scalar(@arguments) . " arguments";
}

sub getInstance_j1 {
    my ($invocant, @arguments) = @_;
    return getInstance_j1_1($invocant, @arguments) if 1 && (!defined($arguments[0]) || UNIVERSAL::isa($arguments[0], 'org::allbinary::util::BasicArrayList'));
    return getInstance_j1_2($invocant, @arguments);
}

use java::lang::Object ();
use java::util::HashMap ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::control::validate::ValidationInterface ();
# lazy: use org::w3c::dom::Node ();
# lazy: use org::allbinary::logic::visual::dhtml::style::css::CssElementValidationFactory ();

1;

