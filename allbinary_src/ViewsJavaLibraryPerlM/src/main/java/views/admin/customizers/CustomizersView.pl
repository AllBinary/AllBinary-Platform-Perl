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

package views::admin::customizers::CustomizersView;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'views::business::context::modules::storefront::HttpStoreComponentView','org::allbinary::data::tree::dom::DomNodeInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{customizersVector} = undef unless exists $self->{customizersVector};
}


sub new {
    my ($class, $transformInfoInterface) = @_;
    my $self = $class->SUPER::new($transformInfoInterface);
    _init_fields($self);
        # super(...) made $self above
        $self->{customizersVector} = ($java::lang::Object::jloaded{'org::allbinary::data::tables::transform::info::TransformInfoEntityBuilder'} // java::lang::Object::jload('org::allbinary::data::tables::transform::info::TransformInfoEntityBuilder'))->getInstance()->getNames($self->getWeblisketSession()->getStoreName());
    return $self;
}


sub toXmlNode {
    my ($self, $document) = @_;
    return $self->SUPER::toXmlNode(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::w3c::dom::Document'))) && __PACKAGE__->can('SUPER::toXmlNode');
        try {
            my $node = $document->createElement(($org::allbinary::logic::visual::transform::template::customizer::TransformTemplateCustomizersData::NAME // java::lang::Object::jstatic('org::allbinary::logic::visual::transform::template::customizer::TransformTemplateCustomizersData', 'NAME')));
            my $unsortedCustomizerViewVector = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
            my $size = $self->{customizersVector}->size();
            for (my $index = 0; $index < $size; $index++) {
                my $viewName = $self->{customizersVector}->get($index);
                if (index($viewName, ($org::allbinary::logic::visual::transform::info::CustomizerTransformInfoData::NAME // java::lang::Object::jstatic('org::allbinary::logic::visual::transform::info::CustomizerTransformInfoData', 'NAME'))) > 0 && index($viewName, ($org::allbinary::globals::GLOBALS2::EDIT // java::lang::Object::jstatic('org::allbinary::globals::GLOBALS2', 'EDIT'))) > 0 && index($viewName, ($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::template::customizer::bodies::BodyData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::template::customizer::bodies::BodyData'))->getInstance()->{VIEWNAMEKEY}) > 0 && index($viewName, ($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::template::customizer::widgets::title::TitleData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::template::customizer::widgets::title::TitleData'))->getInstance()->{VIEWNAMEKEY}) > 0) {
                    $unsortedCustomizerViewVector->add($viewName);
                }
            }
            my $objectArray = $unsortedCustomizerViewVector->toArray();
            'java::util::Arrays'->sort($objectArray, ($java::lang::Object::jloaded{'org::allbinary::logic::control::sort::StringComparator'} // java::lang::Object::jload('org::allbinary::logic::control::sort::StringComparator'))->new());
            for (my $index = 0; $index < scalar(@{$objectArray}); $index++) {
                my $viewName = $objectArray->[$index];
                my $viewNameNode = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::ModDomHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::ModDomHelper'))->createNameValueNodes($document, ($org::allbinary::logic::visual::transform::template::customizer::TransformTemplateCustomizerData::NAME // java::lang::Object::jstatic('org::allbinary::logic::visual::transform::template::customizer::TransformTemplateCustomizerData', 'NAME')), $viewName, ($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::template::util::TransformTemplateCustomizerUtil'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::template::util::TransformTemplateCustomizerUtil'))->getInstance()->getPageNameHack($viewName, $self->getWeblisketSession()->getStoreName()));
                $node->appendChild($viewNameNode);
            }
            return $node;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{XSLLOGGINGERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{FAILURE}, $self, "toXmlNode", $e);
            }
            return undef;
            } else { die $jexception; }}
}


sub addDomNodeInterfaces {
    my ($self) = @_;
    return $self->SUPER::addDomNodeInterfaces(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::addDomNodeInterfaces');
        $self->addDomNodeInterface($self);
}


# throws Exception
sub view {
    my ($self) = @_;
    return $self->SUPER::view(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::view');
        try {
            $self->addDomNodeInterfaces();
            return $self->SUPER::view();
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{TAGHELPERERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "view()", $e);
            }
            die $e;
            } else { die $jexception; }}
}

use java::lang::Object ();
# use java::util::Arrays ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::data::tables::transform::info::TransformInfoEntityBuilder ();
use org::allbinary::data::tree::dom::DomNodeInterface ();
# lazy: use org::allbinary::data::tree::dom::ModDomHelper ();
use org::allbinary::globals::GLOBALS2 ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::control::sort::StringComparator ();
use org::allbinary::logic::visual::transform::info::CustomizerTransformInfoData ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoInterface ();
use org::allbinary::logic::visual::transform::template::customizer::TransformTemplateCustomizerData ();
use org::allbinary::logic::visual::transform::template::customizer::TransformTemplateCustomizersData ();
# lazy: use org::allbinary::logic::visual::transform::template::customizer::bodies::BodyData ();
# lazy: use org::allbinary::logic::visual::transform::template::customizer::widgets::title::TitleData ();
# lazy: use org::allbinary::logic::visual::transform::template::util::TransformTemplateCustomizerUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
use views::business::context::modules::storefront::HttpStoreComponentView ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();

1;

