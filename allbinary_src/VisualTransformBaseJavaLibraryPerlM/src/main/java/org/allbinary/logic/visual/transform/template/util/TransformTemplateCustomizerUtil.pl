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

package org::allbinary::logic::visual::transform::template::util::TransformTemplateCustomizerUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::logic::visual::transform::template::util::TransformTemplateCustomizerUtil'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{CUSTOMIZER_NAME} = undef unless exists $self->{CUSTOMIZER_NAME};
    $self->{BODY_VIEWNAMEKEY} = undef unless exists $self->{BODY_VIEWNAMEKEY};
    $self->{TITLE_VIEWNAMEKEY} = undef unless exists $self->{TITLE_VIEWNAMEKEY};
    $self->{GLOBALS_NEW} = undef unless exists $self->{GLOBALS_NEW};
    $self->{GLOBALS_INSERT} = undef unless exists $self->{GLOBALS_INSERT};
    $self->{GLOBALS_DELETE} = undef unless exists $self->{GLOBALS_DELETE};
    $self->{GLOBALS_EDIT} = undef unless exists $self->{GLOBALS_EDIT};
    $self->{GLOBALS_UPDATE} = undef unless exists $self->{GLOBALS_UPDATE};
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::logic::visual::transform::template::util::TransformTemplateCustomizerUtil::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
        my $SPACE = ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{SPACE};
        $self->{CUSTOMIZER_NAME} = ($SPACE // 'null') . (($org::allbinary::logic::visual::transform::info::CustomizerTransformInfoData::NAME // java::lang::Object::jstatic('org::allbinary::logic::visual::transform::info::CustomizerTransformInfoData', 'NAME')) // 'null');
        $self->{BODY_VIEWNAMEKEY} = ($SPACE // 'null') . (($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::template::customizer::bodies::BodyData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::template::customizer::bodies::BodyData'))->getInstance()->{VIEWNAMEKEY} // 'null');
        $self->{TITLE_VIEWNAMEKEY} = ($SPACE // 'null') . (($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::template::customizer::widgets::title::TitleData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::template::customizer::widgets::title::TitleData'))->getInstance()->{VIEWNAMEKEY} // 'null');
        $self->{GLOBALS_NEW} = (($org::allbinary::globals::GLOBALS2::NEW // java::lang::Object::jstatic('org::allbinary::globals::GLOBALS2', 'NEW')) // 'null') . ($SPACE // 'null');
        $self->{GLOBALS_INSERT} = ($commonStrings->{INSERT} // 'null') . ($SPACE // 'null');
        $self->{GLOBALS_DELETE} = ($commonStrings->{DELETE} // 'null') . ($SPACE // 'null');
        $self->{GLOBALS_EDIT} = (($org::allbinary::globals::GLOBALS2::EDIT // java::lang::Object::jstatic('org::allbinary::globals::GLOBALS2', 'EDIT')) // 'null') . ($SPACE // 'null');
        $self->{GLOBALS_UPDATE} = ($commonStrings->{UPDATE} // 'null') . ($SPACE // 'null');
    return $self;
}


sub getPageNameHack {
    my ($self, $viewName, $storeName) = @_;
        my $SPACE = ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{SPACE};
        my $ONE_EMPTY_STRING_ARRAY = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{ONE_EMPTY_STRING_ARRAY};
        my $hashMap = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
        $hashMap->put([($viewName // 'null') . ($SPACE // 'null')], $ONE_EMPTY_STRING_ARRAY);
        $hashMap->put([($storeName // 'null') . ($SPACE // 'null')], $ONE_EMPTY_STRING_ARRAY);
        $hashMap->put([$self->{CUSTOMIZER_NAME}], $ONE_EMPTY_STRING_ARRAY);
        $hashMap->put([$self->{BODY_VIEWNAMEKEY}], $ONE_EMPTY_STRING_ARRAY);
        $hashMap->put([$self->{TITLE_VIEWNAMEKEY}], $ONE_EMPTY_STRING_ARRAY);
        $hashMap->put([$self->{GLOBALS_NEW}], $ONE_EMPTY_STRING_ARRAY);
        $hashMap->put([$self->{GLOBALS_INSERT}], $ONE_EMPTY_STRING_ARRAY);
        $hashMap->put([$self->{GLOBALS_DELETE}], $ONE_EMPTY_STRING_ARRAY);
        $hashMap->put([$self->{GLOBALS_EDIT}], $ONE_EMPTY_STRING_ARRAY);
        $hashMap->put([$self->{GLOBALS_UPDATE}], $ONE_EMPTY_STRING_ARRAY);
        my $replace = undef;
        my $rootViewName = $replace->all($viewName);
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
            $self->{logUtil}->putF("RootViewName for ObjectConfig: " . ($rootViewName // 'null'), $self, "getPageNameHack");
        }
        return $rootViewName;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use java::util::HashMap ();
use org::allbinary::globals::GLOBALS2 ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::string::regex::replace::Replace ();
use org::allbinary::logic::visual::transform::info::CustomizerTransformInfoData ();
# lazy: use org::allbinary::logic::visual::transform::template::customizer::bodies::BodyData ();
# lazy: use org::allbinary::logic::visual::transform::template::customizer::widgets::title::TitleData ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();

1;

