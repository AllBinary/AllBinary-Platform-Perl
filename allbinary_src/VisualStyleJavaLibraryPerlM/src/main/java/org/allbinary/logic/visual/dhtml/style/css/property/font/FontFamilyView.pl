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

package org::allbinary::logic::visual::dhtml::style::css::property::font::FontFamilyView;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::visual::dhtml::style::css::property::CssPropertyView';


sub new {
    my ($class, @arguments) = @_;
    return _new0($class, @arguments) if scalar(@arguments) == 0;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    die "No constructor of FontFamilyView takes " . scalar(@arguments) . " arguments";
}


sub _new0 {
    my ($class) = @_;
    my $self = $class->SUPER::new(($java::lang::Object::jloaded{'org::allbinary::logic::visual::dhtml::style::css::property::CssProperty'} // java::lang::Object::jload('org::allbinary::logic::visual::dhtml::style::css::property::CssProperty'))->_new1_1(($java::lang::Object::jloaded{'org::allbinary::logic::visual::dhtml::style::css::property::font::FontFamilyData'} // java::lang::Object::jload('org::allbinary::logic::visual::dhtml::style::css::property::font::FontFamilyData'))->getInstance()->{VALUE}));
        # super(...) made $self above
    return $self;
}


sub _new1 {
    my ($class, $node) = @_;
    my $self = $class->SUPER::new(($java::lang::Object::jloaded{'org::allbinary::logic::visual::dhtml::style::css::property::CssProperty'} // java::lang::Object::jload('org::allbinary::logic::visual::dhtml::style::css::property::CssProperty'))->_new1_2($node));
        # super(...) made $self above
    return $self;
}

use java::lang::Object ();
# lazy: use org::allbinary::logic::visual::dhtml::style::css::property::CssProperty ();
use org::allbinary::logic::visual::dhtml::style::css::property::CssPropertyView ();
# lazy: use org::w3c::dom::Node ();
# lazy: use org::allbinary::logic::visual::dhtml::style::css::property::font::FontFamilyData ();

1;

