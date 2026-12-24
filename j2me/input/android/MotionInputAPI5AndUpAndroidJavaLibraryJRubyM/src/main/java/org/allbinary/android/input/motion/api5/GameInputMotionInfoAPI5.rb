#
# AllBinary Open License Version 1
# Copyright (c) 2009 AllBinary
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
# package org.allbinary.android.input.motion.api5

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/android/input/motion/GameInputMotionInfo"

module ::Org; module Allbinary; module Android; module Input; module Motion; module Api5

class GameInputMotionInfoAPI5 < ::Org::Allbinary::Android::Input::Motion::GameInputMotionInfo
    

    def self.getInstance()
        return @@jfields_org_allbinary_android_input_motion_api5_GameInputMotionInfoAPI5_instance
    end
    

    def initialize()
        super(2147483647, 10)
    end

    def self.instance()
        GameInputMotionInfoAPI5.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_android_input_motion_api5_GameInputMotionInfoAPI5_instance) ? @@jfields_org_allbinary_android_input_motion_api5_GameInputMotionInfoAPI5_instance : nil
    end

    def self.instance=(value)
        GameInputMotionInfoAPI5.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_android_input_motion_api5_GameInputMotionInfoAPI5_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_android_input_motion_api5_GameInputMotionInfoAPI5_instance = GameInputMotionInfoAPI5.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            GameInputMotionInfoAPI5.java_static_fields
            return GameInputMotionInfoAPI5.const_get(name, false) if GameInputMotionInfoAPI5.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    GameInputMotionInfoAPI5.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end; end

