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

package org::allbinary::servlet::MagicalImageServlet;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
}

sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
    return $self;
}


# throws ServletException, IOException
sub processRequest {
    my ($self, $request, $response) = @_;
    return $self->SUPER::processRequest(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::processRequest');
        my $inputStream = undef;
        try {
            ($java::lang::Object::jloaded{'org::allbinary::servlet::BlisketServletUtil'} // java::lang::Object::jload('org::allbinary::servlet::BlisketServletUtil'))->getInstance()->init($request);
            my $requestURI = $request->getRequestURI();
            my $file = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::AbFile'} // java::lang::Object::jload('org::allbinary::logic::io::file::AbFile'))->createAbFile((($java::lang::Object::jloaded{'org::allbinary::globals::URLGLOBALS'} // java::lang::Object::jload('org::allbinary::globals::URLGLOBALS'))->getWebappPath() // 'null') . ($requestURI // 'null'));
            $inputStream = ($java::lang::Object::jloaded{'org::allbinary::logic::io::CloudStreamUtil'} // java::lang::Object::jload('org::allbinary::logic::io::CloudStreamUtil'))->getInstance()->getFileAnyWhere($file);
            my $outputStream = 'java::io::ByteArrayOutputStream'->new(8000);
            my $byteArray = ($java::lang::Object::jloaded{'org::allbinary::logic::io::StreamUtil'} // java::lang::Object::jload('org::allbinary::logic::io::StreamUtil'))->getInstance()->getByteArray($inputStream, $outputStream, [(0) x (16384)]);
            $response->setContentType("image/jpeg;charset=utf-8");
            $response->getOutputStream()->write($byteArray);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEWERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "processRequest()", $e);
            }
            } else { die $jexception; }} finally {
            ($java::lang::Object::jloaded{'org::allbinary::logic::io::StreamUtil'} // java::lang::Object::jload('org::allbinary::logic::io::StreamUtil'))->getInstance()->close($response->getOutputStream());
            if (!(($java::lang::Object::jloaded{'org::allbinary::logic::io::StreamUtil'} // java::lang::Object::jload('org::allbinary::logic::io::StreamUtil'))->getInstance()->close($inputStream))) {
                $response->sendError(($javax::servlet::http::HttpServletResponse::SC_NOT_FOUND // java::lang::Object::jstatic('javax::servlet::http::HttpServletResponse', 'SC_NOT_FOUND')));
            }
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
        return "Serves Up Image From Local or Cloud";
}

use java::lang::Object ();
use java::io::ByteArrayOutputStream ();
# use java::io::IOException ();
use java::io::InputStream ();
# use javax::servlet::ServletException ();
# use javax::servlet::http::HttpServlet ();
# use javax::servlet::http::HttpServletRequest ();
# use javax::servlet::http::HttpServletResponse ();
# lazy: use org::allbinary::globals::URLGLOBALS ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::io::CloudStreamUtil ();
# lazy: use org::allbinary::logic::io::StreamUtil ();
# lazy: use org::allbinary::logic::io::file::AbFile ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
# lazy: use org::allbinary::servlet::BlisketServletUtil ();

1;

