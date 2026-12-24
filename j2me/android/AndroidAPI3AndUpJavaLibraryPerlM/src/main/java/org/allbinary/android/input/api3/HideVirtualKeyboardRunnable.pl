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

package org::allbinary::android::input::api3::HideVirtualKeyboardRunnable;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{activity} = undef unless exists $self->{activity};
}


sub new {
    my ($class, $activity) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{activity} = $activity;
    return $self;
}


sub run {
    my ($self) = @_;
        my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
        try {
            my $inputMethodManager = $self->{activity}->getSystemService(($android::content::Context::INPUT_METHOD_SERVICE // java::lang::Object::jstatic('android::content::Context', 'INPUT_METHOD_SERVICE')));
            my $viewCompositeInterface = $self->{activity};
            if (!defined($viewCompositeInterface)) {
                ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::ForcedLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::ForcedLogUtil'))->log("Activity Null", $self);
            }
            my $view = $viewCompositeInterface->getView();
            if (!defined($view->getWindowToken())) {
                $self->{logUtil}->putF("Unable to hide virtual keyboard as window token is null - This usually happens during loading when the view is not attached to a window", $self, $commonStrings->{RUN});
                return;
            }
            my $token = $view->getWindowToken();
            $inputMethodManager->hideSoftInputFromWindow($token, 0);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($commonStrings->{EXCEPTION}, $self, $commonStrings->{RUN}, $e);
            } else { die $jexception; }}
}

use java::lang::Object ();
# use android::app::Activity ();
# use android::content::Context ();
# use android::os::IBinder ();
# use android::view::View ();
# use android::view::inputmethod::InputMethodManager ();
# lazy: use org::allbinary::android::activity::ViewCompositeInterface ();
# lazy: use org::allbinary::logic::communication::log::ForcedLogUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::string::CommonStrings ();

1;

