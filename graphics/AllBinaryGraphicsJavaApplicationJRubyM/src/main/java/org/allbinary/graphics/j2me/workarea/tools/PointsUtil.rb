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
# package org.allbinary.graphics.j2me.workarea.tools

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Graphics; module J2me; module Workarea; module Tools

class PointsUtil
    

    def self.getInstance()
        return @@jfields_org_allbinary_graphics_j2me_workarea_tools_PointsUtil_instance
    end
    

    # throws Exception
    def doTransforms(pointVector, angle, fulcrumPoint)
        return ::Org::Allbinary::Animation::VectorRotationGenerator.getInstance().getListAtAngle(fulcrumPoint.getX(), fulcrumPoint.getY(), pointVector, ::Org::Allbinary::MathPackage::AngleFactory.getInstance().getAt(angle.to_i))
    end

    def self.instance()
        PointsUtil.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_graphics_j2me_workarea_tools_PointsUtil_instance) ? @@jfields_org_allbinary_graphics_j2me_workarea_tools_PointsUtil_instance : nil
    end

    def self.instance=(value)
        PointsUtil.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_graphics_j2me_workarea_tools_PointsUtil_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_graphics_j2me_workarea_tools_PointsUtil_instance = PointsUtil.new()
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

module ::Org; module Allbinary; module Animation; autoload :VectorRotationGenerator, "org/allbinary/animation/VectorRotationGenerator" unless const_defined?(:VectorRotationGenerator, false); end; end; end
module ::Org; module Allbinary; module Graphics; autoload :GPoint, "org/allbinary/graphics/GPoint" unless const_defined?(:GPoint, false); end; end; end
module ::Org; module Allbinary; module MathPackage; autoload :AngleFactory, "org/allbinary/math/AngleFactory" unless const_defined?(:AngleFactory, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end

begin
    PointsUtil.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end; end

