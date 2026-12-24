# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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

package admin::taghelpers::TagHelperFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','admin::taghelpers::TagHelperFactoryInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


# throws Exception, LicensingException
sub getInstance {
    my ($self, $hashMap, $pageContext) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}

use java::lang::Object ();
use java::util::HashMap ();
# use javax::servlet::jsp::PageContext ();
# lazy: use org::allbinary::logic::system::security::licensing::LicensingException ();
# lazy: use org::allbinary::string::CommonStrings ();
use admin::taghelpers::TagHelperFactoryInterface ();

1;

