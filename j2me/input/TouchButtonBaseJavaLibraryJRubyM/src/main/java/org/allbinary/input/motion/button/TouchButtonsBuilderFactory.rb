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

class TouchButtonsBuilderFactory
    

    def getInstance()
        return NoButtonsTouchInputFactory.getInstance()
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            const_set(:NO_TOUCH_BUTTON_BUILDER_FACTORY, TouchButtonsBuilderFactory.new())
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:NO_TOUCH_BUTTON_BUILDER_FACTORY].include?(name)
            TouchButtonsBuilderFactory.java_static_fields
            return TouchButtonsBuilderFactory.const_get(name, false) if TouchButtonsBuilderFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

autoload :BaseTouchInput, "org/allbinary/input/motion/button/BaseTouchInput" unless const_defined?(:BaseTouchInput, false)
autoload :NoButtonsTouchInputFactory, "org/allbinary/input/motion/button/NoButtonsTouchInputFactory" unless const_defined?(:NoButtonsTouchInputFactory, false)

begin
    TouchButtonsBuilderFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

