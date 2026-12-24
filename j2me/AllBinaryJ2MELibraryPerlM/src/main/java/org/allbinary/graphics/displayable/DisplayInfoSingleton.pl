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

package org::allbinary::graphics::displayable::DisplayInfoSingleton;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use parent -norequire,'java::lang::Object';

tie our $SINGLETON, 'java::lang::LazyStatic', sub { 'org::allbinary::graphics::displayable::DisplayInfoSingleton'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonLabels} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonLabels'} // java::lang::Object::jload('org::allbinary::string::CommonLabels'))->getInstance();
    $self->{commonSeps} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{ORIENTATION} = "ORIENTATION";
    $self->{ADJUSTING_FOR_SCALING_IN_PORTRAIT} = "Adjusting for Scaling in portrait display ratio: ";
    $self->{ADJUSTING_FOR_SCALING_IN_LANDSCAPE} = "Adjusting for Scaling in landscape display ratio: ";
    $self->{last} = [(0) x (4)];
    $self->{lastHalf} = [(0) x (4)];
    $self->{full} = [(0) x (4)];
    $self->{top} = 0 unless exists $self->{top};
    $self->{left} = 0 unless exists $self->{left};
    $self->{xOffset} = 0 unless exists $self->{xOffset};
    $self->{yOffset} = 0 unless exists $self->{yOffset};
    $self->{scaleLargestTo} = 0.0 unless exists $self->{scaleLargestTo};
    $self->{WIDTH} = 0;
    $self->{HEIGHT} = 1;
    $self->{CUSTOM_WIDTH} = 2;
    $self->{CUSTOM_HEIGHT} = 3;
    $self->{scalableListener} = ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::BaseScalable'} // java::lang::Object::jload('org::allbinary::graphics::displayable::BaseScalable'))->new();
    $self->{displayRatio} = 0.0 unless exists $self->{displayRatio};
    $self->{ratio} = 1.0;
    $self->{SET_LAST_SIZE_METHOD_NAME} = "setLastSize";
    $self->{FULL_WIDTH} = " FullWidth: ";
    $self->{FULL_HEIGHT} = " FullHeight: ";
    $self->{LAST_WIDTH} = "LastWidth: ";
    $self->{LAST_HEIGHT} = " LastHeight: ";
    $self->{PORTRAIT} = "Portrait";
    $self->{LANDSCAPE} = "Landscape";
    $self->{displayChangeEvent} = ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::event::DisplayChangeEvent'} // java::lang::Object::jload('org::allbinary::graphics::displayable::event::DisplayChangeEvent'))->new($self);
    $self->{FIRE_METHOD_NAME} = "fire";
    $self->{REASON} = "reason: ";
    $self->{UPDATE_FROM_ORIENTATION_CHANGE} = "Updating from Orientation Change ";
    $self->{list} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    $self->{DISPLAY_INFO} = "Display Info: ";
    $self->{FULL} = "full";
    $self->{LAST} = "last";
    $self->{LAST_HALF} = "lastHalf";
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::graphics::displayable::DisplayInfoSingleton::SINGLETON;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        my $size = scalar(@{$self->{last}});
        for (my $index = 0; $index < $size; $index++) {
            $self->{last}->[$index] = 0;
            $self->{lastHalf}->[$index] = 0;
            $self->{full}->[$index] = 0;
        }
        if (($java::lang::Object::jloaded{'org::allbinary::AndroidUtil'} // java::lang::Object::jload('org::allbinary::AndroidUtil'))->isAndroid()) {
            $self->{scaleLargestTo} = 640.0;
        } else {
            $self->{scaleLargestTo} = 1080.0;
        }
    return $self;
}


sub getLastHalf {
    my ($self) = @_;
        return $self->{lastHalf};
}


sub getLast {
    my ($self) = @_;
        return $self->{last};
}


sub getFull {
    my ($self) = @_;
        return $self->{full};
}


sub getScaleLargestTo {
    my ($self) = @_;
        return $self->{scaleLargestTo};
}


sub setScaleLargestTo {
    my ($self, $scaleLargestTo) = @_;
        $self->{scaleLargestTo} = $scaleLargestTo;
}


sub setLastSize {
    my ($self, $aLastWidth, $aLastHeight, $reason) = @_;
        if ($self->{full}->[$self->{WIDTH}] != $aLastWidth || $self->{full}->[$self->{HEIGHT}] != $aLastHeight) {
            $self->setLastSizeForce($aLastWidth, $aLastHeight, $reason);
        }
}


sub setLastSizeForce {
    my ($self, $aLastWidth, $aLastHeight, $reason) = @_;
        my $stringMaker = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $self->{logUtil}->putF(java::lang::Object::jstring($stringMaker->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonLabels'} // java::lang::Object::jload('org::allbinary::string::CommonLabels'))->getInstance()->{START_LABEL})->append($reason)), $self, $self->{SET_LAST_SIZE_METHOD_NAME});
        my $aFullWidth = $aLastWidth;
        my $aFullHeight = $aLastHeight;
        $stringMaker->delete(0, java::lang::Object::jstring_call($stringMaker, 'length'));
        $self->{logUtil}->putF(java::lang::Object::jstring($stringMaker->append($self->{FULL_WIDTH})->appendint($aFullWidth)->append($self->{FULL_HEIGHT})->appendint($aFullHeight)->append(java::lang::Object::jstring($self))), $self, $self->{SET_LAST_SIZE_METHOD_NAME});
        my $operatingSystemInterface = ($java::lang::Object::jloaded{'org::allbinary::logic::system::os::OperatingSystemFactory'} // java::lang::Object::jload('org::allbinary::logic::system::os::OperatingSystemFactory'))->getInstance()->getOperatingSystemInstance();
        if ($operatingSystemInterface->isOverScan()) {
            $aLastWidth = int((((($aLastWidth * $operatingSystemInterface->getOverScanXPercent()) & 4294967295) ^ 2147483648) - 2147483648) / 100);
            $aLastHeight = int((((($aLastHeight * $operatingSystemInterface->getOverScanYPercent()) & 4294967295) ^ 2147483648) - 2147483648) / 100);
        }
        if ($operatingSystemInterface->isScalable()) {
            if ($self->isPortraitWH($aLastWidth, $aLastHeight)) {
                if ($aLastHeight > $self->{scaleLargestTo}) {
                    $self->{displayRatio} = do { my $jl = $self->{scaleLargestTo}; my $jr = $aLastHeight; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
                    $self->{ratio} = do { my $jl = $aLastHeight; my $jr = $self->{scaleLargestTo}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
                    $stringMaker->delete(0, java::lang::Object::jstring_call($stringMaker, 'length'));
                    $self->{logUtil}->putF(java::lang::Object::jstring($stringMaker->append($self->{ADJUSTING_FOR_SCALING_IN_PORTRAIT})->appendfloat($self->{displayRatio})), $self, $self->{SET_LAST_SIZE_METHOD_NAME});
                    $aLastWidth = java::lang::Object::jd2i(($aLastWidth * $self->{displayRatio}));
                    $aLastHeight = java::lang::Object::jd2i(($aLastHeight * $self->{displayRatio}));
                    $self->{scalableListener}->scale($self->{ratio});
                } else {
                    $self->{ratio} = 1.0;
                    $self->{scalableListener}->scale($self->{ratio});
                }
            } else {
                if ($aLastWidth > $self->{scaleLargestTo}) {
                    $self->{displayRatio} = do { my $jl = $self->{scaleLargestTo}; my $jr = $aLastWidth; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
                    $self->{ratio} = do { my $jl = $aLastWidth; my $jr = $self->{scaleLargestTo}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
                    $stringMaker->delete(0, java::lang::Object::jstring_call($stringMaker, 'length'));
                    $self->{logUtil}->putF(java::lang::Object::jstring($stringMaker->append($self->{ADJUSTING_FOR_SCALING_IN_LANDSCAPE})->appendfloat($self->{displayRatio})), $self, $self->{SET_LAST_SIZE_METHOD_NAME});
                    $aLastWidth = java::lang::Object::jd2i(($aLastWidth * $self->{displayRatio}));
                    $aLastHeight = java::lang::Object::jd2i(($aLastHeight * $self->{displayRatio}));
                    $self->{scalableListener}->scale($self->{ratio});
                } else {
                    $self->{ratio} = 1.0;
                    $self->{scalableListener}->scale($self->{ratio});
                }
            }
        }
        $stringMaker->delete(0, java::lang::Object::jstring_call($stringMaker, 'length'));
        $self->{logUtil}->putF(java::lang::Object::jstring($stringMaker->append($self->{LAST_WIDTH})->appendint($aLastWidth)->append($self->{LAST_HEIGHT})->appendint($aLastHeight)), $self, $self->{SET_LAST_SIZE_METHOD_NAME});
        $self->{xOffset} = (((($aFullWidth - $aLastWidth) & 4294967295) ^ 2147483648) - 2147483648);
        $self->{yOffset} = (((($aFullHeight - $aLastHeight) & 4294967295) ^ 2147483648) - 2147483648);
        $self->{left} = $self->{scalableListener}->getLeft($self->{xOffset});
        $self->{top} = $self->{scalableListener}->getTop($self->{yOffset});
        $self->{full}->[$self->{WIDTH}] = $aFullWidth;
        $self->{full}->[$self->{HEIGHT}] = $aFullHeight;
        $self->{last}->[$self->{WIDTH}] = $aLastWidth;
        $self->{lastHalf}->[$self->{WIDTH}] = (do { use integer; $self->{last}->[$self->{WIDTH}] >> 1 });
        $self->{last}->[$self->{HEIGHT}] = $aLastHeight;
        $self->{lastHalf}->[$self->{HEIGHT}] = (do { use integer; $self->{last}->[$self->{HEIGHT}] >> 1 });
        ($java::lang::Object::jloaded{'org::allbinary::graphics::threed::SWTJOGLProcessor'} // java::lang::Object::jload('org::allbinary::graphics::threed::SWTJOGLProcessor'))->getInstance()->setCustom($aLastWidth, $aLastHeight, $self->{ratio});
        $self->add($self->{SET_LAST_SIZE_METHOD_NAME});
}


sub isPortraitWH {
    my ($self, $lastWidth, $lastHeight) = @_;
        if ($lastHeight > $lastWidth) {
            return 1;
        } else {
            return 0;
        }
}


sub isPortrait {
    my ($self) = @_;
        return $self->isPortraitWH($self->{last}->[$self->{WIDTH}], $self->{last}->[$self->{HEIGHT}]);
}


sub add {
    my ($self, $reason) = @_;
        my $stringMaker = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $self->{logUtil}->putF(java::lang::Object::jstring($stringMaker->append($self->{REASON})->append($reason)), $self, $self->{FIRE_METHOD_NAME});
        $stringMaker->delete(0, java::lang::Object::jstring_call($stringMaker, 'length'));
        $self->{logUtil}->putF($self->toStringAppend($stringMaker), $self, $self->{FIRE_METHOD_NAME});
        $self->{list}->add($reason);
}


sub process {
    my ($self) = @_;
        try {
            if ($self->{list}->size() > 0) {
                $self->processForced();
            }
            $self->{list}->clear();
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->putOE($self->{commonStrings}->{EXCEPTION}, $self, $self->{FIRE_METHOD_NAME}, $e);
            } else { die $jexception; }}
}


sub processForced {
    my ($self) = @_;
        try {
            my $swtJOGLProcessor = ($java::lang::Object::jloaded{'org::allbinary::graphics::threed::SWTJOGLProcessor'} // java::lang::Object::jload('org::allbinary::graphics::threed::SWTJOGLProcessor'))->getInstance();
            $swtJOGLProcessor->clear();
            ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::event::DisplayChangeEventHandler'} // java::lang::Object::jload('org::allbinary::graphics::displayable::event::DisplayChangeEventHandler'))->getInstance()->fireEvent($self->{displayChangeEvent});
            ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::event::LastDisplayChangeEventHandler'} // java::lang::Object::jload('org::allbinary::graphics::displayable::event::LastDisplayChangeEventHandler'))->getInstance()->fireEvent($self->{displayChangeEvent});
            $swtJOGLProcessor->onSurfaceChanged();
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->putOE($self->{commonStrings}->{EXCEPTION}, $self, $self->{FIRE_METHOD_NAME}, $e);
            } else { die $jexception; }}
}


sub update {
    my ($self, $displayable, $reason) = @_;
        my $aLastWidth = $displayable->getWidth();
        my $aLastHeight = $displayable->getHeight();
        my $aFullWidth = $aLastWidth;
        my $aFullHeight = $aLastHeight;
        my $stringMaker = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $self->{logUtil}->putF(java::lang::Object::jstring($stringMaker->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonLabels'} // java::lang::Object::jload('org::allbinary::string::CommonLabels'))->getInstance()->{START_LABEL})->append($reason)->append($self->{LAST_WIDTH})->appendint($aLastWidth)->append($self->{LAST_HEIGHT})->appendint($aLastHeight)->append($self->{commonSeps}->{SPACE})->append(java::lang::Object::jstring($self))), $self, $self->{commonStrings}->{UPDATE});
        if ($aLastWidth > 0 && $aLastHeight > 0) {
            my $features = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::Features'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::Features'))->getInstance();
            my $openGLFeatureFactory = ($java::lang::Object::jloaded{'org::allbinary::graphics::opengles::OpenGLFeatureFactory'} // java::lang::Object::jload('org::allbinary::graphics::opengles::OpenGLFeatureFactory'))->getInstance();
            if (!($features->isDefault($openGLFeatureFactory->{OPENGL})) || $self->{last}->[$self->{WIDTH}] != $aLastWidth || $self->{last}->[$self->{HEIGHT}] != $aLastHeight) {
                $stringMaker->delete(0, java::lang::Object::jstring_call($stringMaker, 'length'));
                $self->{logUtil}->putF(java::lang::Object::jstring($stringMaker->append($self->{UPDATE_FROM_ORIENTATION_CHANGE})), $self, $self->{commonStrings}->{UPDATE});
                my $operatingSystemInterface = ($java::lang::Object::jloaded{'org::allbinary::logic::system::os::OperatingSystemFactory'} // java::lang::Object::jload('org::allbinary::logic::system::os::OperatingSystemFactory'))->getInstance()->getOperatingSystemInstance();
                if ($operatingSystemInterface->isOverScan()) {
                    $aLastWidth = int((((($aLastWidth * $operatingSystemInterface->getOverScanXPercent()) & 4294967295) ^ 2147483648) - 2147483648) / 100);
                    $aLastHeight = int((((($aLastHeight * $operatingSystemInterface->getOverScanYPercent()) & 4294967295) ^ 2147483648) - 2147483648) / 100);
                }
                if ($operatingSystemInterface->isScalable()) {
                    if ($self->isPortraitWH($aLastWidth, $aLastHeight)) {
                        if ($aLastHeight > $self->{scaleLargestTo}) {
                            $self->{displayRatio} = do { my $jl = $self->{scaleLargestTo}; my $jr = $aLastHeight; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
                            $self->{ratio} = do { my $jl = $aLastHeight; my $jr = $self->{scaleLargestTo}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
                            $stringMaker->delete(0, java::lang::Object::jstring_call($stringMaker, 'length'));
                            $self->{logUtil}->putF(java::lang::Object::jstring($stringMaker->append($self->{ADJUSTING_FOR_SCALING_IN_PORTRAIT})->appendfloat($self->{displayRatio})), $self, $self->{commonStrings}->{UPDATE});
                            $aLastWidth = java::lang::Object::jd2i(($aLastWidth * $self->{displayRatio}));
                            $aLastHeight = java::lang::Object::jd2i(($aLastHeight * $self->{displayRatio}));
                            $self->{scalableListener}->scale($self->{ratio});
                        } else {
                            $self->{ratio} = 1.0;
                            $self->{scalableListener}->scale($self->{ratio});
                        }
                    } else {
                        if ($aLastWidth > $self->{scaleLargestTo}) {
                            $self->{displayRatio} = do { my $jl = $self->{scaleLargestTo}; my $jr = $aLastWidth; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
                            $self->{ratio} = do { my $jl = $aLastWidth; my $jr = $self->{scaleLargestTo}; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) };
                            $stringMaker->delete(0, java::lang::Object::jstring_call($stringMaker, 'length'));
                            $self->{logUtil}->putF(java::lang::Object::jstring($stringMaker->append($self->{ADJUSTING_FOR_SCALING_IN_LANDSCAPE})->appendfloat($self->{displayRatio})), $self, $self->{commonStrings}->{UPDATE});
                            $aLastWidth = java::lang::Object::jd2i(($aLastWidth * $self->{displayRatio}));
                            $aLastHeight = java::lang::Object::jd2i(($aLastHeight * $self->{displayRatio}));
                            $self->{scalableListener}->scale($self->{ratio});
                        } else {
                            $self->{ratio} = 1.0;
                            $self->{scalableListener}->scale($self->{ratio});
                        }
                    }
                }
                $stringMaker->delete(0, java::lang::Object::jstring_call($stringMaker, 'length'));
                $self->{logUtil}->putF(java::lang::Object::jstring($stringMaker->append($self->{UPDATE_FROM_ORIENTATION_CHANGE})->append($self->{LAST_WIDTH})->appendint($aLastWidth)->append($self->{LAST_HEIGHT})->appendint($aLastHeight)), $self, $self->{commonStrings}->{UPDATE});
                $self->{xOffset} = (((($aFullWidth - $aLastWidth) & 4294967295) ^ 2147483648) - 2147483648);
                $self->{yOffset} = (((($aFullHeight - $aLastHeight) & 4294967295) ^ 2147483648) - 2147483648);
                $self->{left} = $self->{scalableListener}->getLeft($self->{xOffset});
                $self->{top} = $self->{scalableListener}->getTop($self->{yOffset});
                $self->{full}->[$self->{WIDTH}] = $aFullWidth;
                $self->{full}->[$self->{HEIGHT}] = $aFullHeight;
                $self->{last}->[$self->{WIDTH}] = $aLastWidth;
                $self->{lastHalf}->[$self->{WIDTH}] = (do { use integer; $self->{last}->[$self->{WIDTH}] >> 1 });
                $self->{last}->[$self->{HEIGHT}] = $aLastHeight;
                $self->{lastHalf}->[$self->{HEIGHT}] = (do { use integer; $self->{last}->[$self->{HEIGHT}] >> 1 });
                ($java::lang::Object::jloaded{'org::allbinary::graphics::threed::SWTJOGLProcessor'} // java::lang::Object::jload('org::allbinary::graphics::threed::SWTJOGLProcessor'))->getInstance()->setCustom($aLastWidth, $aLastHeight, $self->{ratio});
                $self->add($self->{commonStrings}->{UPDATE});
            }
        }
}


sub toString {
    my ($self) = @_;
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        return $self->toStringAppend($stringBuffer);
}


sub toStringAppend {
    my ($self, $stringBuffer) = @_;
        $stringBuffer->append($self->{DISPLAY_INFO});
        $stringBuffer->append($self->{FULL});
        $stringBuffer->append($self->{commonLabels}->{WIDTH_LABEL});
        $stringBuffer->appendint($self->{full}->[$self->{WIDTH}]);
        $stringBuffer->append($self->{commonSeps}->{SPACE});
        $stringBuffer->append($self->{FULL});
        $stringBuffer->append($self->{commonLabels}->{HEIGHT_LABEL});
        $stringBuffer->appendint($self->{full}->[$self->{HEIGHT}]);
        $stringBuffer->append($self->{commonSeps}->{SPACE});
        $stringBuffer->append($self->{LAST});
        $stringBuffer->append($self->{commonLabels}->{WIDTH_LABEL});
        $stringBuffer->appendint($self->{last}->[$self->{WIDTH}]);
        $stringBuffer->append($self->{commonSeps}->{SPACE});
        $stringBuffer->append($self->{LAST});
        $stringBuffer->append($self->{commonLabels}->{HEIGHT_LABEL});
        $stringBuffer->appendint($self->{last}->[$self->{HEIGHT}]);
        $stringBuffer->append($self->{commonSeps}->{SPACE});
        $stringBuffer->append($self->{LAST_HALF});
        $stringBuffer->append($self->{commonLabels}->{WIDTH_LABEL});
        $stringBuffer->appendint($self->{lastHalf}->[$self->{WIDTH}]);
        $stringBuffer->append($self->{commonSeps}->{SPACE});
        $stringBuffer->append($self->{LAST_HALF});
        $stringBuffer->append($self->{commonLabels}->{HEIGHT_LABEL});
        $stringBuffer->appendint($self->{lastHalf}->[$self->{HEIGHT}]);
        $stringBuffer->append($self->{commonSeps}->{SPACE});
        $stringBuffer->append(($self->isPortrait() ? $self->{PORTRAIT} : $self->{LANDSCAPE}));
        return java::lang::Object::jstring($stringBuffer);
}


sub getTop {
    my ($self) = @_;
        return $self->{top};
}


sub getLeft {
    my ($self) = @_;
        return $self->{left};
}


sub getLastWidth {
    my ($self) = @_;
        return $self->{last}->[$self->{WIDTH}];
}


sub getLastHeight {
    my ($self) = @_;
        return $self->{last}->[$self->{HEIGHT}];
}


sub getLastHalfWidth {
    my ($self) = @_;
        return $self->{lastHalf}->[$self->{WIDTH}];
}


sub getLastHalfHeight {
    my ($self) = @_;
        return $self->{lastHalf}->[$self->{HEIGHT}];
}


sub getCustomLastWidth {
    my ($self) = @_;
        return $self->{last}->[$self->{CUSTOM_WIDTH}];
}


sub getCustomLastHeight {
    my ($self) = @_;
        return $self->{last}->[$self->{CUSTOM_HEIGHT}];
}


sub getRawLastWidth {
    my ($self) = @_;
        return $self->{last}->[$self->{WIDTH}];
}


sub getRawLastHeight {
    my ($self) = @_;
        return $self->{last}->[$self->{HEIGHT}];
}


sub setCustom {
    my ($self, $width, $height) = @_;
        $self->{last}->[$self->{CUSTOM_WIDTH}] = $width;
        $self->{lastHalf}->[$self->{CUSTOM_WIDTH}] = (do { use integer; $self->{last}->[$self->{CUSTOM_WIDTH}] >> 1 });
        $self->{last}->[$self->{CUSTOM_HEIGHT}] = $height;
        $self->{lastHalf}->[$self->{CUSTOM_HEIGHT}] = (do { use integer; $self->{last}->[$self->{CUSTOM_HEIGHT}] >> 1 });
}


sub setScalableListener {
    my ($self, $scalableListener) = @_;
        $self->{scalableListener} = $scalableListener;
}


sub getScalableListener {
    my ($self) = @_;
        return $self->{scalableListener};
}


sub getRatio {
    my ($self) = @_;
        return $self->{ratio};
}


sub getDisplayRatio {
    my ($self) = @_;
        return $self->{displayRatio};
}


sub setOffset {
    my ($self, $left, $top) = @_;
        $self->{left} = $left;
}


sub getxOffset {
    my ($self) = @_;
        return $self->{xOffset};
}


sub getyOffset {
    my ($self) = @_;
        return $self->{yOffset};
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Displayable ();
# lazy: use org::allbinary::AndroidUtil ();
# lazy: use org::allbinary::game::configuration::feature::Features ();
# lazy: use org::allbinary::graphics::displayable::event::DisplayChangeEvent ();
# lazy: use org::allbinary::graphics::displayable::event::DisplayChangeEventHandler ();
# lazy: use org::allbinary::graphics::displayable::event::LastDisplayChangeEventHandler ();
# lazy: use org::allbinary::graphics::opengles::OpenGLFeatureFactory ();
# lazy: use org::allbinary::graphics::threed::SWTJOGLProcessor ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::communication::log::PreLogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::system::os::GenericOperatingSystem ();
# lazy: use org::allbinary::logic::system::os::OperatingSystemFactory ();
# lazy: use org::allbinary::string::CommonLabels ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::graphics::displayable::BaseScalable ();

1;

