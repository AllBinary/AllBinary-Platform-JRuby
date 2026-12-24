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
# package org.allbinary.vector

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Vector

class PointsUtil
    

    def self.getInstance()
        return @@jfields_org_allbinary_vector_PointsUtil_instance
    end
    

    def adjustXY(points, x, y)
        size = points.length
        newPoints = Array.new(size) { Array.new(0) { Array.new(0, 0) } }
        index = 0
        while index < size
            size2 = points[index].length
            newPoints[index] = Array.new(size2) { Array.new(2, 0) }
            index2 = 0
            while index2 < size2
                if points[index][index2][0] != 1000
                    newPoints[index][index2][0] = ((((points[index][index2][0] + x) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    newPoints[index][index2][1] = ((((points[index][index2][1] + y) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                else
                    newPoints[index][index2][0] = 1000
                    newPoints[index][index2][1] = 1000
                end
                index2 += 1
            end
            index += 1
        end
        return newPoints
    end
    

    def adjust_j2(points, both)
        return self.adjust(points, both, both)
    end
    

    def adjust_j3(points, x, y)
        newPoints = Array.new(points.length) { Array.new(2, 0) }
        index2 = 0
        while index2 < points.length
            if points[index2][0] != 1000
                newPoints[index2][0] = ((((points[index2][0] + x) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                newPoints[index2][1] = ((((points[index2][1] + y) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            else
                newPoints[index2][0] = 1000
                newPoints[index2][1] = 1000
            end
            index2 += 1
        end
        return newPoints
    end

    def adjust(*java_overload_args)
        return adjust_j2(*java_overload_args) if java_overload_args.length == 2
        return adjust_j3(*java_overload_args) if java_overload_args.length == 3
        raise ArgumentError, "No method adjust takes #{java_overload_args.length} arguments"
    end

    def self.instance()
        PointsUtil.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_vector_PointsUtil_instance) ? @@jfields_org_allbinary_vector_PointsUtil_instance : nil
    end

    def self.instance=(value)
        PointsUtil.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_vector_PointsUtil_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_vector_PointsUtil_instance = PointsUtil.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            PointsUtil.java_static_fields
            return PointsUtil.const_get(name, false) if PointsUtil.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    PointsUtil.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end

