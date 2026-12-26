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

class VectorMirrorGenerator
    attr_accessor :logUtil, :vectorAnimationUtil

    def jfields_org_allbinary_animation_VectorMirrorGenerator
        @logUtil = ::Org::Allbinary::Logic::Communication::Log::LogUtil.getInstance()
        @vectorAnimationUtil = VectorAnimationUtil.getInstance()
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_animation_VectorMirrorGenerator_instance
    end
    

    def initialize()
        jfields_org_allbinary_animation_VectorMirrorGenerator
    end
    

    def getInstance_j2_1(points, width)
        begin
            pointFactory = ::Org::Allbinary::Graphics::PointFactory.getInstance()
            pointBasicArrayList = nil
            nextPoints = nil
            size2 = 0
            size = points.length
            pointsBasicArrayList = ::Org::Allbinary::Util::BasicArrayListS.new(size)
            frame = 0
            while frame < size
                nextPoints = points[frame]
                size2 = nextPoints.length
                pointBasicArrayList = ::Org::Allbinary::Util::BasicArrayListS.new(size2)
                index = 0
                while index < size2
                    pointBasicArrayList.add(pointFactory.createXY(nextPoints[index][0], nextPoints[index][1]))
                    index += 1
                end
                pointsBasicArrayList.add(pointBasicArrayList)
                frame += 1
            end
            index = 0
            while index < points.length
                pointsBasicArrayList.add(self.getInstance(pointsBasicArrayList.objectArray[index], width))
                index += 1
            end
            newPoints = @vectorAnimationUtil.toAnimationArrayFromListOfPointList(pointsBasicArrayList)
            return newPoints
        rescue StandardError => e
            commonStrings = ::Org::Allbinary::StringPackage::CommonStrings.getInstance()
            @logUtil.put(commonStrings.EXCEPTION, self, commonStrings.GET_INSTANCE, e)
            return ::Org::Allbinary::Logic::NullUtil.getInstance().NULL_INT_ARRAY_ARRAY_ARRAY
        end
    end
    

    # throws Exception
    def getInstance_j2_2(pointBasicArrayList, width)
        graphicsPipe = ::Org::Allbinary::Graphics::Pipeline::BasicGraphicsPipeline.new(pointBasicArrayList)
        graphicsPipe.createMatrix()
        graphicsPipe.mirror(width)
        return graphicsPipe.getMatrix()
    end
    java_overload_classes(:getInstance_j2_2) { [::Org::Allbinary::Util::BasicArrayList, nil] }

    def getInstance(*java_overload_args)
        return getInstance_j2(*java_overload_args) if java_overload_args.length == 2
        raise ArgumentError, "No method getInstance takes #{java_overload_args.length} arguments"
    end

    def getInstance_j2(*java_overload_args)
        return getInstance_j2_1(*java_overload_args) if true && (java_overload_args[0].nil? || (java_overload_args[0].is_a?(::Array) && (java_overload_args[0].empty? || (java_overload_args[0][0].nil? || java_overload_args[0][0].is_a?(::Array))))) && java_overload_args[1].is_a?(::Integer)
        return getInstance_j2_2(*java_overload_args)
    end

    def self.instance()
        VectorMirrorGenerator.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_animation_VectorMirrorGenerator_instance) ? @@jfields_org_allbinary_animation_VectorMirrorGenerator_instance : nil
    end

    def self.instance=(value)
        VectorMirrorGenerator.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_animation_VectorMirrorGenerator_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_animation_VectorMirrorGenerator_instance = VectorMirrorGenerator.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            VectorMirrorGenerator.java_static_fields
            return VectorMirrorGenerator.const_get(name, false) if VectorMirrorGenerator.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Graphics; autoload :PointFactory, "org/allbinary/graphics/PointFactory" unless const_defined?(:PointFactory, false); end; end; end
module ::Org; module Allbinary; module Graphics; module Pipeline; autoload :BasicGraphicsPipeline, "org/allbinary/graphics/pipeline/BasicGraphicsPipeline" unless const_defined?(:BasicGraphicsPipeline, false); end; end; end; end
module ::Org; module Allbinary; module Logic; autoload :NullUtil, "org/allbinary/logic/NullUtil" unless const_defined?(:NullUtil, false); end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListS, "org/allbinary/util/BasicArrayListS" unless const_defined?(:BasicArrayListS, false); end; end; end
autoload :VectorAnimationUtil, "org/allbinary/animation/VectorAnimationUtil" unless const_defined?(:VectorAnimationUtil, false)

begin
    VectorMirrorGenerator.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end

