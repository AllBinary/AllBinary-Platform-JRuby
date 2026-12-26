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
# frozen_string_literal: false
# package org.allbinary.media.audio

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/media/audio/BaseSoundsFactory"

module ::Org; module Allbinary; module Media; module Audio

class EarlySoundsFactory < BaseSoundsFactory
    

    # throws Exception
    def getSoundInterfaceArray()
        soundInterfaceArray = Array.new(2, nil)
        index = 0
        (java_aN65738 = soundInterfaceArray; java_iN65738 = (jp = index; index = ((((index + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp); java_aN65738[java_iN65738] = SelectSound.getInstance())
        (java_aN65788 = soundInterfaceArray; java_iN65788 = (jp = index; index = ((((index + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp); java_aN65788[java_iN65788] = ErrorSound.getInstance())
        return soundInterfaceArray
    end
    java_overload :getSoundInterfaceArray, 0
    

    def self.getInstance()
        return @@jfields_org_allbinary_media_audio_EarlySoundsFactory_instance
    end

    def self.instance()
        EarlySoundsFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_media_audio_EarlySoundsFactory_instance) ? @@jfields_org_allbinary_media_audio_EarlySoundsFactory_instance : nil
    end

    def self.instance=(value)
        EarlySoundsFactory.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_media_audio_EarlySoundsFactory_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_media_audio_EarlySoundsFactory_instance = EarlySoundsFactory.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            EarlySoundsFactory.java_static_fields
            return EarlySoundsFactory.const_get(name, false) if EarlySoundsFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

autoload :ErrorSound, "org/allbinary/media/audio/ErrorSound" unless const_defined?(:ErrorSound, false)
autoload :SelectSound, "org/allbinary/media/audio/SelectSound" unless const_defined?(:SelectSound, false)
autoload :Sound, "org/allbinary/media/audio/Sound" unless const_defined?(:Sound, false)

begin
    EarlySoundsFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

