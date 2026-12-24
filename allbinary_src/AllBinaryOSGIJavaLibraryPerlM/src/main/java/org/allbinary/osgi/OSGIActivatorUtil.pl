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

package org::allbinary::osgi::OSGIActivatorUtil;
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
sub registerAsService_j3 {
    my ($class, $bundleContext, $anyType, $serviceName) = @_;
        'org::allbinary::osgi::OSGIActivatorUtil'->registerAsService($bundleContext, $anyType, $serviceName, ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashtable());
}


# throws Exception
sub registerAsService_j4 {
    my ($class, $bundleContext, $anyType, $serviceName, $properties) = @_;
        my $serviceRegistration = $bundleContext->registerService($serviceName, $anyType, $properties);
        my $serviceReference = $serviceRegistration->getReference();
        $serviceReference = $bundleContext->getServiceReference($serviceName);
        if (java::lang::Object::jsame($serviceReference, ($java::lang::Object::jloaded{'org::osgi::framework::NullServiceReferenceFactory'} // java::lang::Object::jload('org::osgi::framework::NullServiceReferenceFactory'))->getInstance()->{NULL_SERVICE_REFERENCE})
            ) {
            die java::lang::Throwable::jnew('java::lang::Exception', "No Such Service Reference");
        }
}

sub registerAsService {
    my ($invocant, @arguments) = @_;
    return registerAsService_j3($invocant, @arguments) if scalar(@arguments) == 3;
    return registerAsService_j4($invocant, @arguments) if scalar(@arguments) == 4;
    die "No method registerAsService takes " . scalar(@arguments) . " arguments";
}

use java::lang::Object ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::util::ABHashtable ();
# lazy: use org::osgi::framework::BundleContext ();
# lazy: use org::osgi::framework::NullServiceReferenceFactory ();
# lazy: use org::osgi::framework::ServiceReference ();
# lazy: use org::osgi::framework::ServiceRegistration ();

1;

