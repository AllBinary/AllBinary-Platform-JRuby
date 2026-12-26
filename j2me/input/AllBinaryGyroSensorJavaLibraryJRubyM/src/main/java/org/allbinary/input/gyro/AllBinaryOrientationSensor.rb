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
# package org.allbinary.input.gyro

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/input/AllBinarySensor"

module ::Org; module Allbinary; module Input; module Gyro

class AllBinaryOrientationSensor < ::Org::Allbinary::Input::AllBinarySensor
    attr_accessor :sensorDataFloatArray, :listener

    def jfields_org_allbinary_input_gyro_AllBinaryOrientationSensor
        @sensorDataFloatArray = ::Org::Allbinary::Logic::MathPackage::PrimitiveFloatUtil.getArrayInstance()
        @listener = ::Org::Allbinary::Game::Input::Motion::Action::NoCompleteMotionGestureInputEventListener.getInstance()
    end
    

    def setCompleteMotionGestureInputEventListener(completeMotionGestureInputEventListenerInterface)
        @listener = completeMotionGestureInputEventListenerInterface
    end
    java_overload :setCompleteMotionGestureInputEventListener, 1, -> { [::Org::Allbinary::Game::Input::CompleteMotionGestureInputEventListenerInterface] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Game::Input::CompleteMotionGestureInputEventListenerInterface)) end
    

    def initialize()
        super()
        jfields_org_allbinary_input_gyro_AllBinaryOrientationSensor
    end
    

    # throws Exception
    def getOrientation()
        raise StandardError.new(@commonStrings.NOT_IMPLEMENTED)
    end
    java_overload :getOrientation, 0

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            const_set(:NULL_ALLBINARY_ORIENTATION_SENSOR, AllBinaryOrientationSensor.new())
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:NULL_ALLBINARY_ORIENTATION_SENSOR].include?(name)
            AllBinaryOrientationSensor.java_static_fields
            return AllBinaryOrientationSensor.const_get(name, false) if AllBinaryOrientationSensor.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Game; module Input; autoload :CompleteMotionGestureInputEventListenerInterface, "org/allbinary/game/input/CompleteMotionGestureInputEventListenerInterface" unless const_defined?(:CompleteMotionGestureInputEventListenerInterface, false); end; end; end; end
module ::Org; module Allbinary; module Game; module Input; module Motion; module Action; autoload :NoCompleteMotionGestureInputEventListener, "org/allbinary/game/input/motion/action/NoCompleteMotionGestureInputEventListener" unless const_defined?(:NoCompleteMotionGestureInputEventListener, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Logic; module MathPackage; autoload :Orientation, "org/allbinary/logic/math/Orientation" unless const_defined?(:Orientation, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module MathPackage; autoload :PrimitiveFloatUtil, "org/allbinary/logic/math/PrimitiveFloatUtil" unless const_defined?(:PrimitiveFloatUtil, false); end; end; end; end

begin
    AllBinaryOrientationSensor.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

