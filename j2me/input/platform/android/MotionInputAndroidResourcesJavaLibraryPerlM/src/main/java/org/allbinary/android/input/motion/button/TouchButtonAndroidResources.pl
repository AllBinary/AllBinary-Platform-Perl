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

package org::allbinary::android::input::motion::button::TouchButtonAndroidResources;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::init::Init';


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    return $self;
}


sub init {
    my ($self) = @_;
    return $self->SUPER::init(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::init');
        my $resourceUtil = ($java::lang::Object::jloaded{'org::allbinary::data::resource::ResourceUtil'} // java::lang::Object::jload('org::allbinary::data::resource::ResourceUtil'))->getInstance();
        my $androidResources = ($java::lang::Object::jloaded{'org::allbinary::AndroidResources'} // java::lang::Object::jload('org::allbinary::AndroidResources'))->getInstance();
        my $RESOURCE_STRING_ARRAY = [($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButtonBlankResource'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButtonBlankResource'))->getInstance(), ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButtonGenericActionResource'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButtonGenericActionResource'))->getInstance(), ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButtonStartResource'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButtonStartResource'))->getInstance(), ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButtonUpResource'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButtonUpResource'))->getInstance(), ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButtonDownResource'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButtonDownResource'))->getInstance(), ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButtonTurnLeftResource'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButtonTurnLeftResource'))->getInstance(), ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButtonTurnRightResource'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButtonTurnRightResource'))->getInstance(), ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButtonStrafeLeftResource'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButtonStrafeLeftResource'))->getInstance(), ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButtonStrafeRightResource'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButtonStrafeRightResource'))->getInstance()];
        my $RESOURCE_ARRAY = [(0) x (scalar(@{$RESOURCE_STRING_ARRAY}))];
        if (($java::lang::Object::jloaded{'org::allbinary::input::motion::button::CommonButtons'} // java::lang::Object::jload('org::allbinary::input::motion::button::CommonButtons'))->getInstance()->{STANDARD_BUTTON_SIZE} == 128) {
            $RESOURCE_ARRAY->[0] = $androidResources->{raw}->{touch_button_128_by_128};
            $RESOURCE_ARRAY->[1] = $androidResources->{raw}->{touch_button_generic_action_128_by_128};
            $RESOURCE_ARRAY->[2] = $androidResources->{raw}->{touch_button_start_128_by_128};
            $RESOURCE_ARRAY->[3] = $androidResources->{raw}->{touch_button_up_arrow_128_by_128};
            $RESOURCE_ARRAY->[4] = $androidResources->{raw}->{touch_button_down_arrow_128_by_128};
            $RESOURCE_ARRAY->[5] = $androidResources->{raw}->{touch_button_turn_left_arrow_128_by_128};
            $RESOURCE_ARRAY->[6] = $androidResources->{raw}->{touch_button_turn_right_arrow_128_by_128};
            $RESOURCE_ARRAY->[7] = $androidResources->{raw}->{touch_button_strafe_left_arrow_128_by_128};
            $RESOURCE_ARRAY->[8] = $androidResources->{raw}->{touch_button_strafe_right_arrow_128_by_128};
            if (($java::lang::Object::jloaded{'org::allbinary::logic::system::os::OperatingSystemFactory'} // java::lang::Object::jload('org::allbinary::logic::system::os::OperatingSystemFactory'))->getInstance()->getOperatingSystemInstance()->isOverScan()) {
                $resourceUtil->addResource($RESOURCE_STRING_ARRAY->[2]->{HINT}, ("" . ($androidResources->{raw}->{ouya_o})));
            }
        } else {
            $RESOURCE_ARRAY->[0] = $androidResources->{raw}->{touch_button_64_by_64};
            $RESOURCE_ARRAY->[1] = $androidResources->{raw}->{touch_button_generic_action_64_by_64};
            $RESOURCE_ARRAY->[2] = $androidResources->{raw}->{touch_button_start_64_by_64};
            $RESOURCE_ARRAY->[3] = $androidResources->{raw}->{touch_button_up_arrow_64_by_64};
            $RESOURCE_ARRAY->[4] = $androidResources->{raw}->{touch_button_down_arrow_64_by_64};
            $RESOURCE_ARRAY->[5] = $androidResources->{raw}->{touch_button_turn_left_arrow_64_by_64};
            $RESOURCE_ARRAY->[6] = $androidResources->{raw}->{touch_button_turn_right_arrow_64_by_64};
            $RESOURCE_ARRAY->[7] = $androidResources->{raw}->{touch_button_strafe_left_arrow_64_by_64};
            $RESOURCE_ARRAY->[8] = $androidResources->{raw}->{touch_button_strafe_right_arrow_64_by_64};
        }
        for (my $index = 0; $index < scalar(@{$RESOURCE_ARRAY}); $index++) {
            $resourceUtil->addResource($RESOURCE_STRING_ARRAY->[$index]->{RESOURCE}, ("" . ($RESOURCE_ARRAY->[$index])));
        }
}

use java::lang::Object ();
# lazy: use org::allbinary::AndroidResources ();
# lazy: use org::allbinary::data::resource::ResourceUtil ();
use org::allbinary::init::Init ();
# lazy: use org::allbinary::input::motion::button::CommonButtons ();
# lazy: use org::allbinary::input::motion::button::TouchButtonBlankResource ();
# lazy: use org::allbinary::input::motion::button::TouchButtonDownResource ();
# lazy: use org::allbinary::input::motion::button::TouchButtonGenericActionResource ();
# lazy: use org::allbinary::input::motion::button::TouchButtonResource ();
# lazy: use org::allbinary::input::motion::button::TouchButtonStartResource ();
# lazy: use org::allbinary::input::motion::button::TouchButtonStrafeLeftResource ();
# lazy: use org::allbinary::input::motion::button::TouchButtonStrafeRightResource ();
# lazy: use org::allbinary::input::motion::button::TouchButtonTurnLeftResource ();
# lazy: use org::allbinary::input::motion::button::TouchButtonTurnRightResource ();
# lazy: use org::allbinary::input::motion::button::TouchButtonUpResource ();
# lazy: use org::allbinary::logic::system::os::OperatingSystemFactory ();

1;

