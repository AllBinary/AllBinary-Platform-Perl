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

package org::allbinary::content::NotificationUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use Time::HiRes ();
use parent -norequire,'java::lang::Object';

tie our $SINGLETON, 'java::lang::LazyStatic', sub { 'org::allbinary::content::NotificationUtil'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{notificationManager} = ($java::lang::Object::jloaded{'org::allbinary::data::resource::ResourceUtil'} // java::lang::Object::jload('org::allbinary::data::resource::ResourceUtil'))->getInstance()->getContext()->getSystemService(java::lang::Object::jstatic('org::allbinary::content::NotificationUtil', 'Context')->{NOTIFICATION_SERVICE});
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::content::NotificationUtil::SINGLETON;
}


sub notify {
    my ($self, $command, $resource, $message) = @_;
        my $context = ($java::lang::Object::jloaded{'org::allbinary::data::resource::ResourceUtil'} // java::lang::Object::jload('org::allbinary::data::resource::ResourceUtil'))->getInstance()->getContext();
        my $intent = ($java::lang::Object::jloaded{'org::allbinary::content::CommandUriAction'} // java::lang::Object::jload('org::allbinary::content::CommandUriAction'))->getInstance()->getIntent($command);
        my $integer = ($java::lang::Object::jloaded{'org::allbinary::data::resource::ResourceUtil'} // java::lang::Object::jload('org::allbinary::data::resource::ResourceUtil'))->getInstance()->getResourceId($resource);
        my $notification = ($java::lang::Object::jloaded{'org::allbinary::content::Notification'} // java::lang::Object::jload('org::allbinary::content::Notification'))->new(int($integer // java::lang::Object::jnpe()), $message, int(Time::HiRes::time() * 1000));
        my $pendingIntent = java::lang::Object::jstatic('org::allbinary::content::NotificationUtil', 'PendingIntent')->getActivity($context, 0, $intent, 0);
        $notification->setLatestEventInfo($context, $command->getLabel(), $message, $pendingIntent);
        java::lang::Object::notify($self->{notificationManager}, ($java::lang::Object::jloaded{'org::allbinary::TsUtil'} // java::lang::Object::jload('org::allbinary::TsUtil'))->getInstance()->hashCode($command), $notification);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Command ();
# lazy: use org::allbinary::data::resource::ResourceUtil ();
# lazy: use org::allbinary::TsUtil ();
# lazy: use org::allbinary::content::CommandUriAction ();
use java::lang::System ();

1;

