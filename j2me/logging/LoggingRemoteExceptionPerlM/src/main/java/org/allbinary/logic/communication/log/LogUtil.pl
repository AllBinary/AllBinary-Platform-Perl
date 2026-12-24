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

#ActualPlatform
package org::allbinary::logic::communication::log::LogUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::logic::communication::log::LogUtil'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{MESSAGE} = "message";
    $self->{isFirstException} = 1;
    $self->{timeDelayHelper} = ($java::lang::Object::jloaded{'org::allbinary::time::TimeDelayHelper'} // java::lang::Object::jload('org::allbinary::time::TimeDelayHelper'))->new(200000);
    $self->{abeClientInformation} = undef unless exists $self->{abeClientInformation};
    $self->{stringBuffer} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::logic::communication::log::LogUtil::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub putL {
    my ($self, $log) = @_;
        if (!defined($log)) {
            return;
        }
        my $specialMessage = $log->getSpecialMessage();
        my $anyType = $log->getObject();
        my $functionName = $log->getFunctionName();
        my $exception = $log->getThrowable();
        $self->put($specialMessage, $anyType, $functionName, $exception);
}


sub putF {
    my ($self, $specialMessage, $anyType, $functionName) = @_;
}


sub putFS {
    my ($self, $specialMessage, $className, $functionName) = @_;
}


sub put {
    my ($self, $specialMessage, $anyType, $functionName, $exception) = @_;
        if (defined($exception)) {
            if (ref($exception)->compareTo(((($java::lang::Object::jloaded{'org::apache::xmlrpc::XmlRpcException'} // java::lang::Object::jload('org::apache::xmlrpc::XmlRpcException'))) =~ s/::/./gr)) == 0) {
                return;
            }
            if (ref($exception)->compareTo((('java::io::IOException') =~ s/::/./gr)) == 0) {
                return;
            }
            if ($self->{isFirstException} || $self->{timeDelayHelper}->isTimeTNT()) {
                my $className = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance()->{EMPTY};
                $self->{isFirstException} = 0;
                if (defined($anyType) && defined(ref($anyType))) {
                    $className = ("" . ref($anyType));
                }
                my $message = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogFormatUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogFormatUtil'))->getInstance()->get($className, $functionName, $specialMessage, $exception);
                try {
                    print("Eeeek", "\n");
                    if (!defined($self->{abeClientInformation})) {
                        die java::lang::Throwable::jnew('java::lang::RuntimeException');
                    }
                    my $hashtable = $self->{abeClientInformation}->toHashtable();
                    $self->{stringBuffer}->delete(0, java::lang::Object::jstring_call($self->{stringBuffer}, 'length'));
                    $self->{stringBuffer}->append($message);
                    $self->{stringBuffer}->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{SPACE});
                    $self->{stringBuffer}->append(($java::lang::Object::jloaded{'org::allbinary::canvas::SpecialMessageUtil'} // java::lang::Object::jload('org::allbinary::canvas::SpecialMessageUtil'))->getInstance()->get());
                    $hashtable->put($self->{MESSAGE}, java::lang::Object::jstring($self->{stringBuffer}));
                    ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::XmlRpcRemoteLogClient'} // java::lang::Object::jload('org::allbinary::logic::communication::log::XmlRpcRemoteLogClient'))->new($self->{abeClientInformation})->get($hashtable);
                } catch ($jexception) {
                    $jexception = java::lang::Throwable::jwrap($jexception);
                    if (1) { my $e = $jexception;
                    print("Exception", "\n");
                    java::lang::Throwable::jwrap($e)->printStackTrace();
                    } else { die $jexception; }
            }
            }
        }
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# use java::io::IOException ();
# lazy: use org::apache::xmlrpc::XmlRpcException ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
# lazy: use org::allbinary::canvas::SpecialMessageUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::time::TimeDelayHelper ();
# lazy: use org::allbinary::util::ABHashtable ();
# lazy: use org::allbinary::logic::communication::log::LogFormatUtil ();
use java::lang::System ();
# lazy: use org::allbinary::logic::communication::log::XmlRpcRemoteLogClient ();

1;

