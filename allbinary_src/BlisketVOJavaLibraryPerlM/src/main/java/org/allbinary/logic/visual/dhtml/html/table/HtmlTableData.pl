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

package org::allbinary::logic::visual::dhtml::html::table::HtmlTableData;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::logic::visual::dhtml::html::table::HtmlTableData'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{LEFT} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance()->{LEFT};
    $self->{RIGHT} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance()->{RIGHT};
    $self->{NONE} = "none";
    $self->{TOP} = "top";
    $self->{BOTTOM} = "bottom";
    $self->{TOPBOT} = "topbot";
    $self->{SIDES} = "sides";
    $self->{ALL} = "all";
    $self->{BORDERED} = "border";
    $self->{BASIC} = "basic";
    $self->{ROWS} = "rows";
    $self->{FRAMES} = [$self->{NONE}, $self->{TOP}, $self->{BOTTOM}, $self->{TOPBOT}, $self->{SIDES}, $self->{ALL}, $self->{BORDERED}];
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::logic::visual::dhtml::html::table::HtmlTableData::instance;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::string::CommonStrings ();

1;

