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

package org::allbinary::logic::control::workflow::RequestWorkFlowFactory;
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


# throws Exception, LicensingException
sub getInstance_j4 {
    my ($class, $request, $response, $servletConfig, $servletContext) = @_;
        my $httpRequest = $request;
        my $requestCommand = $httpRequest->getPathInfo();
        my $index = index($requestCommand, ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPathData'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPathData'))->getInstance()->{SEPARATOR});
        my $storeName = (($index) <= length($requestCommand) && ($index) >= 0 ? substr($requestCommand, 0, ($index)) : java::lang::Object::jsubstring($requestCommand, 0, ($index)));
        my $requestName = (($index) >= 0 && (length($requestCommand)) <= length($requestCommand) && ($index) <= (length($requestCommand)) ? substr($requestCommand, ($index), (length($requestCommand)) - ($index)) : java::lang::Object::jsubstring($requestCommand, ($index), (length($requestCommand))));
        return ($java::lang::Object::jloaded{'org::allbinary::data::tables::workflow::WorkFlowEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::workflow::WorkFlowEntityFactory'))->getInstance()->create2()->get($requestName, $storeName);
}


# throws Exception, LicensingException
sub getInstance_j2 {
    my ($class, $hashMap, $pageContext) = @_;
        my $workFlowName = $pageContext->getRequest()->getParameter(($java::lang::Object::jloaded{'org::allbinary::logic::control::workflow::WorkFlowData'} // java::lang::Object::jload('org::allbinary::logic::control::workflow::WorkFlowData'))->getInstance()->{NAME});
        my $weblisketSession = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::request::session::WeblisketSession'} // java::lang::Object::jload('org::allbinary::logic::communication::http::request::session::WeblisketSession'))->new($hashMap, $pageContext);
        my $storeName = $weblisketSession->getStoreName();
        return ($java::lang::Object::jloaded{'org::allbinary::data::tables::workflow::WorkFlowEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::workflow::WorkFlowEntityFactory'))->getInstance()->create2()->get($workFlowName, $storeName);
}

sub getInstance {
    my ($invocant, @arguments) = @_;
    return getInstance_j4($invocant, @arguments) if scalar(@arguments) == 4;
    return getInstance_j2($invocant, @arguments) if scalar(@arguments) == 2;
    die "No method getInstance takes " . scalar(@arguments) . " arguments";
}

use java::lang::Object ();
use java::util::HashMap ();
# use javax::servlet::ServletConfig ();
# use javax::servlet::ServletContext ();
# use javax::servlet::ServletRequest ();
# use javax::servlet::ServletResponse ();
# use javax::servlet::http::HttpServletRequest ();
# use javax::servlet::jsp::PageContext ();
# lazy: use org::allbinary::data::tables::workflow::WorkFlowEntityFactory ();
# lazy: use org::allbinary::logic::communication::http::request::session::WeblisketSession ();
# lazy: use org::allbinary::logic::io::path::AbPathData ();
# lazy: use org::allbinary::logic::system::security::licensing::LicensingException ();
# lazy: use org::allbinary::logic::control::workflow::WorkFlowData ();

1;

