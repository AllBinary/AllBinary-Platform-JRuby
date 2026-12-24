# 
# AllBinary Open License Version 1 
# Copyright (c) 2007 AllBinary 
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
# package org.allbinary.game.input.resource

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/input/motion/button/TouchButtonResource"

module ::Org; module Allbinary; module Game; module Input; module Resource

class TouchButtonDowngradeResource < ::Org::Allbinary::Input::Motion::Button::TouchButtonResource
    

    def self.getInstance()
        return @@jfields_org_allbinary_game_input_resource_TouchButtonDowngradeResource_instance
    end
    

    def initialize()
        super("/touch_button_downgrade_64_by_64.png", "/touch_button_downgrade_hint_64_by_64.png")
    end

    def self.instance()
        TouchButtonDowngradeResource.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_game_input_resource_TouchButtonDowngradeResource_instance) ? @@jfields_org_allbinary_game_input_resource_TouchButtonDowngradeResource_instance : nil
    end

    def self.instance=(value)
        TouchButtonDowngradeResource.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_game_input_resource_TouchButtonDowngradeResource_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_game_input_resource_TouchButtonDowngradeResource_instance = TouchButtonDowngradeResource.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            TouchButtonDowngradeResource.java_static_fields
            return TouchButtonDowngradeResource.const_get(name, false) if TouchButtonDowngradeResource.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Input; module Motion; module Button; autoload :TouchButtonBlankResource, "org/allbinary/input/motion/button/TouchButtonBlankResource" unless const_defined?(:TouchButtonBlankResource, false); end; end; end; end; end

begin
    TouchButtonDowngradeResource.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

