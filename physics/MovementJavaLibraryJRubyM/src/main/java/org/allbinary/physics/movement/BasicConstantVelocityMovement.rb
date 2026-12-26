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
require "org/allbinary/game/physics/velocity/VelocityInterfaceCompositeInterface"
require "org/allbinary/physics/movement/Movement"

module ::Org; module Allbinary; module Physics; module Movement

class BasicConstantVelocityMovement < Movement
    include ::Org::Allbinary::Game::Physics::Velocity::VelocityInterfaceCompositeInterface
    attr_accessor :velocityProperties, :speedBasicDecimal, :axisMathVectorUtil

    def jfields_org_allbinary_physics_movement_BasicConstantVelocityMovement
        @velocityProperties = nil unless instance_variable_defined?(:@velocityProperties)
        @speedBasicDecimal = ::Org::Allbinary::Logic::MathPackage::BasicDecimal::ZERO_BIGDECIMAL
        @axisMathVectorUtil = ::Org::Allbinary::Logic::MathPackage::Vector::AxisMathVectorUtil.getInstance()
    end
    

    def initialize(basicDecimal, velocityProperties)
        super()
        jfields_org_allbinary_physics_movement_BasicConstantVelocityMovement
        self.setSpeedBasicDecimal(basicDecimal)
        @velocityProperties = velocityProperties
    end
    

    def init(speedBasicDecimal, angle, otherAngle)
        @speedBasicDecimal = speedBasicDecimal
        angleFactory = ::Org::Allbinary::MathPackage::AngleFactory.getInstance()
        @velocityProperties.setVelocityWithBigDecimal(speedBasicDecimal, angleFactory.getAt(angle), angleFactory.getAt(otherAngle))
    end
    java_overload :init, 3, -> { [::Org::Allbinary::Logic::MathPackage::BasicDecimal, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Logic::MathPackage::BasicDecimal)) && java_overload_args[1].is_a?(::Integer) && java_overload_args[2].is_a?(::Integer) end
    

    def moveOutsideRadius(layer, radius, angle, otherAngle)
        scaleFactorValue = @speedBasicDecimal.getScaledFactorValue()
        xVector = ((((@axisMathVectorUtil.calculateX(radius, angle)).java_div(scaleFactorValue))).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i })
        yVector = ((((@axisMathVectorUtil.calculateY(radius, angle)).java_div(scaleFactorValue))).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i })
        zVector = ((((@axisMathVectorUtil.calculateZ(radius, otherAngle)).java_div(scaleFactorValue))).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i })
        layer.moveDXYZ(xVector, yVector, zVector)
    end
    java_overload :moveOutsideRadius, 4, -> { [::Org::Allbinary::Layer::AllBinaryLayer, nil, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Layer::AllBinaryLayer)) && java_overload_args[1].is_a?(::Integer) && java_overload_args[2].is_a?(::Integer) && java_overload_args[3].is_a?(::Integer) end
    

    # throws Exception
    def process(layer)
        layer.moveDXYZ(@velocityProperties.getVelocityXBasicDecimalP().getScaled(), @velocityProperties.getVelocityYBasicDecimalP().getScaled(), @velocityProperties.getVelocityZBasicDecimalP().getScaled())
    end
    java_overload :process, 1, -> { [::Org::Allbinary::Game::Layer::AllBinaryGameLayer] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Layer::AllBinaryGameLayer)) end
    

    def toString()
        return @velocityProperties.to_s
    end
    java_overload :toString, 0
    alias_method :to_s, :toString
    

    def stop()
        @velocityProperties.zero()
    end
    java_overload :stop, 0
    

    def getVelocityProperties()
        return @velocityProperties
    end
    java_overload :getVelocityProperties, 0
    

    def setVelocityProperties(velocityProperties)
        @velocityProperties = velocityProperties
    end
    java_overload :setVelocityProperties, 1, -> { [::Org::Allbinary::Game::Physics::Velocity::BasicVelocityProperties] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Physics::Velocity::BasicVelocityProperties)) end
    

    def setSpeedBasicDecimal(speedBasicDecimal)
        @speedBasicDecimal = speedBasicDecimal
    end
    java_overload :setSpeedBasicDecimal, 1, -> { [::Org::Allbinary::Logic::MathPackage::BasicDecimal] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Logic::MathPackage::BasicDecimal)) end
    

    def getSpeedBasicDecimal()
        return @speedBasicDecimal
    end
    java_overload :getSpeedBasicDecimal, 0
end

module ::Org; module Allbinary; module Game; module Layer; autoload :AllBinaryGameLayer, "org/allbinary/game/layer/AllBinaryGameLayer" unless const_defined?(:AllBinaryGameLayer, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Physics; module Velocity; autoload :BasicVelocityProperties, "org/allbinary/game/physics/velocity/BasicVelocityProperties" unless const_defined?(:BasicVelocityProperties, false); end; end; end; end; end
module ::Org; module Allbinary; module Layer; autoload :AllBinaryLayer, "org/allbinary/layer/AllBinaryLayer" unless const_defined?(:AllBinaryLayer, false); end; end; end
module ::Org; module Allbinary; module Logic; module MathPackage; autoload :BasicDecimal, "org/allbinary/logic/math/BasicDecimal" unless const_defined?(:BasicDecimal, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module MathPackage; module Vector; autoload :AxisMathVectorUtil, "org/allbinary/logic/math/vector/AxisMathVectorUtil" unless const_defined?(:AxisMathVectorUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module MathPackage; autoload :AngleFactory, "org/allbinary/math/AngleFactory" unless const_defined?(:AngleFactory, false); end; end; end

end; end; end; end

