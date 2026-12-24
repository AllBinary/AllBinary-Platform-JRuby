# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Media; module Audio

class SoundStrings
    attr_accessor :STOP_ALL, :CLOSE_ALL, :SOUND, :INIT_SOUND, :STOPPING_SOUND, :CLOSING_SOUND

    def jfields_org_allbinary_media_audio_SoundStrings
        @STOP_ALL = "stopAll"
        @CLOSE_ALL = "closeAll"
        @SOUND = " Sound: "
        @INIT_SOUND = "Initializing Sound: "
        @STOPPING_SOUND = "Stopping Sound: "
        @CLOSING_SOUND = "Closing Sound: "
    end

    def initialize
        jfields_org_allbinary_media_audio_SoundStrings
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_media_audio_SoundStrings_instance
    end

    def self.instance()
        SoundStrings.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_media_audio_SoundStrings_instance) ? @@jfields_org_allbinary_media_audio_SoundStrings_instance : nil
    end

    def self.instance=(value)
        SoundStrings.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_media_audio_SoundStrings_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_media_audio_SoundStrings_instance = SoundStrings.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            SoundStrings.java_static_fields
            return SoundStrings.const_get(name, false) if SoundStrings.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    SoundStrings.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

