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

package org::allbinary::business::user::NewUserFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';



sub new {
    my ($class) = @_;
    my $self = bless({}, $class);
    return $self;
}


# throws Exception
sub getInstance_j0 {
    my ($class) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::business::user::modules::User'} // java::lang::Object::jload('org::allbinary::business::user::modules::User'))->new();
}


# throws Exception
sub getInstance_j1 {
    my ($class, $transformInfoInterface) = @_;
        my $httpTransformInfoInterface = $transformInfoInterface;
        my $httpServletRequest = $httpTransformInfoInterface->getPageContext()->getRequest();
        my $hashMap = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::request::RequestParams'} // java::lang::Object::jload('org::allbinary::logic::communication::http::request::RequestParams'))->new($httpServletRequest)->toHashMap();
        my $role = $httpTransformInfoInterface->getPropertiesHashMap()->get(java::lang::Object::jstring(($org::allbinary::business::user::role::UserRoleData::NAME // java::lang::Object::jstatic('org::allbinary::business::user::role::UserRoleData', 'NAME'))));
        $hashMap->put(java::lang::Object::jstring(($org::allbinary::business::user::role::UserRoleData::NAME // java::lang::Object::jstatic('org::allbinary::business::user::role::UserRoleData', 'NAME'))), $role);
        return ($java::lang::Object::jloaded{'org::allbinary::business::user::CreateUserFactory'} // java::lang::Object::jload('org::allbinary::business::user::CreateUserFactory'))->getInstance($hashMap);
}


# throws Exception
sub getInstance_j2 {
    my ($class, $httpServletRequest, $propertiesHashMap) = @_;
        if (defined($propertiesHashMap)) {
            my $requestHashMap = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::request::RequestParams'} // java::lang::Object::jload('org::allbinary::logic::communication::http::request::RequestParams'))->new($httpServletRequest)->toHashMap();
            my $roleString = $propertiesHashMap->get(java::lang::Object::jstring(($org::allbinary::business::user::role::UserRoleData::NAME // java::lang::Object::jstatic('org::allbinary::business::user::role::UserRoleData', 'NAME'))));
            $requestHashMap->put(java::lang::Object::jstring(($org::allbinary::business::user::role::UserRoleData::NAME // java::lang::Object::jstatic('org::allbinary::business::user::role::UserRoleData', 'NAME'))), $roleString);
            return ($java::lang::Object::jloaded{'org::allbinary::business::user::CreateUserFactory'} // java::lang::Object::jload('org::allbinary::business::user::CreateUserFactory'))->getInstance($requestHashMap);
        } else {
            die java::lang::Throwable::jnew('java::lang::Exception', "Null HashMap");
        }
}

sub getInstance {
    my ($invocant, @arguments) = @_;
    return getInstance_j0($invocant, @arguments) if scalar(@arguments) == 0;
    return getInstance_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return getInstance_j2($invocant, @arguments) if scalar(@arguments) == 2;
    die "No method getInstance takes " . scalar(@arguments) . " arguments";
}

use java::lang::Object ();
use java::util::HashMap ();
# use javax::servlet::http::HttpServletRequest ();
# lazy: use org::allbinary::business::user::modules::User ();
use org::allbinary::business::user::role::UserRoleData ();
# lazy: use org::allbinary::logic::communication::http::request::RequestParams ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoHttpInterface ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoInterface ();
# lazy: use org::allbinary::business::user::CreateUserFactory ();

1;

