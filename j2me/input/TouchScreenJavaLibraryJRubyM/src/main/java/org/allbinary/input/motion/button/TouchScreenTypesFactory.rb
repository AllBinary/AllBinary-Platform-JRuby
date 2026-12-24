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
# package org.allbinary.input.motion.button

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Input; module Motion; module Button

class TouchScreenTypesFactory
    attr_accessor :FINGER, :NOTOUCH, :STYLUS, :UNDEFINED

    def jfields_org_allbinary_input_motion_button_TouchScreenTypesFactory
        @FINGER = TouchScreenType.new("Finger")
        @NOTOUCH = TouchScreenType.new("No Touch")
        @STYLUS = TouchScreenType.new("Stylus")
        @UNDEFINED = TouchScreenType.new("Undefined")
    end

    def initialize
        jfields_org_allbinary_input_motion_button_TouchScreenTypesFactory
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_input_motion_button_TouchScreenTypesFactory_instance
    end

    def self.instance()
        TouchScreenTypesFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_input_motion_button_TouchScreenTypesFactory_instance) ? @@jfields_org_allbinary_input_motion_button_TouchScreenTypesFactory_instance : nil
    end

    def self.instance=(value)
        TouchScreenTypesFactory.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_input_motion_button_TouchScreenTypesFactory_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_input_motion_button_TouchScreenTypesFactory_instance = TouchScreenTypesFactory.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            TouchScreenTypesFactory.java_static_fields
            return TouchScreenTypesFactory.const_get(name, false) if TouchScreenTypesFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

autoload :TouchScreenType, "org/allbinary/input/motion/button/TouchScreenType" unless const_defined?(:TouchScreenType, false)

begin
    TouchScreenTypesFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

