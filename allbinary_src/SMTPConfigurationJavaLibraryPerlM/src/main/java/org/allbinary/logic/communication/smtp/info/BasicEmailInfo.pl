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

package org::allbinary::logic::communication::smtp::info::BasicEmailInfo;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{subject} = undef unless exists $self->{subject};
    $self->{textBody} = undef unless exists $self->{textBody};
    $self->{emailServerConfigurationInterface} = undef unless exists $self->{emailServerConfigurationInterface};
}


sub new {
    my ($class, $subject, $textBody) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{EMAILLOGGING})) {
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            $self->{logUtil}->putF($commonStrings->{START}, $self, $commonStrings->{CONSTRUCTOR});
        }
        $self->{subject} = $subject;
        $self->{textBody} = $textBody;
    return $self;
}


sub getSubject {
    my ($self) = @_;
        return $self->{subject};
}


sub getTextBody {
    my ($self) = @_;
        return $self->{textBody};
}


sub getEmailServerConfigurationInterface {
    my ($self) = @_;
        return $self->{emailServerConfigurationInterface};
}


sub setEmailServerConfigurationInterface {
    my ($self, $emailServerConfigurationInterface) = @_;
        $self->{emailServerConfigurationInterface} = $emailServerConfigurationInterface;
}


sub toString {
    my ($self) = @_;
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append(java::lang::Object::jstring($self->getEmailServerConfigurationInterface()));
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{NEW_LINE});
        $stringBuffer->append("Subject: \n");
        $stringBuffer->append($self->getSubject());
        $stringBuffer->append("\nText Body: \n");
        $stringBuffer->append($self->getTextBody());
        return java::lang::Object::jstring($stringBuffer);
}


# throws Exception
sub init {
    my ($self) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}

use java::lang::Object ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfigurationInterface ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();

1;

