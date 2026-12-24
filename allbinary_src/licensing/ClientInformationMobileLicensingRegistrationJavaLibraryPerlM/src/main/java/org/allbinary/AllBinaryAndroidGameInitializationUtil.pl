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

package org::allbinary::AllBinaryAndroidGameInitializationUtil;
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


sub init {
    my ($class) = @_;
        my $resourceUtil = ($java::lang::Object::jloaded{'org::allbinary::data::resource::ResourceUtil'} // java::lang::Object::jload('org::allbinary::data::resource::ResourceUtil'))->getInstance();
        my $androidResources = ($java::lang::Object::jloaded{'org::allbinary::AndroidResources'} // java::lang::Object::jload('org::allbinary::AndroidResources'))->getInstance();
        my $licenseInitInfoUtil = ($java::lang::Object::jloaded{'org::allbinary::business::init::LicenseInitInfoUtil'} // java::lang::Object::jload('org::allbinary::business::init::LicenseInitInfoUtil'))->getInstance();
        $resourceUtil->addResource($licenseInitInfoUtil->{INITFILENAME}, ("" . ($androidResources->{raw}->{licenseinitdata})));
        $resourceUtil->addResource(($java::lang::Object::jloaded{'org::allbinary::logic::system::security::licensing::PartnerIdentifierFileUtil'} // java::lang::Object::jload('org::allbinary::logic::system::security::licensing::PartnerIdentifierFileUtil'))->getInstance()->{FILE_NAME}, ("" . ($androidResources->{raw}->{partner})));
        $resourceUtil->addResource($licenseInitInfoUtil->{ABOUT}, ("" . ($androidResources->{raw}->{about})));
}

use java::lang::Object ();
# lazy: use org::allbinary::business::init::LicenseInitInfoUtil ();
# lazy: use org::allbinary::data::resource::ResourceUtil ();
# lazy: use org::allbinary::logic::system::security::licensing::PartnerIdentifierFileUtil ();
# lazy: use org::allbinary::AndroidResources ();

1;

