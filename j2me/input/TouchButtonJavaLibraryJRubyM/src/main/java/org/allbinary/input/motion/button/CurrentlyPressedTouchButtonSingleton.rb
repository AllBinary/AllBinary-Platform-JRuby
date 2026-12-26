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

module ::Org; module Allbinary; module Input; module Motion; module Button

class CurrentlyPressedTouchButtonSingleton
    attr_accessor :list

    def jfields_org_allbinary_input_motion_button_CurrentlyPressedTouchButtonSingleton
        @list = ::Org::Allbinary::Util::BasicArrayListD.new()
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_input_motion_button_CurrentlyPressedTouchButtonSingleton_instance
    end
    

    def initialize()
        jfields_org_allbinary_input_motion_button_CurrentlyPressedTouchButtonSingleton
    end
    

    def size()
        return @list.size()
    end
    

    def removeAt(index)
        return @list.removeAt(index)
    end
    

    def remove(touchButtonInput)
        return @list.remove(touchButtonInput)
    end
    

    def get(index)
        return @list.objectArray[index]
    end
    

    def contains(touchButtonInput)
        return @list.contains(touchButtonInput)
    end
    

    def add(touchButtonInput)
        @list.add(touchButtonInput)
    end

    def self.instance()
        CurrentlyPressedTouchButtonSingleton.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_input_motion_button_CurrentlyPressedTouchButtonSingleton_instance) ? @@jfields_org_allbinary_input_motion_button_CurrentlyPressedTouchButtonSingleton_instance : nil
    end

    def self.instance=(value)
        CurrentlyPressedTouchButtonSingleton.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_input_motion_button_CurrentlyPressedTouchButtonSingleton_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_input_motion_button_CurrentlyPressedTouchButtonSingleton_instance = CurrentlyPressedTouchButtonSingleton.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            CurrentlyPressedTouchButtonSingleton.java_static_fields
            return CurrentlyPressedTouchButtonSingleton.const_get(name, false) if CurrentlyPressedTouchButtonSingleton.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
autoload :TouchButtonInput, "org/allbinary/input/motion/button/TouchButtonInput" unless const_defined?(:TouchButtonInput, false)

begin
    CurrentlyPressedTouchButtonSingleton.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

