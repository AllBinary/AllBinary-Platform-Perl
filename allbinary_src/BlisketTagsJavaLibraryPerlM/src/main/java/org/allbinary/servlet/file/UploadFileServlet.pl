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

package org::allbinary::servlet::file::UploadFileServlet;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{requestHashMap} = undef unless exists $self->{requestHashMap};
    $self->{fileName} = undef unless exists $self->{fileName};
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
        my $isError = 0;
        my $inputStream = undef;
        try {
            ($java::lang::Object::jloaded{'org::allbinary::servlet::BlisketServletUtil'} // java::lang::Object::jload('org::allbinary::servlet::BlisketServletUtil'))->getInstance()->init($request);
            $self->{requestHashMap} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::request::MultipartRequestParams'} // java::lang::Object::jload('org::allbinary::logic::communication::http::request::MultipartRequestParams'))->new($request)->toHashMap();
            my $filePath = $self->{requestHashMap}->get(($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::file::upload::FileUploadData'} // java::lang::Object::jload('org::allbinary::logic::communication::http::file::upload::FileUploadData'))->getInstance()->{UPLOAD_TO_FILE_PATH});
            if (!defined($filePath)) {
                $isError = 1;
                $response->sendError(($javax::servlet::http::HttpServletResponse::SC_NOT_FOUND // java::lang::Object::jstatic('javax::servlet::http::HttpServletResponse', 'SC_NOT_FOUND')));
                return;
            }
            my $hashMap = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
            my $authenticationHelper = 'admin::taghelpers::AuthenticationHelperFactory'->new()->getInstance($hashMap, $request);
            if ($authenticationHelper->isAuthenticated()) {
                if ('admin::taghelpers::AuthenticationHelperUtil'->getInstance()->isAuthorized($authenticationHelper, $filePath)) {
                    $self->saveFile($filePath);
                    $response->setContentType("text/plain");
                    $response->getOutputStream()->write([unpack("C*", "OK!")]);
                } else {
                    $isError = 1;
                    $response->sendError(($javax::servlet::http::HttpServletResponse::SC_UNAUTHORIZED // java::lang::Object::jstatic('javax::servlet::http::HttpServletResponse', 'SC_UNAUTHORIZED')), "You are not Authorized");
                }
            } else {
                $isError = 1;
                $response->sendError(($javax::servlet::http::HttpServletResponse::SC_UNAUTHORIZED // java::lang::Object::jstatic('javax::servlet::http::HttpServletResponse', 'SC_UNAUTHORIZED')), "Please Login");
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEWERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "processRequest()", $e);
            }
            $isError = 1;
            $response->sendError(($javax::servlet::http::HttpServletResponse::SC_NOT_FOUND // java::lang::Object::jstatic('javax::servlet::http::HttpServletResponse', 'SC_NOT_FOUND')));
            } else { die $jexception; }} finally {
            if (!($isError)) {
                ($java::lang::Object::jloaded{'org::allbinary::logic::io::StreamUtil'} // java::lang::Object::jload('org::allbinary::logic::io::StreamUtil'))->getInstance()->close($response->getOutputStream());
            }
            if (!(($java::lang::Object::jloaded{'org::allbinary::logic::io::StreamUtil'} // java::lang::Object::jload('org::allbinary::logic::io::StreamUtil'))->getInstance()->close($inputStream))) {
            }
        }
}


# throws Exception
sub saveFile {
    my ($self, $filePath) = @_;
    return $self->SUPER::saveFile(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::saveFile');
        my $fileOutputStream = undef;
        try {
            my $fileItem = $self->{requestHashMap}->get(($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::file::upload::FileUploadData'} // java::lang::Object::jload('org::allbinary::logic::communication::http::file::upload::FileUploadData'))->getInstance()->{FILE_DATA});
            if (defined($fileItem) && $fileItem->getSize() > 1) {
                $self->{fileName} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::request::HttpRequestUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::http::request::HttpRequestUtil'))->getInstance()->generateFileName($fileItem->getName());
                if ((substr($filePath, -length("/")) eq "/") || (substr($filePath, -length("\\")) eq "\\")) {
                    $filePath = ($filePath // 'null') . ($self->{fileName} // 'null');
                }
                my $file = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::AbFile'} // java::lang::Object::jload('org::allbinary::logic::io::file::AbFile'))->createAbFile((($java::lang::Object::jloaded{'org::allbinary::globals::URLGLOBALS'} // java::lang::Object::jload('org::allbinary::globals::URLGLOBALS'))->getWebappPath() // 'null') . ($filePath // 'null'));
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{HTTPREQUEST})) {
                    my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
                    $stringBuffer->append("Uploaded File: ");
                    $stringBuffer->append($self->{fileName});
                    $stringBuffer->append(" New File: ");
                    $stringBuffer->append($file->getPath());
                    $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "saveFile()");
                }
                ($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::file::upload::HttpFileUploadUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::http::file::upload::HttpFileUploadUtil'))->log($fileItem);
                my $byteArray = $fileItem->get();
                if ($file->isFile()) {
                    $file->delete();
                    $file->createNewFile();
                }
                $fileOutputStream = ($java::lang::Object::jloaded{'org::allbinary::logic::io::AbFileOutputStream'} // java::lang::Object::jload('org::allbinary::logic::io::AbFileOutputStream'))->createFromAbFile($file);
                $fileOutputStream->write($byteArray);
            }
        } catch ($exception) { die $exception; } finally {
            if (defined($fileOutputStream)) {
                $fileOutputStream->close();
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
        return "Upload Cloud Files";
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
# lazy: use org::allbinary::logic::communication::http::file::upload::FileUploadData ();
# lazy: use org::allbinary::logic::communication::http::file::upload::HttpFileUploadUtil ();
# lazy: use org::allbinary::logic::communication::http::request::HttpRequestUtil ();
# lazy: use org::allbinary::logic::communication::http::request::MultipartRequestParams ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::io::AbFileOutputStream ();
# lazy: use org::allbinary::logic::io::StreamUtil ();
# lazy: use org::allbinary::logic::io::file::AbFile ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::servlet::BlisketServletUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::apache::commons::fileupload::FileItem ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();

1;

