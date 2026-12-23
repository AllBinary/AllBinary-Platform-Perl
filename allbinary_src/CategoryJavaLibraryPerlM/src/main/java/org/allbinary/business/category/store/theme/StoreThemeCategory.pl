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

package org::allbinary::business::category::store::theme::StoreThemeCategory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::business::category::Category','org::allbinary::business::category::store::theme::StoreThemeCategoryInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{transformInfoInterface} = undef unless exists $self->{transformInfoInterface};
    $self->{themeVector} = undef unless exists $self->{themeVector};
}

sub new {
    my ($class, @arguments) = @_;
    return _new3($class, @arguments) if scalar(@arguments) == 3;
    return _new4($class, @arguments) if scalar(@arguments) == 4;
    return _new4($class, @arguments) if scalar(@arguments) == 4;
    return _new5($class, @arguments) if scalar(@arguments) == 5;
    die "No constructor of StoreThemeCategory takes " . scalar(@arguments) . " arguments";
}

sub _new4 {
    my ($class, @arguments) = @_;
    return _new4_1($class, @arguments) if 1 && (!defined($arguments[0]) || UNIVERSAL::isa($arguments[0], 'org::allbinary::logic::visual::transform::info::TransformInfoInterface')) && (!defined($arguments[1]) || UNIVERSAL::isa($arguments[1], 'org::allbinary::business::category::CategoryInterface')) && (!defined($arguments[2]) || UNIVERSAL::isa($arguments[2], 'org::allbinary::business::category::CategoryInterface')) && (!defined($arguments[3]) || UNIVERSAL::isa($arguments[3], 'org::allbinary::business::category::properties::CategoryPropertiesFactoryInterface'));
    return _new4_2($class, @arguments);
}


sub _new3 {
    my ($class, $transformInfoInterface, $categoryPropertiesFactoryInterface, $level) = @_;
    my $self = $class->SUPER::new($categoryPropertiesFactoryInterface, $level);
    _init_fields($self);
        # super(...) made $self above
        $self->{transformInfoInterface} = $transformInfoInterface;
        $self->{themeVector} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    return $self;
}


sub _new4_1 {
    my ($class, $transformInfoInterface, $rootCategoryInterface, $parentCategoryInterface, $categoryPropertiesFactoryInterface) = @_;
    my $self = $class->SUPER::new($rootCategoryInterface, $parentCategoryInterface, $categoryPropertiesFactoryInterface);
    _init_fields($self);
        # super(...) made $self above
        $self->{transformInfoInterface} = $transformInfoInterface;
        $self->{themeVector} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    return $self;
}


sub _new4_2 {
    my ($class, $transformInfoInterface, $node, $categoryPropertiesFactoryInterface, $level) = @_;
    my $self = $class->SUPER::new($categoryPropertiesFactoryInterface, $level);
    _init_fields($self);
        # super(...) made $self above
        $self->{transformInfoInterface} = $transformInfoInterface;
        $self->{themeVector} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        $self->addThemes($node);
    return $self;
}


sub _new5 {
    my ($class, $transformInfoInterface, $node, $rootCategoryInterface, $parentCategoryInterface, $categoryPropertiesFactoryInterface) = @_;
    my $self = $class->SUPER::new($rootCategoryInterface, $parentCategoryInterface, $categoryPropertiesFactoryInterface);
    _init_fields($self);
        # super(...) made $self above
        $self->{transformInfoInterface} = $transformInfoInterface;
        $self->{themeVector} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        $self->addThemes($node);
    return $self;
}


sub getTransformInfoInterface {
    my ($self) = @_;
    return $self->SUPER::getTransformInfoInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTransformInfoInterface');
        return $self->{transformInfoInterface};
}


# throws Exception
sub addThemes {
    my ($self, $node) = @_;
    return $self->SUPER::addThemes(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::w3c::dom::Node'))) && __PACKAGE__->can('SUPER::addThemes');
        my $themesNode = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomSearchHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomSearchHelper'))->getNode(($java::lang::Object::jloaded{'org::allbinary::logic::visual::theme::ThemesData'} // java::lang::Object::jload('org::allbinary::logic::visual::theme::ThemesData'))->getInstance()->{NAME}, $node->getChildNodes());
        my $nodeList = $themesNode->getChildNodes();
        for (my $index = 0; $index < $nodeList->getLength(); $index++) {
            my $themeNode = $nodeList->item($index);
            if ($themeNode->getNodeName()->compareTo(($java::lang::Object::jloaded{'org::allbinary::logic::visual::theme::ThemeData'} // java::lang::Object::jload('org::allbinary::logic::visual::theme::ThemeData'))->getInstance()->{NAME}) == 0) {
                $self->{themeVector}->add(($java::lang::Object::jloaded{'org::allbinary::logic::visual::theme::ThemeValidation'} // java::lang::Object::jload('org::allbinary::logic::visual::theme::ThemeValidation'))->new($self, $themeNode));
            }
        }
}


sub addTheme {
    my ($self, $themeValidation) = @_;
    return $self->SUPER::addTheme(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::visual::theme::ThemeValidation'))) && __PACKAGE__->can('SUPER::addTheme');
        $self->{themeVector}->add($themeValidation);
}


sub getThemes {
    my ($self) = @_;
    return $self->SUPER::getThemes(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getThemes');
        return $self->{themeVector};
}


# throws Exception
sub isValid {
    my ($self) = @_;
    return $self->SUPER::isValid(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isValid');
        if (!(($self->SUPER::isValid() // java::lang::Object::jnpe()))) {
            return 0;
        }
        return 1;
}


# throws Exception
sub toHashMap {
    my ($self) = @_;
    return $self->SUPER::toHashMap(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toHashMap');
        my $categoryHashMap = $self->SUPER::toHashMap();
        $categoryHashMap->put(($java::lang::Object::jloaded{'org::allbinary::logic::visual::theme::ThemesData'} // java::lang::Object::jload('org::allbinary::logic::visual::theme::ThemesData'))->getInstance()->{NAME}, $self->{themeVector});
        return $categoryHashMap;
}


# throws Exception
sub toVector {
    my ($self) = @_;
    return $self->SUPER::toVector(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toVector');
        my $categoryVector = $self->SUPER::toVector();
        return $categoryVector;
}

use java::lang::Object ();
use java::util::HashMap ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
use org::allbinary::business::category::Category ();
# lazy: use org::allbinary::business::category::CategoryInterface ();
# lazy: use org::allbinary::business::category::properties::CategoryPropertiesFactoryInterface ();
# lazy: use org::allbinary::data::tree::dom::DomSearchHelper ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::visual::theme::ThemeData ();
# lazy: use org::allbinary::logic::visual::theme::ThemeValidation ();
# lazy: use org::allbinary::logic::visual::theme::ThemesData ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoInterface ();
# lazy: use org::w3c::dom::Node ();
# lazy: use org::w3c::dom::NodeList ();
use org::allbinary::business::category::store::theme::StoreThemeCategoryInterface ();

1;

