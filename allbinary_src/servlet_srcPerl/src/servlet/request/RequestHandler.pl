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

package servlet::request::RequestHandler;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'servlet::request::HttpServlet';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
}

sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
    return $self;
}


# throws ServletException
sub init {
    my ($self, $config) = @_;
    return $self->SUPER::init(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::init');
        $self->SUPER::init($config);
}


sub destroy {
    my ($self) = @_;
    return $self->SUPER::destroy(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::destroy');
}


# throws ServletException, IOException
sub processRequest {
    my ($self, $request, $response) = @_;
    return $self->SUPER::processRequest(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::processRequest');
        try {
            $response->setContentType("text/html");
            my $out = $response->getWriter();
            my $workflowInterface = ($java::lang::Object::jloaded{'org::allbinary::logic::control::workflow::RequestWorkFlowFactory'} // java::lang::Object::jload('org::allbinary::logic::control::workflow::RequestWorkFlowFactory'))->getInstance($request, $response, $self->getServletConfig(), $self->getServletContext());
            if (defined($workflowInterface)) {
                $out->print($workflowInterface->process());
            }
            $out->flush();
            $out->close();
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('org::allbinary::logic::system::security::licensing::LicensingException')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SERVLETERROR})) {
                $self->{logUtil}->put("Servlet LicensingException", $self, "processRequest()", $e);
            }
            $response->sendRedirect(($abcs::globals::URLGLOBALS::LICENSEERRORPAGE // java::lang::Object::jstatic('abcs::globals::URLGLOBALS', 'LICENSEERRORPAGE')));
            }
            elsif ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SERVLETERROR})) {
                $self->{logUtil}->put("Servlet Exception", $self, "processRequest()", $e);
            }
            $response->sendRedirect(($abcs::globals::URLGLOBALS::ERRORPAGE // java::lang::Object::jstatic('abcs::globals::URLGLOBALS', 'ERRORPAGE')));
            } else { die $jexception; }}
}


# throws ServletException, IOException
sub doGet {
    my ($self, $request, $response) = @_;
    return $self->SUPER::doGet(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::doGet');
        $self->processRequest($request, $response);
}


# throws ServletException, IOException
sub doPost {
    my ($self, $request, $response) = @_;
    return $self->SUPER::doPost(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::doPost');
        $self->processRequest($request, $response);
}


sub getServletInfo {
    my ($self) = @_;
    return $self->SUPER::getServletInfo(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getServletInfo');
        return "WorkFlow Request Handler";
}

use java::lang::Object ();
# use java::io::PrintWriter ();
# use java::io::IOException ();
# use java::net ();
# use javax::servlet ();
# use javax::servlet::http ();
# lazy: use org::allbinary::logic::system::security::licensing::LicensingException ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::control::workflow::WorkFlowInterface ();
# lazy: use org::allbinary::logic::control::workflow::RequestWorkFlowFactory ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use abcs::globals::URLGLOBALS ();

1;

