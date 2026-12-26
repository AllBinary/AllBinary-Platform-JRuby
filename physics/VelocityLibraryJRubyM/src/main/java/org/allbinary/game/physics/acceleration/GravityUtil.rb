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
# package org.allbinary.game.physics.acceleration

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Physics; module Acceleration

class GravityUtil
    attr_accessor :GAME_GRAVITY_VELOCITY, :MAX_GAME_VELOCITY

    def jfields_org_allbinary_game_physics_acceleration_GravityUtil
        @GAME_GRAVITY_VELOCITY = 1800
        @MAX_GAME_VELOCITY = 18000
    end

    def initialize
        jfields_org_allbinary_game_physics_acceleration_GravityUtil
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_game_physics_acceleration_GravityUtil_instance
    end
    

    def process(velocityProperties, customGravity)
        velocityProperties.getVelocityYBasicDecimalP().addint(customGravity)
    end

    def self.instance()
        GravityUtil.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_game_physics_acceleration_GravityUtil_instance) ? @@jfields_org_allbinary_game_physics_acceleration_GravityUtil_instance : nil
    end

    def self.instance=(value)
        GravityUtil.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_game_physics_acceleration_GravityUtil_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_game_physics_acceleration_GravityUtil_instance = GravityUtil.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            GravityUtil.java_static_fields
            return GravityUtil.const_get(name, false) if GravityUtil.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Game; module Physics; module Velocity; autoload :BasicVelocityProperties, "org/allbinary/game/physics/velocity/BasicVelocityProperties" unless const_defined?(:BasicVelocityProperties, false); end; end; end; end; end

begin
    GravityUtil.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

