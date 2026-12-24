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

package org::allbinary::logic::communication::http::file::upload::HttpFileUploadUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use Scalar::Util ();
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::logic::communication::http::file::upload::HttpFileUploadUtil'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::logic::communication::http::file::upload::HttpFileUploadUtil::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


# throws Exception
sub isValid {
    my ($self, $anyType) = @_;
        if (defined($anyType) && !(((defined($anyType) && !ref($anyType))))) {
            if ((Scalar::Util::blessed($anyType) && $anyType->isa('org::apache::commons::fileupload::FileItem'))) {
                return 1;
            } else {
                die java::lang::Throwable::jnew('java::lang::Exception', "Object Not Instance Of FileItem but is: " . (($java::lang::Object::jloaded{'org::allbinary::logic::java::anyType::clazz::ClassUtil'} // java::lang::Object::jload('org::allbinary::logic::java::anyType::clazz::ClassUtil'))->viewAll($anyType, ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{NEW_LINE}) // 'null'));
            }
        }
        return 0;
}


# throws Exception
sub log_j1_1 {
    my ($class, $fileItem) = @_;
        my $logUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        my $commonSeps = ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance();
        $stringBuffer->append("FileItem Log:");
        $stringBuffer->append($commonSeps->{NEW_LINE});
        $stringBuffer->append("Content Type:");
        $stringBuffer->append($fileItem->getContentType());
        $stringBuffer->append($commonSeps->{NEW_LINE});
        $stringBuffer->append("Field Name:");
        $stringBuffer->append($fileItem->getFieldName());
        $stringBuffer->append($commonSeps->{NEW_LINE});
        $stringBuffer->append("Name:");
        $stringBuffer->append($fileItem->getName());
        $stringBuffer->append($commonSeps->{NEW_LINE});
        $stringBuffer->append("Size:");
        $stringBuffer->append(" Not Calculated Yet");
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{HTTP})) {
            $logUtil->putF(java::lang::Object::jstring($stringBuffer), __PACKAGE__->getInstance(), "log()");
        }
}
BEGIN { *log_jsig_FileItemStream = \&log_j1_1; }


sub log_j1_2 {
    my ($class, $fileItem) = @_;
        my $logUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        my $commonSeps = ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance();
        $stringBuffer->append("FileItem Log:");
        $stringBuffer->append($commonSeps->{NEW_LINE});
        $stringBuffer->append("Content Type:");
        $stringBuffer->append($fileItem->getContentType());
        $stringBuffer->append($commonSeps->{NEW_LINE});
        $stringBuffer->append("Field Name:");
        $stringBuffer->append($fileItem->getFieldName());
        $stringBuffer->append($commonSeps->{NEW_LINE});
        $stringBuffer->append("Name:");
        $stringBuffer->append($fileItem->getName());
        $stringBuffer->append($commonSeps->{NEW_LINE});
        $stringBuffer->append("Size:");
        $stringBuffer->appendlong($fileItem->getSize());
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{HTTPREQUEST})) {
            $logUtil->putF(java::lang::Object::jstring($stringBuffer), __PACKAGE__->getInstance(), "log()");
        }
}
BEGIN { *log_jsig_FileItem = \&log_j1_2; }

sub log {
    my ($invocant, @arguments) = @_;
    return log_j1($invocant, @arguments) if scalar(@arguments) == 1;
    die "No method log takes " . scalar(@arguments) . " arguments";
}

sub log_j1 {
    my ($invocant, @arguments) = @_;
    return log_j1_1($invocant, @arguments) if 1 && (!defined($arguments[0]) || UNIVERSAL::isa($arguments[0], 'org::apache::commons::fileupload::FileItemStream'));
    return log_j1_2($invocant, @arguments);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::java::anyType::clazz::ClassUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::apache::commons::fileupload::FileItem ();
# lazy: use org::apache::commons::fileupload::FileItemStream ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();

1;

