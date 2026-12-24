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
# package org.allbinary.audio

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Audio

class AudioContentTypeDataFactory
    attr_accessor :MIME_AUDIO_TONE, :MIME_AUDIO_AMR, :MIME_AUDIO_AMR_WB, :MIME_AUDIO_WAV, :MIME_AUDIO_MIDI, :MIME_AUDIO_SP_MIDI

    def jfields_org_allbinary_audio_AudioContentTypeDataFactory
        @MIME_AUDIO_TONE = AudioContentTypeData.new("audio/x-tone-seq")
        @MIME_AUDIO_AMR = AudioContentTypeData.new("audio/amr")
        @MIME_AUDIO_AMR_WB = AudioContentTypeData.new("audio/amr-wb")
        @MIME_AUDIO_WAV = AudioContentTypeData.new("audio/x-wav")
        @MIME_AUDIO_MIDI = AudioContentTypeData.new("audio/midi")
        @MIME_AUDIO_SP_MIDI = AudioContentTypeData.new("audio/sp-midi")
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_audio_AudioContentTypeDataFactory_instance
    end
    

    def initialize()
        jfields_org_allbinary_audio_AudioContentTypeDataFactory
    end

    def self.instance()
        AudioContentTypeDataFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_audio_AudioContentTypeDataFactory_instance) ? @@jfields_org_allbinary_audio_AudioContentTypeDataFactory_instance : nil
    end

    def self.instance=(value)
        AudioContentTypeDataFactory.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_audio_AudioContentTypeDataFactory_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_audio_AudioContentTypeDataFactory_instance = AudioContentTypeDataFactory.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            AudioContentTypeDataFactory.java_static_fields
            return AudioContentTypeDataFactory.const_get(name, false) if AudioContentTypeDataFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

autoload :AudioContentTypeData, "org/allbinary/audio/AudioContentTypeData" unless const_defined?(:AudioContentTypeData, false)

begin
    AudioContentTypeDataFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end

