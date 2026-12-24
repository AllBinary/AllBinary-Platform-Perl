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
use parent -norequire,'java::lang::Object';

tie our $SINGLETON, 'java::lang::LazyStatic', sub { 'org::allbinary::content::NotificationUtil'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{notificationManager} = ($java::lang::Object::jloaded{'org::allbinary::data::resource::ResourceUtil'} // java::lang::Object::jload('org::allbinary::data::resource::ResourceUtil'))->getInstance()->getContext()->getSystemService(($android::content::Context::NOTIFICATION_SERVICE // java::lang::Object::jstatic('android::content::Context', 'NOTIFICATION_SERVICE')));
    $self->{notificationBuilder} = undef unless exists $self->{notificationBuilder};
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::content::NotificationUtil::SINGLETON;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        my $SDK_VERSION = ($java::lang::Object::jloaded{'org::allbinary::android::AndroidInfoFactory'} // java::lang::Object::jload('org::allbinary::android::AndroidInfoFactory'))->getInstance()->getVersion();
        if ($SDK_VERSION > 22) {
            $self->{notificationBuilder} = ($java::lang::Object::jloaded{'org::allbinary::content::NotificationBuilderAPI23'} // java::lang::Object::jload('org::allbinary::content::NotificationBuilderAPI23'))->new();
        } else {
            $self->{notificationBuilder} = ($org::allbinary::content::NotificationBuilder::NULL_NOTIFICATION_BUILDER // java::lang::Object::jstatic('org::allbinary::content::NotificationBuilder', 'NULL_NOTIFICATION_BUILDER'));
        }
    return $self;
}


sub notify {
    my ($self, $command, $resource, $message) = @_;
        my $context = ($java::lang::Object::jloaded{'org::allbinary::data::resource::ResourceUtil'} // java::lang::Object::jload('org::allbinary::data::resource::ResourceUtil'))->getInstance()->getContext();
        my $intent = ($java::lang::Object::jloaded{'org::allbinary::content::CommandUriAction'} // java::lang::Object::jload('org::allbinary::content::CommandUriAction'))->getInstance()->getIntent($command);
        my $integer = ($java::lang::Object::jloaded{'org::allbinary::data::resource::ResourceUtil'} // java::lang::Object::jload('org::allbinary::data::resource::ResourceUtil'))->getInstance()->getResourceId($resource);
        my $FLAG_IMMUTABLE = ((((1 << 26) & 4294967295) ^ 2147483648) - 2147483648);
        my $SDK_VERSION = ($java::lang::Object::jloaded{'org::allbinary::android::AndroidInfoFactory'} // java::lang::Object::jload('org::allbinary::android::AndroidInfoFactory'))->getInstance()->getVersion();
        my $pendingIntent = 'android::app::PendingIntent'->getActivity($context, 0, $intent, ($SDK_VERSION > 22 ? $FLAG_IMMUTABLE : 0));
        if (!defined($self->{notificationBuilder})) {
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            $self->{logUtil}->putF($commonStrings->{EXCEPTION}, $self, $commonStrings->{NOT_IMPLEMENTED});
            return;
        }
        $self->{notificationBuilder}->build($context, $command, $message, $integer, $pendingIntent);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Command ();
# use android::app::Notification ();
# use android::app::NotificationManager ();
# use android::app::PendingIntent ();
# use android::content::Context ();
# use android::content::Intent ();
# lazy: use org::allbinary::android::AndroidInfoFactory ();
# lazy: use org::allbinary::data::resource::ResourceUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
use org::allbinary::content::NotificationBuilder ();
# lazy: use org::allbinary::content::NotificationBuilderAPI23 ();
# lazy: use org::allbinary::content::CommandUriAction ();

1;

