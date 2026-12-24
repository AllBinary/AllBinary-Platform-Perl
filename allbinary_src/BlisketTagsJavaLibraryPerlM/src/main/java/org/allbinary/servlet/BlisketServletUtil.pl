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

package org::allbinary::servlet::BlisketServletUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::servlet::BlisketServletUtil'->new() };

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::servlet::BlisketServletUtil::instance;
}


sub init {
    my ($self, $request) = @_;
        my $urlGlobals = ($java::lang::Object::jloaded{'org::allbinary::globals::AppUrlGlobals'} // java::lang::Object::jload('org::allbinary::globals::AppUrlGlobals'))->new();
        $urlGlobals->setWebappPath($request->getServletContext()->getRealPath(($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPathData'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPathData'))->getInstance()->{SEPARATOR}));
        ($java::lang::Object::jloaded{'org::allbinary::globals::URLGLOBALS'} // java::lang::Object::jload('org::allbinary::globals::URLGLOBALS'))->init($urlGlobals);
        ($java::lang::Object::jloaded{'org::allbinary::logic::system::loader::WebappClassLoaderInfo'} // java::lang::Object::jload('org::allbinary::logic::system::loader::WebappClassLoaderInfo'))->setLoader(ref($self)->getClassLoader());
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# use javax::servlet::http::HttpServletRequest ();
# lazy: use org::allbinary::globals::AppUrlGlobals ();
# lazy: use org::allbinary::globals::URLGLOBALS ();
# lazy: use org::allbinary::logic::io::path::AbPathData ();
# lazy: use org::allbinary::logic::system::loader::WebappClassLoaderInfo ();

1;

