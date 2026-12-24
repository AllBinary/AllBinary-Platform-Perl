#
# AllBinary Open License Version 1
# Copyright (c) 2022 AllBinary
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

package org::allbinary::graphics::displayable::screen::WebCommandProcessor;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::graphics::displayable::screen::WebCommandProcessor'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{aboutCommandProcessor} = ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::screen::AboutCommandProcessor'} // java::lang::Object::jload('org::allbinary::graphics::displayable::screen::AboutCommandProcessor'))->getInstance();
    $self->{WEB_VIEW_ACTIVITY} = "org.allbinary.android.activity.WebViewActivity";
    $self->{list} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::graphics::displayable::screen::WebCommandProcessor::instance;
}


sub process {
    my ($self, $midletCommandListener, $command, $canvas) = @_;
        try {
            my $context = $self->{aboutCommandProcessor}->getContext();
            my $intent = 'android::content::Intent'->new($context, ($java::lang::Object::jloaded{'org::allbinary::TsUtil'} // java::lang::Object::jload('org::allbinary::TsUtil'))->getInstance()->getClassClassLoader($self)->loadClass($self->{WEB_VIEW_ACTIVITY}));
            $intent->putExtra($self->{aboutCommandProcessor}->{URL}, $self->{list}->removeAt(0));
            $intent->setFlags(($android::content::Intent::FLAG_ACTIVITY_NEW_TASK // java::lang::Object::jstatic('android::content::Intent', 'FLAG_ACTIVITY_NEW_TASK')));
            $context->startActivity($intent);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::ClassNotFoundException')) { my $e = $jexception;
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            $self->{logUtil}->put($commonStrings->{EXCEPTION}, $self, "process", $e);
            } else { die $jexception; }}
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# use android::content::Context ();
# lazy: use javax::microedition::lcdui::Canvas ();
# lazy: use javax::microedition::lcdui::Command ();
# lazy: use javax::microedition::lcdui::CommandListener ();
# use android::content::Intent ();
# lazy: use org::allbinary::TsUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::graphics::displayable::screen::AboutCommandProcessor ();

1;

