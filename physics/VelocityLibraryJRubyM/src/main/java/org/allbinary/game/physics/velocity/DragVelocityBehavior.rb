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
# package org.allbinary.game.physics.velocity

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/game/physics/velocity/VelocityBehaviorBase"

module ::Org; module Allbinary; module Game; module Physics; module Velocity

class DragVelocityBehavior < VelocityBehaviorBase
    

    def reduce(velocityProperties, nominator, denominator)
        if velocityProperties.getVelocityXBasicDecimalP().getUnscaled() != 0
            basicDecimal = velocityProperties.getVelocityXBasicDecimalP()
            basicDecimal.multiplyint(nominator)
            basicDecimal.divideint(denominator)
        end
        if velocityProperties.getVelocityYBasicDecimalP().getUnscaled() != 0
            basicDecimal = velocityProperties.getVelocityYBasicDecimalP()
            basicDecimal.multiplyint(nominator)
            basicDecimal.divideint(denominator)
        end
    end
    java_overload :reduce, 3, -> { [BasicVelocityProperties, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(BasicVelocityProperties)) && java_overload_args[1].is_a?(::Integer) && java_overload_args[2].is_a?(::Integer) end
    

    def reduceX(velocityProperties, nominator, denominator)
        basicDecimal = velocityProperties.getVelocityXBasicDecimalP()
        if basicDecimal.getUnscaled() != 0
            basicDecimal.multiplyint(nominator)
            basicDecimal.divideint(denominator)
        end
    end
    java_overload :reduceX, 3, -> { [BasicVelocityProperties, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(BasicVelocityProperties)) && java_overload_args[1].is_a?(::Integer) && java_overload_args[2].is_a?(::Integer) end
    

    def reduceY(velocityProperties, nominator, denominator)
        if velocityProperties.getVelocityYBasicDecimalP().getUnscaled() != 0
            basicDecimal = velocityProperties.getVelocityYBasicDecimalP()
            basicDecimal.multiplyint(nominator)
            basicDecimal.divideint(denominator)
        end
    end
    java_overload :reduceY, 3, -> { [BasicVelocityProperties, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(BasicVelocityProperties)) && java_overload_args[1].is_a?(::Integer) && java_overload_args[2].is_a?(::Integer) end

    def self.instance()
        DragVelocityBehavior.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_game_physics_velocity_DragVelocityBehavior_instance) ? @@jfields_org_allbinary_game_physics_velocity_DragVelocityBehavior_instance : nil
    end

    def self.instance=(value)
        DragVelocityBehavior.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_game_physics_velocity_DragVelocityBehavior_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_game_physics_velocity_DragVelocityBehavior_instance = DragVelocityBehavior.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            DragVelocityBehavior.java_static_fields
            return DragVelocityBehavior.const_get(name, false) if DragVelocityBehavior.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Logic; module MathPackage; autoload :BasicDecimal, "org/allbinary/logic/math/BasicDecimal" unless const_defined?(:BasicDecimal, false); end; end; end; end
autoload :BasicVelocityProperties, "org/allbinary/game/physics/velocity/BasicVelocityProperties" unless const_defined?(:BasicVelocityProperties, false)

begin
    DragVelocityBehavior.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

