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
# package org.allbinary.animation

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Animation

class VectorAnimationUtil
    

    def self.getInstance()
        return @@jfields_org_allbinary_animation_VectorAnimationUtil_instance
    end
    

    def initialize()
    end
    

    def toAnimationArrayFromListOfPointListWithPointsPerFrame(vector, pointsPerFrame)
        size = vector.size()
        points = Array.new(size) { Array.new(pointsPerFrame) { Array.new(2, 0) } }
        nextBasicArrayList = nil
        framePoints = nil
        index = 0
        while index < size
            nextBasicArrayList = vector.objectArray[index]
            framePoints = self.toFrameArrayFromPointBasicArrayList(nextBasicArrayList)
            pointIndex = 0
            while pointIndex < framePoints.length
                points[index][pointIndex][0] = framePoints[pointIndex][0]
                points[index][pointIndex][1] = framePoints[pointIndex][1]
                pointIndex += 1
            end
            index += 1
        end
        return points
    end
    

    def toAnimationArrayFromListOfPointList(vector)
        size = vector.size()
        points = Array.new(size) { Array.new(0) { Array.new(0, 0) } }
        nextBasicArrayList = nil
        framePoints = nil
        index = 0
        while index < size
            nextBasicArrayList = vector.objectArray[index]
            framePoints = self.toFrameArrayFromPointBasicArrayList(nextBasicArrayList)
            points[index] = Array.new(framePoints.length) { Array.new(2, 0) }
            pointIndex = 0
            while pointIndex < framePoints.length
                points[index][pointIndex][0] = framePoints[pointIndex][0]
                points[index][pointIndex][1] = framePoints[pointIndex][1]
                pointIndex += 1
            end
            index += 1
        end
        return points
    end
    

    def toFrameArrayFromPointBasicArrayList(list)
        points = Array.new(list.size()) { Array.new(2, 0) }
        size = list.size()
        index = 0
        while index < size
            nextPoint = list.objectArray[index]
            points[index][0] = nextPoint.getX()
            points[index][1] = nextPoint.getY()
            index += 1
        end
        return points
    end

    def self.instance()
        VectorAnimationUtil.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_animation_VectorAnimationUtil_instance) ? @@jfields_org_allbinary_animation_VectorAnimationUtil_instance : nil
    end

    def self.instance=(value)
        VectorAnimationUtil.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_animation_VectorAnimationUtil_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_animation_VectorAnimationUtil_instance = VectorAnimationUtil.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            VectorAnimationUtil.java_static_fields
            return VectorAnimationUtil.const_get(name, false) if VectorAnimationUtil.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Graphics; autoload :GPoint, "org/allbinary/graphics/GPoint" unless const_defined?(:GPoint, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end

begin
    VectorAnimationUtil.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end

