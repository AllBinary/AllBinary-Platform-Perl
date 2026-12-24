# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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

package org::allbinary::game::layer::building::BuildingInfoHudPaintable;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::layer::SelectionHudPaintable';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::game::layer::building::BuildingInfoHudPaintable'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{HEALTH} = "Health:";
    $self->{productivityHud} = undef unless exists $self->{productivityHud};
    $self->{efficiencyHud} = undef unless exists $self->{efficiencyHud};
    $self->{healthHud} = undef unless exists $self->{healthHud};
    $self->{maxHealthHud} = undef unless exists $self->{maxHealthHud};
    $self->{rtsLayer} = ($org::allbinary::game::layer::NullPathFindingLayer::NULL_PATH_FINDING_LAYER // java::lang::Object::jstatic('org::allbinary::game::layer::NullPathFindingLayer', 'NULL_PATH_FINDING_LAYER'));
    $self->{currentHealth} = 0;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::layer::building::BuildingInfoHudPaintable::instance;
}


sub new {
    my ($class) = @_;
    @{$java::lang::Object::jpre{$class}}{'currentHealth'} = (0); my $self = $class->SUPER::new();
    _init_fields($self);
        my $numberStringHudFactory = ($java::lang::Object::jloaded{'org::allbinary::game::ag::layer::hud::basic::NumberStringHudFactory'} // java::lang::Object::jload('org::allbinary::game::ag::layer::hud::basic::NumberStringHudFactory'))->getInstance();
        my $productivityHud = $numberStringHudFactory->{NULL_NUMBER_STRING_HUD};
        my $efficiencyHud = $numberStringHudFactory->{NULL_NUMBER_STRING_HUD};
        my $healthHud = $numberStringHudFactory->{NULL_NUMBER_STRING_HUD};
        my $maxHealthHud = $numberStringHudFactory->{NULL_NUMBER_STRING_HUD};
        try {
            my $basicHudFactory = ($java::lang::Object::jloaded{'org::allbinary::game::graphics::hud::BasicHudFactory'} // java::lang::Object::jload('org::allbinary::game::graphics::hud::BasicHudFactory'))->getInstance();
            my $basicColor = $self->getBasicColorP();
            my $textX = $self->{textX};
            my $y = $self->{y};
            $productivityHud = 'org::allbinary::game::layer::building::BuildingNumberHud'->new("Productivity:", 999, $basicHudFactory, $basicColor, $textX, $y, 1, 0, 1);
            $efficiencyHud = 'org::allbinary::game::layer::building::BuildingNumberHud'->new("Efficiency:", 999, $basicHudFactory, $basicColor, $textX, $y, 2, 0, 0);
            $healthHud = 'org::allbinary::game::layer::building::BuildingNumberHud'->new($self->{HEALTH}, 99999, $basicHudFactory, $basicColor, $textX, $y, 3, 0, 1);
            $maxHealthHud = 'org::allbinary::game::layer::building::BuildingNumberHud'->new("/ ", 99999, $basicHudFactory, $basicColor, $textX, $y, 3, ((((length($self->{HEALTH}) + 1) & 4294967295) ^ 2147483648) - 2147483648), 0);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            $self->{logUtil}->put($commonStrings->{EXCEPTION}, $self, $commonStrings->{CONSTRUCTOR}, $e);
            } else { die $jexception; }}
        $self->{productivityHud} = $productivityHud;
        $self->{efficiencyHud} = $efficiencyHud;
        $self->{healthHud} = $healthHud;
        $self->{maxHealthHud} = $maxHealthHud;
    return $self;
}


sub updateMeasurement {
    my ($self, $graphics) = @_;
    return $self->SUPER::updateMeasurement(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::updateMeasurement');
        my $font = $graphics->getFont();
        my $totalLength = ((((length($self->{HEALTH}) + ($java::lang::Object::jloaded{'org::allbinary::logic::math::MathUtil'} // java::lang::Object::jload('org::allbinary::logic::math::MathUtil'))->getInstance()->getTotalDigits($self->{currentHealth})) & 4294967295) ^ 2147483648) - 2147483648);
        $self->{maxHealthHud}->setX((((((0 + $self->{textX}) + ($java::lang::Object::jloaded{'org::allbinary::graphics::font::MyFontProcessor'} // java::lang::Object::jload('org::allbinary::graphics::font::MyFontProcessor'))->defaultStringWidth($font, $totalLength)) & 4294967295) ^ 2147483648) - 2147483648));
        $self->{myFontProcessor} = ($java::lang::Object::jloaded{'org::allbinary::graphics::font::MyFontProcessor'} // java::lang::Object::jload('org::allbinary::graphics::font::MyFontProcessor'))->getInstance();
}


sub setBasicColorP {
    my ($self, $basicColor) = @_;
    return $self->SUPER::setBasicColorP(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::graphics::color::BasicColor'))) && __PACKAGE__->can('SUPER::setBasicColorP');
        $self->SUPER::setBasicColorP($basicColor);
        $self->{productivityHud}->setBasicColorP($basicColor);
        $self->{efficiencyHud}->setBasicColorP($basicColor);
        $self->{healthHud}->setBasicColorP($basicColor);
        $self->{maxHealthHud}->setBasicColorP($basicColor);
}


sub paint {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
        $self->SUPER::paint($graphics);
        $self->{myFontProcessor}->process($graphics);
        $self->{productivityHud}->paint($graphics);
        $self->{efficiencyHud}->paint($graphics);
        $self->{healthHud}->paint($graphics);
        $self->{maxHealthHud}->paint($graphics);
        $self->getAnimationInterface()->paintXY($graphics, $self->{imageX}, $self->{y});
}


sub updateSelectionInfo {
    my ($self) = @_;
    return $self->SUPER::updateSelectionInfo(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::updateSelectionInfo');
        my $buildingLayer = $self->{rtsLayer};
        $self->setName($buildingLayer->getName());
        $self->setAnimationInterface($buildingLayer->getVerticleBuildAnimationInterface());
        $self->{productivityHud}->set($buildingLayer->getProductivity());
        $self->{efficiencyHud}->set(int($buildingLayer->getEfficiency() / 100));
        $self->{currentHealth} = $buildingLayer->getHealthInterface()->getHealth();
        $self->{healthHud}->set($self->{currentHealth});
        $self->{myFontProcessor} = $self->{updateMyFontProcessor};
        $self->{maxHealthHud}->set($buildingLayer->getHealthInterface()->getMaxHealth());
}


sub setRtsLayer {
    my ($self, $rtsLayer) = @_;
    return $self->SUPER::setRtsLayer(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::PathFindingLayerInterface'))) && __PACKAGE__->can('SUPER::setRtsLayer');
        $self->{rtsLayer} = $rtsLayer;
}
{
    package org::allbinary::game::layer::building::BuildingNumberHud;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'org::allbinary::game::ag::layer::hud::basic::NumberStringHud';
    

    sub _init_fields {
        my ($self) = @_;
        $self->{baseTextX} = 0 unless exists $self->{baseTextX};
        $self->{baseY} = 0 unless exists $self->{baseY};
        $self->{row} = 0 unless exists $self->{row};
        $self->{prefixLength} = 0 unless exists $self->{prefixLength};
        $self->{positionBeforeMeasurement} = 0 unless exists $self->{positionBeforeMeasurement};
    }
    

    sub new {
        my ($class, $label, $maximum, $basicHudFactory, $basicColor, $baseTextX, $baseY, $row, $prefixLength, $positionBeforeMeasurement) = @_;
        @{$java::lang::Object::jpre{$class}}{'baseTextX', 'baseY', 'row', 'prefixLength', 'positionBeforeMeasurement'} = (0, 0, 0, 0, 0); my $self = $class->SUPER::new($label, $maximum, $basicHudFactory->{ABSOLUTE}, $basicHudFactory->{HORIZONTAL}, 0, $basicColor);
        _init_fields($self);
            # super(...) made $self above
            $self->{baseTextX} = $baseTextX;
            $self->{baseY} = $baseY;
            $self->{row} = $row;
            $self->{prefixLength} = $prefixLength;
            $self->{positionBeforeMeasurement} = $positionBeforeMeasurement;
        return $self;
    }
    

    sub updateMeasurement {
        my ($self, $graphics) = @_;
        return $self->SUPER::updateMeasurement(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::updateMeasurement');
            if (!($self->{positionBeforeMeasurement})) {
                $self->SUPER::updateMeasurement($graphics);
            }
            my $font = $graphics->getFont();
            $self->{updateMaxWidth} = (((((0 + $self->{baseTextX}) + (((((0 + $self->{prefixLength}) * $font->getHeight()) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648);
            $self->{updateMaxHeight} = (((((0 + $self->{baseY}) + (((((0 + $self->{row}) * $font->getHeight()) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648);
            if ($self->{positionBeforeMeasurement}) {
                $self->SUPER::updateMeasurement($graphics);
            }
    }
    }


use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Font ();
# lazy: use javax::microedition::lcdui::Graphics ();
use org::allbinary::game::ag::layer::hud::basic::NumberStringHud ();
# lazy: use org::allbinary::game::ag::layer::hud::basic::NumberStringHudFactory ();
use org::allbinary::game::layer::SelectionHudPaintable ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::game::graphics::hud::BasicHudFactory ();
use org::allbinary::game::layer::NullPathFindingLayer ();
# lazy: use org::allbinary::game::layer::PathFindingLayerInterface ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::graphics::font::MyFontProcessor ();
# lazy: use org::allbinary::logic::math::MathUtil ();

1;

