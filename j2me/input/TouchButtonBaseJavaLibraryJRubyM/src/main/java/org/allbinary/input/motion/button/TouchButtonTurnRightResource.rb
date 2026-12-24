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
# package org.allbinary.input.motion.button

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/input/motion/button/TouchButtonResource"

module ::Org; module Allbinary; module Input; module Motion; module Button

class TouchButtonTurnRightResource < TouchButtonResource
    

    def self.getInstance()
        return @@jfields_org_allbinary_input_motion_button_TouchButtonTurnRightResource_instance
    end
    

    def initialize()
        super("/touch_button_turn_right_arrow_64_by_64.png", "/touch_button_turn_right_arrow_hint_64_by_64.png")
    end

    def self.instance()
        TouchButtonTurnRightResource.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_input_motion_button_TouchButtonTurnRightResource_instance) ? @@jfields_org_allbinary_input_motion_button_TouchButtonTurnRightResource_instance : nil
    end

    def self.instance=(value)
        TouchButtonTurnRightResource.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_input_motion_button_TouchButtonTurnRightResource_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_input_motion_button_TouchButtonTurnRightResource_instance = TouchButtonTurnRightResource.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            TouchButtonTurnRightResource.java_static_fields
            return TouchButtonTurnRightResource.const_get(name, false) if TouchButtonTurnRightResource.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    TouchButtonTurnRightResource.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

