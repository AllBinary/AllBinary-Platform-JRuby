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
# package org.allbinary.physics.movement

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/physics/movement/BasicConstantVelocityMovement"

module ::Org; module Allbinary; module Physics; module Movement

class CustomGravityConstantVelocityMovement < BasicConstantVelocityMovement
    attr_accessor :customGravity, :gravityUtil

    def jfields_org_allbinary_physics_movement_CustomGravityConstantVelocityMovement
        @customGravity = 0 unless instance_variable_defined?(:@customGravity)
        @gravityUtil = ::Org::Allbinary::Game::Physics::Acceleration::GravityUtil.getInstance()
    end
    

    def initialize(speedBasicDecimal, customGravity)
        super(speedBasicDecimal, ::Org::Allbinary::Game::Physics::Velocity::VelocityProperties.new(((speedBasicDecimal.getUnscaled()).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i }), ((speedBasicDecimal.getUnscaled()).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i })))
        jfields_org_allbinary_physics_movement_CustomGravityConstantVelocityMovement
        @customGravity = customGravity
    end
    

    # throws Exception
    def process(layer)
        CustomGravityConstantVelocityMovement.superclass.java_super_method(:process, 1).bind(self).call(layer)
        @gravityUtil.process(self.getVelocityProperties(), @customGravity)
        velocityProperties = self.getVelocityProperties()
        velocityProperties.limitMaxYForwardVelocity()
    end
    java_overload :process, 1, -> { [::Org::Allbinary::Game::Layer::AllBinaryGameLayer] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Layer::AllBinaryGameLayer)) end
end

module ::Org; module Allbinary; module Game; module Layer; autoload :AllBinaryGameLayer, "org/allbinary/game/layer/AllBinaryGameLayer" unless const_defined?(:AllBinaryGameLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Physics; module Acceleration; autoload :GravityUtil, "org/allbinary/game/physics/acceleration/GravityUtil" unless const_defined?(:GravityUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Physics; module Velocity; autoload :VelocityProperties, "org/allbinary/game/physics/velocity/VelocityProperties" unless const_defined?(:VelocityProperties, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module MathPackage; autoload :BasicDecimal, "org/allbinary/logic/math/BasicDecimal" unless const_defined?(:BasicDecimal, false); end; end; end; end

end; end; end; end

