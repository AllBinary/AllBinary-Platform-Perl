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

package org::allbinary::game::layer::resources::OnDemandResources;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $NULL_ON_DEMAND_RESOURCES, 'java::lang::LazyStatic', sub { 'org::allbinary::game::layer::resources::OnDemandResources'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


# throws Exception
sub waitFor {
    my ($self) = @_;
}


# throws Exception
sub init {
    my ($self) = @_;
}


# throws Exception
sub initAt {
    my ($self, $imageCache, $resourceAnimationInterfaceFactoryInterfaceFactory, $portion, $loadingString, $index) = @_;
        return 0;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::animation::resource::BaseResourceAnimationInterfaceFactoryInterfaceFactory ();
# lazy: use org::allbinary::image::ImageCache ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();

1;

