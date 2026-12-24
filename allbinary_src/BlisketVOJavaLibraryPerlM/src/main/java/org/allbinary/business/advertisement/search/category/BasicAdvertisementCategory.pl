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

package org::allbinary::business::advertisement::search::category::BasicAdvertisementCategory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::business::advertisement::search::category::AdvertisementCategoryInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{categoryId} = undef unless exists $self->{categoryId};
}


sub new {
    my ($class, $categoryId) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{categoryId} = $categoryId;
    return $self;
}


sub toString {
    my ($self) = @_;
        return $self->{categoryId};
}

use java::lang::Object ();
use org::allbinary::business::advertisement::search::category::AdvertisementCategoryInterface ();

1;

