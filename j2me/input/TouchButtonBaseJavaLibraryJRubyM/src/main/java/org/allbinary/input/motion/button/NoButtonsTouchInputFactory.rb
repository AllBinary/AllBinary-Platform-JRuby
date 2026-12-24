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
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Input; module Motion; module Button

class NoButtonsTouchInputFactory
    

    def self.getInstance()
        return @@jfields_org_allbinary_input_motion_button_NoButtonsTouchInputFactory_instance
    end

    def self.instance()
        NoButtonsTouchInputFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_input_motion_button_NoButtonsTouchInputFactory_instance) ? @@jfields_org_allbinary_input_motion_button_NoButtonsTouchInputFactory_instance : nil
    end

    def self.instance=(value)
        NoButtonsTouchInputFactory.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_input_motion_button_NoButtonsTouchInputFactory_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_input_motion_button_NoButtonsTouchInputFactory_instance = BaseTouchInput.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            NoButtonsTouchInputFactory.java_static_fields
            return NoButtonsTouchInputFactory.const_get(name, false) if NoButtonsTouchInputFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

autoload :BaseTouchInput, "org/allbinary/input/motion/button/BaseTouchInput" unless const_defined?(:BaseTouchInput, false)

begin
    NoButtonsTouchInputFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

