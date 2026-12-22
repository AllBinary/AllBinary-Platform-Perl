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

package tags::transform::info::TransformInfoTag;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'tags::ModifyTag';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{name} = undef unless exists $self->{name};
    $self->{storeName} = undef unless exists $self->{storeName};
    $self->{objectFile} = undef unless exists $self->{objectFile};
    $self->{anyType} = undef unless exists $self->{anyType};
    $self->{objectConfigFile} = undef unless exists $self->{objectConfigFile};
    $self->{objectConfig} = undef unless exists $self->{objectConfig};
    $self->{templateFile} = undef unless exists $self->{templateFile};
    $self->{template} = undef unless exists $self->{template};
    $self->{dataFile} = undef unless exists $self->{dataFile};
    $self->{data} = undef unless exists $self->{data};
    $self->{type} = undef unless exists $self->{type};
}

sub new {
    my ($class, @arguments) = @_;
    return _new0($class, @arguments) if scalar(@arguments) == 0;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    die "No constructor of TransformInfoTag takes " . scalar(@arguments) . " arguments";
}


sub _new0 {
    my ($class) = @_;
    my $self = $class->SUPER::new('taghelpers::transform::info::TransformInfoRequestHelperFactory'->new());
    _init_fields($self);
        # super(...) made $self above
    return $self;
}


sub _new1 {
    my ($class, $tagHelperFactoryInterface) = @_;
    my $self = $class->SUPER::new($tagHelperFactoryInterface);
    _init_fields($self);
        # super(...) made $self above
    return $self;
}


sub setName {
    my ($self, $value) = @_;
    return $self->SUPER::setName(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setName');
        $self->{name} = $value;
        $self->getPropertiesHashMap()->put(($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::TransformInfoData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::TransformInfoData'))->getInstance()->{NAME}, $self->{name});
}


sub setStoreName {
    my ($self, $value) = @_;
    return $self->SUPER::setStoreName(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setStoreName');
        $self->{storeName} = $value;
        $self->getPropertiesHashMap()->put(($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::StoreFrontData'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::StoreFrontData'))->getInstance()->{NAME}, $self->{storeName});
}


sub setObjectFile {
    my ($self, $value) = @_;
    return $self->SUPER::setObjectFile(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setObjectFile');
        $self->{objectFile} = $value;
        $self->getPropertiesHashMap()->put(($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::TransformInfoData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::TransformInfoData'))->getInstance()->{OBJECTFILENAME}, $self->{objectFile});
}


sub setObject {
    my ($self, $value) = @_;
    return $self->SUPER::setObject(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setObject');
        $self->{anyType} = $value;
        $self->getPropertiesHashMap()->put(($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::TransformInfoData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::TransformInfoData'))->getInstance()->{OBJECT}, $self->{anyType});
}


sub setTemplateFile {
    my ($self, $value) = @_;
    return $self->SUPER::setTemplateFile(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setTemplateFile');
        $self->{templateFile} = $value;
        $self->getPropertiesHashMap()->put(($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::TransformInfoData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::TransformInfoData'))->getInstance()->{TEMPLATEFILENAME}, $self->{templateFile});
}


sub setTemplate {
    my ($self, $value) = @_;
    return $self->SUPER::setTemplate(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setTemplate');
        $self->{template} = $value;
        $self->getPropertiesHashMap()->put(($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::TransformInfoData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::TransformInfoData'))->getInstance()->{TEMPLATE}, $self->{template});
}


sub setDataFile {
    my ($self, $value) = @_;
    return $self->SUPER::setDataFile(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setDataFile');
        $self->{dataFile} = $value;
        $self->getPropertiesHashMap()->put(($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::TransformInfoData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::TransformInfoData'))->getInstance()->{DATAFILENAME}, $self->{dataFile});
}


sub setData {
    my ($self, $value) = @_;
    return $self->SUPER::setData(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setData');
        $self->{data} = $value;
        $self->getPropertiesHashMap()->put(($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::TransformInfoData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::TransformInfoData'))->getInstance()->{DATA}, $self->{data});
}


sub setObjectConfigFile {
    my ($self, $value) = @_;
    return $self->SUPER::setObjectConfigFile(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setObjectConfigFile');
        $self->{objectConfigFile} = $value;
        $self->getPropertiesHashMap()->put(($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::TransformInfoData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::TransformInfoData'))->getInstance()->{OBJECTCONFIGFILENAME}, $self->{objectConfigFile});
}


sub setObjectConfig {
    my ($self, $value) = @_;
    return $self->SUPER::setObjectConfig(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setObjectConfig');
        $self->{objectConfig} = $value;
        $self->getPropertiesHashMap()->put(($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::TransformInfoData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::TransformInfoData'))->getInstance()->{OBJECTCONFIG}, $self->{objectConfig});
}


sub setType {
    my ($self, $value) = @_;
    return $self->SUPER::setType(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setType');
        $self->{type} = $value;
        $self->getPropertiesHashMap()->put(($java::lang::Object::jloaded{'org::allbinary::logic::io::OutputTypeData'} // java::lang::Object::jload('org::allbinary::logic::io::OutputTypeData'))->getInstance()->{NAME}, $self->{type});
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{JSPTAG})) {
            $self->{logUtil}->putF("TransformInfoTag type set: " . ($self->{type} // 'null'), $self, "setType");
        }
}


sub getName {
    my ($self) = @_;
    return $self->SUPER::getName(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getName');
        return $self->{name};
}


sub getObjectFile {
    my ($self) = @_;
    return $self->SUPER::getObjectFile(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getObjectFile');
        return $self->{objectFile};
}


# throws JspTagException
sub doStartTag {
    my ($self) = @_;
    return $self->SUPER::doStartTag(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::doStartTag');
        try {
            return (((($self->SUPER::doStartTag()) & 4294967295) ^ 2147483648) - 2147483648);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::request::AbResponseHandler'} // java::lang::Object::jload('org::allbinary::logic::communication::http::request::AbResponseHandler'))->sendJspTagRedirect($self->{pageContext}, $e);
            return ((((java::lang::Object::jstatic('tags::transform::info::TransformInfoTag', 'SKIP_BODY')) & 4294967295) ^ 2147483648) - 2147483648);
            } else { die $jexception; }}
}

use java::lang::Object ();
# use javax::servlet::jsp::JspTagException ();
use admin::taghelpers::TagHelperFactoryInterface ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontData ();
# lazy: use org::allbinary::logic::communication::http::request::AbResponseHandler ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::io::OutputTypeData ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoData ();
use taghelpers::transform::info::TransformInfoRequestHelperFactory ();
use tags::ModifyTag ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();

1;

