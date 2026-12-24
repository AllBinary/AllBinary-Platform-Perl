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

package org::allbinary::business::user::commerce::inventory::item::ItemFactoryUnused;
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


# throws MoneyException
sub getInstance_j1_1 {
    my ($class, $hashMap) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::inventory::item::Item'} // java::lang::Object::jload('org::allbinary::business::user::commerce::inventory::item::Item'))->new($hashMap);
}
BEGIN { *getInstance_jsig_HashMap = \&getInstance_j1_1; }


# throws Exception, MoneyException
sub getInstance_j1_2 {
    my ($class, $request) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::inventory::item::Item'} // java::lang::Object::jload('org::allbinary::business::user::commerce::inventory::item::Item'))->new(($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::request::RequestParams'} // java::lang::Object::jload('org::allbinary::logic::communication::http::request::RequestParams'))->new($request)->toHashMap());
}
BEGIN { *getInstance_jsig_HttpServletRequest = \&getInstance_j1_2; }

sub getInstance {
    my ($invocant, @arguments) = @_;
    return getInstance_j1($invocant, @arguments) if scalar(@arguments) == 1;
    die "No method getInstance takes " . scalar(@arguments) . " arguments";
}

sub getInstance_j1 {
    my ($invocant, @arguments) = @_;
    return getInstance_j1_1($invocant, @arguments) if 1 && (!defined($arguments[0]) || (ref($arguments[0]) && ref($arguments[0]) ne 'ARRAY'));
    return getInstance_j1_2($invocant, @arguments);
}

use java::lang::Object ();
use java::util::HashMap ();
# use javax::servlet::http::HttpServletRequest ();
# lazy: use org::allbinary::business::user::commerce::money::MoneyException ();
# lazy: use org::allbinary::data::tables::TableMappingInterface ();
# lazy: use org::allbinary::logic::communication::http::request::RequestParams ();
# lazy: use org::allbinary::business::user::commerce::inventory::item::Item ();

1;

