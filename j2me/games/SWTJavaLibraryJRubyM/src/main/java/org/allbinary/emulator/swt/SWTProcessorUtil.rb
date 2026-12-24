# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.emulator.swt

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Emulator; module Swt

class SWTProcessorUtil
    attr_accessor :swtProcessor

    def jfields_org_allbinary_emulator_swt_SWTProcessorUtil
        @swtProcessor = SWTProcessor.getInstance()
    end

    def initialize
        jfields_org_allbinary_emulator_swt_SWTProcessorUtil
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_emulator_swt_SWTProcessorUtil_instance
    end

    def self.instance()
        SWTProcessorUtil.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_emulator_swt_SWTProcessorUtil_instance) ? @@jfields_org_allbinary_emulator_swt_SWTProcessorUtil_instance : nil
    end

    def self.instance=(value)
        SWTProcessorUtil.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_emulator_swt_SWTProcessorUtil_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_emulator_swt_SWTProcessorUtil_instance = SWTProcessorUtil.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            SWTProcessorUtil.java_static_fields
            return SWTProcessorUtil.const_get(name, false) if SWTProcessorUtil.const_defined?(name, false)
            return nil
        end
        super
    end
end

autoload :SWTProcessor, "org/allbinary/emulator/swt/SWTProcessor" unless const_defined?(:SWTProcessor, false)

begin
    SWTProcessorUtil.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

