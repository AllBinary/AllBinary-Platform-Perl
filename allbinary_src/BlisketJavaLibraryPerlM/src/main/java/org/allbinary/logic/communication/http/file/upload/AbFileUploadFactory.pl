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

package org::allbinary::logic::communication::http::file::upload::AbFileUploadFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::logic::communication::http::file::upload::AbFileUploadFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::logic::communication::http::file::upload::AbFileUploadFactory::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


# throws Exception
sub getFileItemStreamList {
    my ($self, $httpServletRequest) = @_;
        try {
            my $fileUpload = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::file::upload::AbFileUpload'} // java::lang::Object::jload('org::allbinary::logic::communication::http::file::upload::AbFileUpload'))->new(($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::AbFileItemFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::http::AbFileItemFactory'))->new());
            my $iterator = $fileUpload->getItemIterator_jsig_HttpServletRequest($httpServletRequest);
            my $items = 'java::util::ArrayList'->new();
            while ($iterator->hasNext()) {
                my $fileItemStream = $iterator->next();
                ($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::file::upload::HttpFileUploadUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::http::file::upload::HttpFileUploadUtil'))->log_jsig_FileItemStream($fileItemStream);
                my $fileItem = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::file::upload::AbFileItem'} // java::lang::Object::jload('org::allbinary::logic::communication::http::file::upload::AbFileItem'))->new($fileItemStream->getName(), $fileItemStream->getFieldName(), ($java::lang::Object::jloaded{'org::apache::commons::fileupload::FileItemUtil'} // java::lang::Object::jload('org::apache::commons::fileupload::FileItemUtil'))->getInstance()->getBytes($fileItemStream));
                $items->add($fileItem);
            }
            return $items;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{HTTPERROR})) {
                my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
                $self->{logUtil}->put($commonStrings->{EXCEPTION}, $self, "get()", $e);
            }
            die $e;
            } else { die $jexception; }}
}


# throws Exception
sub getFileItemList {
    my ($self, $httpServletRequest) = @_;
        try {
            my $abFileUpload = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::file::upload::AbFileUpload'} // java::lang::Object::jload('org::allbinary::logic::communication::http::file::upload::AbFileUpload'))->new(($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::AbFileItemFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::http::AbFileItemFactory'))->new());
            return $abFileUpload->parseRequest($httpServletRequest);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{HTTPERROR})) {
                $self->{logUtil}->put($commonStrings->{EXCEPTION}, $self, "get()", $e);
            }
            die $e;
            } else { die $jexception; }}
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use java::util::ArrayList ();
# use java::util::List ();
# use javax::servlet::http::HttpServletRequest ();
# lazy: use org::allbinary::logic::communication::http::AbFileItemFactory ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::apache::commons::fileupload::FileItemIterator ();
# lazy: use org::apache::commons::fileupload::FileItemStream ();
# lazy: use org::apache::commons::fileupload::FileItemUtil ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
# lazy: use org::allbinary::logic::communication::http::file::upload::AbFileUpload ();
# lazy: use org::allbinary::logic::communication::http::file::upload::HttpFileUploadUtil ();
# lazy: use org::allbinary::logic::communication::http::file::upload::AbFileItem ();

1;

