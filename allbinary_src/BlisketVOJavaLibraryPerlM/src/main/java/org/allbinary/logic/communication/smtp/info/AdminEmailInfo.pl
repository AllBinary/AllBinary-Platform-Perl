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

package org::allbinary::logic::communication::smtp::info::AdminEmailInfo;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::communication::smtp::info::BasicEmailInfo';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
}


sub new {
    my ($class, $subject, $textBody) = @_;
    my $self = $class->SUPER::new($subject, $textBody);
    _init_fields($self);
        # super(...) made $self above
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{EMAILLOGGING})) {
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            $self->{logUtil}->putF($commonStrings->{START}, $self, $commonStrings->{CONSTRUCTOR});
        }
        $self->init();
    return $self;
}


# throws Exception
sub init {
    my ($self) = @_;
    return $self->SUPER::init(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::init');
        my $adminConfigurationInterface = ($java::lang::Object::jloaded{'org::allbinary::business::user::modules::admin::configuration::AdminConfiguration'} // java::lang::Object::jload('org::allbinary::business::user::modules::admin::configuration::AdminConfiguration'))->new();
        my $contextConfigurationInterface = $adminConfigurationInterface->getContextConfigurationInterface();
        my $emailServerConfigurationInterface = $contextConfigurationInterface->getEmailServerConfigurationInterface();
        $self->setEmailServerConfigurationInterface($emailServerConfigurationInterface);
}

use java::lang::Object ();
# lazy: use org::allbinary::business::context::configuration::ContextConfigurationInterface ();
# lazy: use org::allbinary::business::user::modules::admin::configuration::AdminConfiguration ();
# lazy: use org::allbinary::business::user::modules::admin::configuration::AdminConfigurationInterface ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::communication::smtp::configuration::server::EmailServerConfigurationInterface ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use org::allbinary::logic::communication::smtp::info::BasicEmailInfo ();

1;

