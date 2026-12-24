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

package org::allbinary::graphics::canvas::transition::progress::AndroidTitleProgressBar;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::graphics::canvas::transition::progress::ProgressCanvas';


sub _init_fields {
    my ($self) = @_;
    $self->{showTitleProgressBarRunnable} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::graphics::canvas::transition::progress::ShowTitleProgressBarRunnable'->new($self) };
    $self->{dismissTitleProgressBarRunnable} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::graphics::canvas::transition::progress::DismissTitleProgressBarRunnable'->new($self) };
    $self->{progressDialogPortionSetProgressRunnable} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::graphics::canvas::transition::progress::TitleProgressBarPortionSetProgressRunnable'->new($self) };
    $self->{progressDialogSetProgressRunnable} = do { local $java::lang::Object::jouter = $self; 'org::allbinary::graphics::canvas::transition::progress::TitleProgressBarSetProgressRunnable'->new($self) };
    $self->{progressActivity} = ($org::allbinary::android::activity::NullProgressActivity::NULL_PROGRESS_ACTIVITY // java::lang::Object::jstatic('org::allbinary::android::activity::NullProgressActivity', 'NULL_PROGRESS_ACTIVITY'));
    $self->{portion} = 0;
}


sub new {
    my ($class, $title, $backgroundBasicColor, $foregroundBasicColor) = @_;
    @{$java::lang::Object::jpre{$class}}{'portion'} = (0); my $self = $class->SUPER::new($title, $backgroundBasicColor, $foregroundBasicColor);
    _init_fields($self);
        # super(...) made $self above
    return $self;
}


sub init_jsig_ProgressActivityInterface {
    my ($self, $activity) = @_;
    return $self->SUPER::init(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::android::activity::ProgressActivityInterface'))) && __PACKAGE__->can('SUPER::init');
        $self->{progressActivity} = $activity;
}

sub init {
return $_[0]->init_jsig_ProgressActivityInterface(@_[1..$#_]) if @_ == 2 && (!defined($_[1]) || UNIVERSAL::isa($_[1], 'org::allbinary::android::activity::ProgressActivityInterface'));
return $_[0]->SUPER::init(@_[1..$#_]) if @_ == 2 && (!defined($_[1]) || UNIVERSAL::isa($_[1], 'org::allbinary::midlet::AllBinaryMidlet'));
    return $_[0]->SUPER::init(@_[1..$#_]) if @_ != 2 && __PACKAGE__->can('SUPER::init');
    return $_[0]->init_jsig_ProgressActivityInterface(@_[1..$#_]);
}


sub isInitialized {
    my ($self) = @_;
    return $self->SUPER::isInitialized(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isInitialized');
        if (!java::lang::Object::jsame($self->{progressActivity}, ($org::allbinary::android::activity::NullProgressActivity::NULL_PROGRESS_ACTIVITY // java::lang::Object::jstatic('org::allbinary::android::activity::NullProgressActivity', 'NULL_PROGRESS_ACTIVITY')))
            ) {
            return 1;
        } else {
            return 0;
        }
}


sub start {
    my ($self) = @_;
    return $self->SUPER::start(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::start');
        try {
            $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, $self->{commonStrings}->{START_METHOD_NAME});
            $self->SUPER::start();
            $self->{progressActivity}->runOnUiThread($self->{showTitleProgressBarRunnable});
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{START_METHOD_NAME}, $e);
            } else { die $jexception; }}
}


sub end {
    my ($self) = @_;
    return $self->SUPER::end(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::end');
        try {
            $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, $self->{commonStrings}->{END_METHOD_NAME});
            $self->{progressActivity}->runOnUiThread($self->{dismissTitleProgressBarRunnable});
            $self->SUPER::end();
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{END_METHOD_NAME}, $e);
            } else { die $jexception; }}
}


sub addPortion {
    my ($self, $value, $text, $index) = @_;
    return $self->SUPER::addPortion(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::addPortion');
        try {
            $self->SUPER::addPortion($value, $text, $index);
            $self->{portion} = $value;
            $self->{progressActivity}->runOnUiThread($self->{progressDialogPortionSetProgressRunnable});
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{ADD_PORTION}, $e);
            } else { die $jexception; }}
}


sub addNormalPortion {
    my ($self, $value, $text) = @_;
    return $self->SUPER::addNormalPortion(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::addNormalPortion');
        try {
            $self->SUPER::addNormalPortion($value, $text);
            $self->{portion} = $value;
            $self->{progressActivity}->runOnUiThread($self->{progressDialogPortionSetProgressRunnable});
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{ADD_PORTION}, $e);
            } else { die $jexception; }}
}


sub setValue {
    my ($self, $value) = @_;
    return $self->SUPER::setValue(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setValue');
        try {
            $self->SUPER::setValue($value);
            $self->{progressActivity}->runOnUiThread($self->{progressDialogSetProgressRunnable});
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "setValue", $e);
            } else { die $jexception; }}
}


sub waitUntilDisplayed {
    my ($self) = @_;
    return $self->SUPER::waitUntilDisplayed(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::waitUntilDisplayed');
}


sub paint {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
}
{
    package org::allbinary::graphics::canvas::transition::progress::TitleProgressBarSetProgressRunnable;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'java::lang::Object';
    

    sub _init_fields {
        my ($self) = @_;
        $self->{androidTitleProgressBar} = undef unless exists $self->{androidTitleProgressBar};
    }
    

    sub new {
        my ($class, $androidTitleProgressBar) = @_;
        my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
        $self->{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            $self->{androidTitleProgressBar} = $androidTitleProgressBar;
        return $self;
    }
    

    sub run {
        my ($self) = @_;
            my $logUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            try {
                my $value = java::lang::Object::jd2i($self->{androidTitleProgressBar}->getValue());
                $self->{androidTitleProgressBar}->{progressActivity}->onTitleProgressBarSetProgress($value);
            } catch ($jexception) {
                $jexception = java::lang::Throwable::jwrap($jexception);
                if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
                $logUtil->put($commonStrings->{EXCEPTION}, $self, $commonStrings->{RUN}, $e);
                } else { die $jexception; }}
    }
    }

{
    package org::allbinary::graphics::canvas::transition::progress::TitleProgressBarPortionSetProgressRunnable;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'java::lang::Object';
    

    sub _init_fields {
        my ($self) = @_;
        $self->{androidTitleProgressBar} = undef unless exists $self->{androidTitleProgressBar};
    }
    

    sub new {
        my ($class, $androidTitleProgressBar) = @_;
        my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
        $self->{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            $self->{androidTitleProgressBar} = $androidTitleProgressBar;
        return $self;
    }
    

    sub run {
        my ($self) = @_;
            my $logUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            try {
                my $value = java::lang::Object::jd2i(($self->{androidTitleProgressBar}->getValue() + do { my $jl = $self->{androidTitleProgressBar}->getMaxValue(); my $jr = $self->{androidTitleProgressBar}->{portion}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) }));
                $self->{androidTitleProgressBar}->{progressActivity}->onTitleProgressBarSetProgress($value);
            } catch ($jexception) {
                $jexception = java::lang::Throwable::jwrap($jexception);
                if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
                $logUtil->put($commonStrings->{EXCEPTION}, $self, $commonStrings->{RUN}, $e);
                } else { die $jexception; }}
    }
    }

{
    package org::allbinary::graphics::canvas::transition::progress::ShowTitleProgressBarRunnable;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'java::lang::Object';
    

    sub _init_fields {
        my ($self) = @_;
        $self->{androidTitleProgressBar} = undef unless exists $self->{androidTitleProgressBar};
    }
    

    sub new {
        my ($class, $androidTitleProgressBar) = @_;
        my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
        $self->{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            $self->{androidTitleProgressBar} = $androidTitleProgressBar;
        return $self;
    }
    

    sub run {
        my ($self) = @_;
            my $logUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            try {
                my $maxValue = java::lang::Object::jd2i($self->{androidTitleProgressBar}->getMaxValue());
                $self->{androidTitleProgressBar}->{progressActivity}->onShowTitleProgressBar($maxValue, 0);
            } catch ($jexception) {
                $jexception = java::lang::Throwable::jwrap($jexception);
                if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
                $logUtil->put($commonStrings->{EXCEPTION}, $self, $commonStrings->{RUN}, $e);
                } else { die $jexception; }}
    }
    }

{
    package org::allbinary::graphics::canvas::transition::progress::DismissTitleProgressBarRunnable;
    use strict;
    use warnings;
    use feature 'try';
    no warnings 'experimental::try';
    use parent -norequire,'java::lang::Object';
    

    sub _init_fields {
        my ($self) = @_;
        $self->{androidTitleProgressBar} = undef unless exists $self->{androidTitleProgressBar};
    }
    

    sub new {
        my ($class, $androidTitleProgressBar) = @_;
        my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
        $self->{jouter} = $java::lang::Object::jouter;
        _init_fields($self);
            $self->{androidTitleProgressBar} = $androidTitleProgressBar;
        return $self;
    }
    

    sub run {
        my ($self) = @_;
            my $logUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            try {
                $self->{androidTitleProgressBar}->{progressActivity}->onDismissTitleProgressBar();
            } catch ($jexception) {
                $jexception = java::lang::Throwable::jwrap($jexception);
                if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
                $logUtil->put($commonStrings->{EXCEPTION}, $self, $commonStrings->{RUN}, $e);
                } else { die $jexception; }}
    }
    }


use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Graphics ();
use org::allbinary::android::activity::NullProgressActivity ();
# lazy: use org::allbinary::android::activity::ProgressActivityInterface ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
use org::allbinary::graphics::canvas::transition::progress::ProgressCanvas ();

1;

