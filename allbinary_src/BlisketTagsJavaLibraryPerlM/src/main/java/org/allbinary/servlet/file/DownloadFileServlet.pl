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

package org::allbinary::servlet::file::DownloadFileServlet;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{DOWNLOAD} = "download";
    $self->{DEFAULT_BUFFER_SIZE} = 16384;
}

sub new {
    my ($class) = @_;
    @{$java::lang::Object::jpre{$class}}{'DEFAULT_BUFFER_SIZE'} = (0); my $self = $class->SUPER::new();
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
            my $requestPath = $request->getRequestURI();
            if (!defined($requestPath)) {
                $response->sendError(($javax::servlet::http::HttpServletResponse::SC_NOT_FOUND // java::lang::Object::jstatic('javax::servlet::http::HttpServletResponse', 'SC_NOT_FOUND')));
                return;
            }
            my $beginIndex = index($requestPath, $self->{DOWNLOAD});
            my $filePath = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
            if ($beginIndex >= 0) {
                $filePath = (($beginIndex + length($self->{DOWNLOAD})) >= 0 && ($beginIndex + length($self->{DOWNLOAD})) <= length($requestPath) ? substr($requestPath, ($beginIndex + length($self->{DOWNLOAD}))) : java::lang::Object::jsubstring($requestPath, ($beginIndex + length($self->{DOWNLOAD}))));
            } else {
                $response->sendError(($javax::servlet::http::HttpServletResponse::SC_NOT_FOUND // java::lang::Object::jstatic('javax::servlet::http::HttpServletResponse', 'SC_NOT_FOUND')));
            }
            my $file = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::AbFile'} // java::lang::Object::jload('org::allbinary::logic::io::file::AbFile'))->createAbFile((($java::lang::Object::jloaded{'org::allbinary::globals::URLGLOBALS'} // java::lang::Object::jload('org::allbinary::globals::URLGLOBALS'))->getWebappPath() // 'null') . ($filePath // 'null'));
            if (!($file->exists())) {
                $response->sendError(($javax::servlet::http::HttpServletResponse::SC_NOT_FOUND // java::lang::Object::jstatic('javax::servlet::http::HttpServletResponse', 'SC_NOT_FOUND')));
                return;
            }
            my $hashMap = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
            my $authenticationHelper = 'admin::taghelpers::AuthenticationHelperFactory'->new()->getInstance($hashMap, $request);
            if ($authenticationHelper->isAuthenticated()) {
                if ('admin::taghelpers::AuthenticationHelperUtil'->getInstance()->isAuthorized($authenticationHelper, $filePath)) {
                    $inputStream = ($java::lang::Object::jloaded{'org::allbinary::logic::io::CloudStreamUtil'} // java::lang::Object::jload('org::allbinary::logic::io::CloudStreamUtil'))->getInstance()->getFile($file);
                    my $contentType = $self->getServletContext()->getMimeType($file->getName());
                    if (!defined($contentType)) {
                        $contentType = "application/octet-stream";
                    }
                    $response->reset();
                    $response->setBufferSize($self->{DEFAULT_BUFFER_SIZE});
                    $response->setContentType($contentType);
                    $response->setHeader("Content-Length", ("" . ((java::lang::Object::jstring_call($file, 'length') // 'null'))));
                    my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
                    $stringBuffer->append("attachment; filename=\"");
                    $stringBuffer->append($file->getName());
                    $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{QUOTE});
                    $response->setHeader("Content-Disposition", java::lang::Object::jstring($stringBuffer));
                    ($java::lang::Object::jloaded{'org::allbinary::logic::io::StreamUtil'} // java::lang::Object::jload('org::allbinary::logic::io::StreamUtil'))->getInstance()->get($inputStream, $response->getOutputStream(), [(0) x (16348)]);
                } else {
                    $response->sendError(($javax::servlet::http::HttpServletResponse::SC_UNAUTHORIZED // java::lang::Object::jstatic('javax::servlet::http::HttpServletResponse', 'SC_UNAUTHORIZED')), "You are not Authorized");
                }
            } else {
                $response->sendError(($javax::servlet::http::HttpServletResponse::SC_UNAUTHORIZED // java::lang::Object::jstatic('javax::servlet::http::HttpServletResponse', 'SC_UNAUTHORIZED')), "Please Login");
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEWERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "processRequest()", $e);
            }
            $response->sendError(($javax::servlet::http::HttpServletResponse::SC_NOT_FOUND // java::lang::Object::jstatic('javax::servlet::http::HttpServletResponse', 'SC_NOT_FOUND')));
            } else { die $jexception; }} finally {
            ($java::lang::Object::jloaded{'org::allbinary::logic::io::StreamUtil'} // java::lang::Object::jload('org::allbinary::logic::io::StreamUtil'))->getInstance()->close($response->getOutputStream());
            if (!(($java::lang::Object::jloaded{'org::allbinary::logic::io::StreamUtil'} // java::lang::Object::jload('org::allbinary::logic::io::StreamUtil'))->getInstance()->close($inputStream))) {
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
        return "Serves Up Cloud Files";
}

use java::lang::Object ();
# use java::io::IOException ();
use java::io::InputStream ();
use java::util::HashMap ();
# use javax::servlet::ServletException ();
# use javax::servlet::http::HttpServlet ();
# use javax::servlet::http::HttpServletRequest ();
# use javax::servlet::http::HttpServletResponse ();
use admin::taghelpers::AuthenticationHelper ();
use admin::taghelpers::AuthenticationHelperFactory ();
use admin::taghelpers::AuthenticationHelperUtil ();
# lazy: use org::allbinary::globals::URLGLOBALS ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::io::CloudStreamUtil ();
# lazy: use org::allbinary::logic::io::StreamUtil ();
# lazy: use org::allbinary::logic::io::file::AbFile ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::servlet::BlisketServletUtil ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();

1;

