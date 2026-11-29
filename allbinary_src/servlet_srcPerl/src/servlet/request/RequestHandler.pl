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
    $self->{logUtil} = 'org::allbinary::logic::communication::log::LogUtil'->getInstance();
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
            my $workflowInterface = 'org::allbinary::logic::control::workflow::RequestWorkFlowFactory'->getInstance($request, $response, $self->getServletConfig(), $self->getServletContext());
            if (defined($workflowInterface)) {
                $out->print($workflowInterface->process());
            }
            $out->flush();
            $out->close();
        } catch ($e) {
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'->getInstance()->{SERVLETERROR})) {
                $self->{logUtil}->put("Servlet LicensingException", $self, "processRequest()", $e);
            }
            $response->sendRedirect($self->{abcs}->{globals}->{URLGLOBALS}->{LICENSEERRORPAGE});
        }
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
use org::allbinary::logic::system::security::licensing::LicensingException ();
use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::logic::control::workflow::WorkFlowInterface ();
use org::allbinary::logic::control::workflow::RequestWorkFlowFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();

1;

