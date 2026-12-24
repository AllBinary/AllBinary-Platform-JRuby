# 
# AllBinary Open License Version 1 
# Copyright (c) 2002 AllBinary 
#  
# By agreeing to this license you and any business entity you represent are 
# legally bound to the AllBinary Open License Version 1 legal agreement. 
#  
# You may obtain the AllBinary Open License Version 1 legal agreement from 
# AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
#  
# Created By: Travis Berthelot  
# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.media.audio

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/media/audio/CompositeSound"

module ::Org; module Allbinary; module Media; module Audio

class WorkSound < CompositeSound
    

    def initialize()
        super("resource:/wav/work.wav")
    end
    

    def self.getInstance()
        return @@soundInterface
    end

    def self.soundInterface()
        WorkSound.java_static_fields unless @java_static_fields_started
        return defined?(@@soundInterface) ? @@soundInterface : nil
    end

    def self.soundInterface=(value)
        WorkSound.java_static_fields unless @java_static_fields_started
        @@soundInterface = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@soundInterface = WorkSound.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            WorkSound.java_static_fields
            return WorkSound.const_get(name, false) if WorkSound.const_defined?(name, false)
            return nil
        end
        super
    end
end

autoload :Sound, "org/allbinary/media/audio/Sound" unless const_defined?(:Sound, false)

begin
    WorkSound.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

