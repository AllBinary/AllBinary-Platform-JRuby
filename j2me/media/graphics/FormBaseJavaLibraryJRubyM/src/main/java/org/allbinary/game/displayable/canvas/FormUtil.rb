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
# package org.allbinary.game.displayable.canvas

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Displayable; module Canvas

class FormUtil
    

    def self.getInstance()
        return @@jfields_org_allbinary_game_displayable_canvas_FormUtil_instance
    end
    

    def createFormRectangle()
        displayInfo = ::Org::Allbinary::Graphics::Displayable::DisplayInfoSingleton.getInstance()
        pointFactory = ::Org::Allbinary::Graphics::PointFactory.getInstance()
        rectangle = ::Org::Allbinary::Graphics::Rectangle.new(pointFactory.createXY(30, 10), displayInfo.getLastWidth() - 30, displayInfo.getLastHeight() - 35)
        return rectangle
    end

    def self.instance()
        FormUtil.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_game_displayable_canvas_FormUtil_instance) ? @@jfields_org_allbinary_game_displayable_canvas_FormUtil_instance : nil
    end

    def self.instance=(value)
        FormUtil.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_game_displayable_canvas_FormUtil_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_game_displayable_canvas_FormUtil_instance = FormUtil.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            FormUtil.java_static_fields
            return FormUtil.const_get(name, false) if FormUtil.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Graphics; autoload :PointFactory, "org/allbinary/graphics/PointFactory" unless const_defined?(:PointFactory, false); end; end; end
module ::Org; module Allbinary; module Graphics; autoload :Rectangle, "org/allbinary/graphics/Rectangle" unless const_defined?(:Rectangle, false); end; end; end
module ::Org; module Allbinary; module Graphics; module Displayable; autoload :DisplayInfoSingleton, "org/allbinary/graphics/displayable/DisplayInfoSingleton" unless const_defined?(:DisplayInfoSingleton, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end

begin
    FormUtil.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

