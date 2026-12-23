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

package org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionJPanel;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{colorAtActionScriptConditionInterface} = undef unless exists $self->{colorAtActionScriptConditionInterface};
    $self->{blueJLabel} = undef unless exists $self->{blueJLabel};
    $self->{colorAtActionJButton} = undef unless exists $self->{colorAtActionJButton};
    $self->{colorAtActionJDialog} = undef unless exists $self->{colorAtActionJDialog};
    $self->{colorAtXJTextField} = undef unless exists $self->{colorAtXJTextField};
    $self->{colorAtYJTextField} = undef unless exists $self->{colorAtYJTextField};
    $self->{colorRangeJLabel} = undef unless exists $self->{colorRangeJLabel};
    $self->{greenJLabel} = undef unless exists $self->{greenJLabel};
    $self->{jLabel1} = undef unless exists $self->{jLabel1};
    $self->{locationJLabel} = undef unless exists $self->{locationJLabel};
    $self->{maxBlueJTextField} = undef unless exists $self->{maxBlueJTextField};
    $self->{maxGreenJTextField} = undef unless exists $self->{maxGreenJTextField};
    $self->{maxJLabel} = undef unless exists $self->{maxJLabel};
    $self->{maxRedJTextField} = undef unless exists $self->{maxRedJTextField};
    $self->{minBlueJTextField} = undef unless exists $self->{minBlueJTextField};
    $self->{minGreenJTextField} = undef unless exists $self->{minGreenJTextField};
    $self->{minJLabel} = undef unless exists $self->{minJLabel};
    $self->{minRedJTextField} = undef unless exists $self->{minRedJTextField};
    $self->{okJButton} = undef unless exists $self->{okJButton};
    $self->{redJLabel} = undef unless exists $self->{redJLabel};
    $self->{titleJLabel} = undef unless exists $self->{titleJLabel};
    $self->{xJLabel} = undef unless exists $self->{xJLabel};
    $self->{yJLabel} = undef unless exists $self->{yJLabel};
}


sub new {
    my ($class, $colorAtActionScriptConditionInterface) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, $self->{commonStrings}->{CONSTRUCTOR});
        $self->initComponents();
        $self->{colorAtActionScriptConditionInterface} = $colorAtActionScriptConditionInterface;
        $self->set();
    return $self;
}


sub set {
    my ($self) = @_;
    return $self->SUPER::set(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::set');
        my $colorRangeInterface = $self->{colorAtActionScriptConditionInterface}->getColorRangeInterface();
        $self->getMinRedJTextField()->setText(("" . ($colorRangeInterface->getMinRed())));
        $self->getMaxRedJTextField()->setText(("" . ($colorRangeInterface->getMaxRed())));
        $self->getMinGreenJTextField()->setText(("" . ($colorRangeInterface->getMinGreen())));
        $self->getMaxGreenJTextField()->setText(("" . ($colorRangeInterface->getMaxGreen())));
        $self->getMinBlueJTextField()->setText(("" . ($colorRangeInterface->getMinBlue())));
        $self->getMaxBlueJTextField()->setText(("" . ($colorRangeInterface->getMaxBlue())));
        $self->getColorAtXJTextField()->setText(("" . ($self->{colorAtActionScriptConditionInterface}->getPoint()->{x})));
        $self->getColorAtYJTextField()->setText(("" . ($self->{colorAtActionScriptConditionInterface}->getPoint()->{y})));
        $self->{colorAtActionScriptConditionInterface}->log();
}


sub update {
    my ($self) = @_;
    return $self->SUPER::update(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::update');
        my $colorRangeInterface = $self->{colorAtActionScriptConditionInterface}->getColorRangeInterface();
        $colorRangeInterface->setMinRed(int(("" . ($self->getMinRedJTextField()->getText())) // java::lang::Object::jnpe()));
        $colorRangeInterface->setMaxRed(int(("" . ($self->getMaxRedJTextField()->getText())) // java::lang::Object::jnpe()));
        $colorRangeInterface->setMinGreen(int(("" . ($self->getMinGreenJTextField()->getText())) // java::lang::Object::jnpe()));
        $colorRangeInterface->setMaxGreen(int(("" . ($self->getMaxGreenJTextField()->getText())) // java::lang::Object::jnpe()));
        $colorRangeInterface->setMinBlue(int(("" . ($self->getMinBlueJTextField()->getText())) // java::lang::Object::jnpe()));
        $colorRangeInterface->setMaxBlue(int(("" . ($self->getMaxBlueJTextField()->getText())) // java::lang::Object::jnpe()));
        my $xString = $self->getColorAtXJTextField()->getText();
        if (!(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance()->isEmpty($xString)) && ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance()->isNumber($xString)) {
            do { my $jo = $self->{colorAtActionScriptConditionInterface}->getPoint(); $jo->{x} = java::lang::Object::jparse_int($xString) };
        }
        my $yString = $self->getColorAtYJTextField()->getText();
        if (!(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance()->isEmpty($yString)) && ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance()->isNumber($yString)) {
            do { my $jo = $self->{colorAtActionScriptConditionInterface}->getPoint(); $jo->{y} = java::lang::Object::jparse_int($xString) };
        }
        $self->{colorAtActionScriptConditionInterface}->log();
}


sub getColorAtXJTextField {
    my ($self) = @_;
    return $self->SUPER::getColorAtXJTextField(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getColorAtXJTextField');
        return $self->{colorAtXJTextField};
}


sub setColorAtXJTextField {
    my ($self, $colorAtXJTextField) = @_;
    return $self->SUPER::setColorAtXJTextField(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setColorAtXJTextField');
        $self->{colorAtXJTextField} = $colorAtXJTextField;
}


sub getColorAtYJTextField {
    my ($self) = @_;
    return $self->SUPER::getColorAtYJTextField(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getColorAtYJTextField');
        return $self->{colorAtYJTextField};
}


sub setColorAtYJTextField {
    my ($self, $colorAtYJTextField) = @_;
    return $self->SUPER::setColorAtYJTextField(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setColorAtYJTextField');
        $self->{colorAtYJTextField} = $colorAtYJTextField;
}


sub getMaxBlueJTextField {
    my ($self) = @_;
    return $self->SUPER::getMaxBlueJTextField(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getMaxBlueJTextField');
        return $self->{maxBlueJTextField};
}


sub setMaxBlueJTextField {
    my ($self, $maxBlueJTextField) = @_;
    return $self->SUPER::setMaxBlueJTextField(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setMaxBlueJTextField');
        $self->{maxBlueJTextField} = $maxBlueJTextField;
}


sub getMaxGreenJTextField {
    my ($self) = @_;
    return $self->SUPER::getMaxGreenJTextField(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getMaxGreenJTextField');
        return $self->{maxGreenJTextField};
}


sub setMaxGreenJTextField {
    my ($self, $maxGreenJTextField) = @_;
    return $self->SUPER::setMaxGreenJTextField(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setMaxGreenJTextField');
        $self->{maxGreenJTextField} = $maxGreenJTextField;
}


sub getMaxRedJTextField {
    my ($self) = @_;
    return $self->SUPER::getMaxRedJTextField(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getMaxRedJTextField');
        return $self->{maxRedJTextField};
}


sub setMaxRedJTextField {
    my ($self, $maxRedJTextField) = @_;
    return $self->SUPER::setMaxRedJTextField(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setMaxRedJTextField');
        $self->{maxRedJTextField} = $maxRedJTextField;
}


sub getMinBlueJTextField {
    my ($self) = @_;
    return $self->SUPER::getMinBlueJTextField(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getMinBlueJTextField');
        return $self->{minBlueJTextField};
}


sub setMinBlueJTextField {
    my ($self, $minBlueJTextField) = @_;
    return $self->SUPER::setMinBlueJTextField(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setMinBlueJTextField');
        $self->{minBlueJTextField} = $minBlueJTextField;
}


sub getMinGreenJTextField {
    my ($self) = @_;
    return $self->SUPER::getMinGreenJTextField(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getMinGreenJTextField');
        return $self->{minGreenJTextField};
}


sub setMinGreenJTextField {
    my ($self, $minGreenJTextField) = @_;
    return $self->SUPER::setMinGreenJTextField(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setMinGreenJTextField');
        $self->{minGreenJTextField} = $minGreenJTextField;
}


sub getMinRedJTextField {
    my ($self) = @_;
    return $self->SUPER::getMinRedJTextField(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getMinRedJTextField');
        return $self->{minRedJTextField};
}


sub setMinRedJTextField {
    my ($self, $minRedJTextField) = @_;
    return $self->SUPER::setMinRedJTextField(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setMinRedJTextField');
        $self->{minRedJTextField} = $minRedJTextField;
}


sub getYJLabel {
    my ($self) = @_;
    return $self->SUPER::getYJLabel(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getYJLabel');
        return $self->{yJLabel};
}


sub setYJLabel {
    my ($self, $yJLabel) = @_;
    return $self->SUPER::setYJLabel(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setYJLabel');
        $self->{yJLabel} = $yJLabel;
}


sub getColorAtActionJDialog {
    my ($self) = @_;
    return $self->SUPER::getColorAtActionJDialog(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getColorAtActionJDialog');
        return $self->{colorAtActionJDialog};
}


sub setColorAtActionJDialog {
    my ($self, $colorAtActionJDialog) = @_;
    return $self->SUPER::setColorAtActionJDialog(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setColorAtActionJDialog');
        $self->{colorAtActionJDialog} = $colorAtActionJDialog;
}


sub initComponents {
    my ($self) = @_;
    return $self->SUPER::initComponents(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::initComponents');
        $self->{colorAtActionJDialog} = 'javax::swing::JDialog'->new();
        $self->{titleJLabel} = 'javax::swing::JLabel'->new();
        $self->{locationJLabel} = 'javax::swing::JLabel'->new();
        $self->{colorAtXJTextField} = 'javax::swing::JTextField'->new();
        $self->{xJLabel} = 'javax::swing::JLabel'->new();
        $self->{yJLabel} = 'javax::swing::JLabel'->new();
        $self->{colorAtYJTextField} = 'javax::swing::JTextField'->new();
        $self->{colorRangeJLabel} = 'javax::swing::JLabel'->new();
        $self->{redJLabel} = 'javax::swing::JLabel'->new();
        $self->{minJLabel} = 'javax::swing::JLabel'->new();
        $self->{maxJLabel} = 'javax::swing::JLabel'->new();
        $self->{greenJLabel} = 'javax::swing::JLabel'->new();
        $self->{blueJLabel} = 'javax::swing::JLabel'->new();
        $self->{minRedJTextField} = 'javax::swing::JTextField'->new();
        $self->{maxRedJTextField} = 'javax::swing::JTextField'->new();
        $self->{maxGreenJTextField} = 'javax::swing::JTextField'->new();
        $self->{minBlueJTextField} = 'javax::swing::JTextField'->new();
        $self->{maxBlueJTextField} = 'javax::swing::JTextField'->new();
        $self->{okJButton} = 'javax::swing::JButton'->new();
        $self->{minGreenJTextField} = 'javax::swing::JTextField'->new();
        $self->{colorAtActionJButton} = 'javax::swing::JButton'->new();
        $self->{jLabel1} = 'javax::swing::JLabel'->new();
        $self->{colorAtActionJDialog}->setMinimumSize('java::awt::Dimension'->new(350, 250));
        $self->{titleJLabel}->setText("              Color At Action Options            ");
        $self->{locationJLabel}->setText("Location:");
        $self->{xJLabel}->setText("X:");
        $self->{yJLabel}->setText("Y:");
        $self->{colorRangeJLabel}->setText("Color Range");
        $self->{redJLabel}->setText("Red:");
        $self->{minJLabel}->setText("Minimum");
        $self->{maxJLabel}->setText("Maximum");
        $self->{greenJLabel}->setText("Green:");
        $self->{blueJLabel}->setText("Blue:");
        $self->{okJButton}->setText("OK");
        $self->{okJButton}->addActionListener(do {
            package org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionJPanel::AnonymousN70055 { our @ISA = ('java::awt::event::ActionListener', 'java::lang::Object');
            

            sub actionPerformed {
                my ($self, $evt) = @_;
                $self->{jouter}->okJButtonActionPerformed($evt);
            }
            }
            my $anonymous = 'org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionJPanel::AnonymousN70055'->can('new') ? 'org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionJPanel::AnonymousN70055'->new() : bless({}, 'org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionJPanel::AnonymousN70055'); $anonymous->{jouter} = $self; $anonymous
        });
        my $colorAtActionJDialogLayout = 'javax::swing::GroupLayout'->new($self->{colorAtActionJDialog}->getContentPane());
        $self->{colorAtActionJDialog}->getContentPane()->setLayout($colorAtActionJDialogLayout);
        $colorAtActionJDialogLayout->setHorizontalGroup($colorAtActionJDialogLayout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGroup($colorAtActionJDialogLayout->createSequentialGroup()->addContainerGap()->addGroup($colorAtActionJDialogLayout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGroup($colorAtActionJDialogLayout->createSequentialGroup()->addGroup($colorAtActionJDialogLayout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{TRAILING})->addComponent($self->{okJButton})->addGroup($colorAtActionJDialogLayout->createSequentialGroup()->addGroup($colorAtActionJDialogLayout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING}, 0)->addGroup($colorAtActionJDialogLayout->createSequentialGroup()->addGroup($colorAtActionJDialogLayout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addComponent($self->{blueJLabel})->addComponent($self->{greenJLabel})->addComponent($self->{redJLabel})->addComponent($self->{colorRangeJLabel}))->addGap(29, 29, 29))->addGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{TRAILING}, $colorAtActionJDialogLayout->createSequentialGroup()->addComponent($self->{locationJLabel})->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED}, ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), 32767)->addComponent($self->{xJLabel})->addGap(18, 18, 18)))->addGroup($colorAtActionJDialogLayout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addComponent($self->{minBlueJTextField}, ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), 40, 32767)->addComponent($self->{minGreenJTextField}, ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), 40, 32767)->addComponent($self->{minJLabel}, ($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{TRAILING}, ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), 32767)->addComponent($self->{minRedJTextField}, ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), 40, 32767)->addComponent($self->{colorAtXJTextField}, ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), 40, 32767))->addGap(16, 16, 16)))->addGap(6, 6, 6)->addComponent($self->{yJLabel})->addGap(24, 24, 24)->addGroup($colorAtActionJDialogLayout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{TRAILING})->addComponent($self->{maxJLabel}, ($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING}, ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), 32767)->addGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING}, $colorAtActionJDialogLayout->createSequentialGroup()->addGap(1, 1, 1)->addGroup($colorAtActionJDialogLayout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING}, 0)->addComponent($self->{maxBlueJTextField}, ($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{TRAILING})->addComponent($self->{maxRedJTextField}, ($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{TRAILING}, ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), 43, 32767)->addComponent($self->{maxGreenJTextField}, ($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{TRAILING}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), 43, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')))))->addComponent($self->{colorAtYJTextField}, ($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING}, ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), 44, 32767))->addGap(22, 22, 22))->addGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{TRAILING}, $colorAtActionJDialogLayout->createSequentialGroup()->addComponent($self->{titleJLabel})->addGap(33, 33, 33)))));
        $colorAtActionJDialogLayout->setVerticalGroup($colorAtActionJDialogLayout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGroup($colorAtActionJDialogLayout->createSequentialGroup()->addContainerGap()->addComponent($self->{titleJLabel})->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED})->addGroup($colorAtActionJDialogLayout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGroup($colorAtActionJDialogLayout->createSequentialGroup()->addGap(15, 15, 15)->addGroup($colorAtActionJDialogLayout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{BASELINE})->addComponent($self->{xJLabel})->addComponent($self->{locationJLabel})->addComponent($self->{colorAtXJTextField}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')))->addComponent($self->{yJLabel}))->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED})->addGroup($colorAtActionJDialogLayout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{BASELINE})->addComponent($self->{minJLabel})->addComponent($self->{colorRangeJLabel}))->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED})->addGroup($colorAtActionJDialogLayout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{BASELINE})->addComponent($self->{minRedJTextField}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')))->addComponent($self->{redJLabel}))->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED})->addGroup($colorAtActionJDialogLayout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{BASELINE})->addComponent($self->{greenJLabel})->addComponent($self->{minGreenJTextField}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE'))))->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED})->addGroup($colorAtActionJDialogLayout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{BASELINE})->addComponent($self->{blueJLabel})->addComponent($self->{minBlueJTextField}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE'))))->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED}, 17, 32767)->addComponent($self->{okJButton}))->addGroup($colorAtActionJDialogLayout->createSequentialGroup()->addGap(14, 14, 14)->addComponent($self->{colorAtYJTextField}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')))->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED})->addComponent($self->{maxJLabel})->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED})->addComponent($self->{maxRedJTextField}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')))->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED})->addComponent($self->{maxGreenJTextField}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')))->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED})->addComponent($self->{maxBlueJTextField}, ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')), ($javax::swing::GroupLayout::DEFAULT_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'DEFAULT_SIZE')), ($javax::swing::GroupLayout::PREFERRED_SIZE // java::lang::Object::jstatic('javax::swing::GroupLayout', 'PREFERRED_SIZE')))))->addContainerGap()));
        $self->setPreferredSize('java::awt::Dimension'->new(100, 0));
        $self->{colorAtActionJButton}->setText("Edit");
        $self->{colorAtActionJButton}->addActionListener(do {
            package org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionJPanel::AnonymousN73808 { our @ISA = ('java::awt::event::ActionListener', 'java::lang::Object');
            

            sub actionPerformed {
                my ($self, $evt) = @_;
                $self->{jouter}->colorAtActionJButtonActionPerformed($evt);
            }
            }
            my $anonymous = 'org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionJPanel::AnonymousN73808'->can('new') ? 'org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionJPanel::AnonymousN73808'->new() : bless({}, 'org::allbinary::input::automation::actions::script::condition::ColorAtActionScriptConditionJPanel::AnonymousN73808'); $anonymous->{jouter} = $self; $anonymous
        });
        $self->{jLabel1}->setText("Color At:");
        my $layout = 'javax::swing::GroupLayout'->new($self);
        $self->setLayout($layout);
        $layout->setHorizontalGroup($layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGroup($layout->createSequentialGroup()->addComponent($self->{jLabel1})->addPreferredGap(($javax::swing::LayoutStyle::ComponentPlacement // java::lang::Object::jstatic('javax::swing::LayoutStyle', 'ComponentPlacement'))->{RELATED}, 15, 32767)->addComponent($self->{colorAtActionJButton})));
        $layout->setVerticalGroup($layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{LEADING})->addGroup($layout->createParallelGroup(($javax::swing::GroupLayout::Alignment // java::lang::Object::jstatic('javax::swing::GroupLayout', 'Alignment'))->{BASELINE})->addComponent($self->{jLabel1})->addComponent($self->{colorAtActionJButton})));
}


sub okJButtonActionPerformed {
    my ($self, $evt) = @_;
    return $self->SUPER::okJButtonActionPerformed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::okJButtonActionPerformed');
        $self->update();
        $self->getColorAtActionJDialog()->setVisible(0);
}


sub colorAtActionJButtonActionPerformed {
    my ($self, $evt) = @_;
    return $self->SUPER::colorAtActionJButtonActionPerformed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::colorAtActionJButtonActionPerformed');
        $self->getColorAtActionJDialog()->setVisible(1);
}

use java::lang::Object ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringValidationUtil ();
# lazy: use org::allbinary::media::image::analysis::ColorRangeInterface ();
# lazy: use org::allbinary::string::CommonStrings ();
# use java::awt::Dimension ();
# use java::awt::event::ActionEvent ();
# use java::awt::event::ActionListener ();
# use javax::swing::GroupLayout ();
# use javax::swing::JButton ();
# use javax::swing::JDialog ();
# use javax::swing::JLabel ();
# use javax::swing::JPanel ();
# use javax::swing::JTextField ();
# use javax::swing::LayoutStyle ();

1;

