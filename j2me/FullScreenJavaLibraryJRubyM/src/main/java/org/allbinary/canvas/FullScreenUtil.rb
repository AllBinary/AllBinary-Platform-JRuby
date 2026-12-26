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
# package org.allbinary.canvas

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Canvas

class FullScreenUtil
    

    def self.getInstance()
        return @@jfields_org_allbinary_canvas_FullScreenUtil_instance
    end
    

    # throws Exception
    def initOnRun(fullScreenInterface, commandListener)
        (fullScreenInterface).waitOnNotify(0)
        if commandListener != nil
            self.init(fullScreenInterface)
        end
    end
    

    def init(fullScreenInterface)
        mainFeatureFactory = ::Org::Allbinary::Game::Configuration::Feature::MainFeatureFactory.getInstance()
        features = ::Org::Allbinary::Game::Configuration::Feature::Features.getInstance()
        if features.isFeature(mainFeatureFactory.FULL_SCREEN)
            fullScreenInterface.setFullScreenMode(true)
        else
            fullScreenInterface.setFullScreenMode(false)
        end
    end
    

    def isScreenChange(isFullScreen)
        mainFeatureFactory = ::Org::Allbinary::Game::Configuration::Feature::MainFeatureFactory.getInstance()
        features = ::Org::Allbinary::Game::Configuration::Feature::Features.getInstance()
        if features.isFeature(mainFeatureFactory.FULL_SCREEN) != isFullScreen
            return true
        end
        return false
    end
    

    def isScreenChangeCanvas(fullScreenInterface)
        return self.isScreenChange(fullScreenInterface.isFullScreenMode())
    end

    def self.instance()
        FullScreenUtil.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_canvas_FullScreenUtil_instance) ? @@jfields_org_allbinary_canvas_FullScreenUtil_instance : nil
    end

    def self.instance=(value)
        FullScreenUtil.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_canvas_FullScreenUtil_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_canvas_FullScreenUtil_instance = FullScreenUtil.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            FullScreenUtil.java_static_fields
            return FullScreenUtil.const_get(name, false) if FullScreenUtil.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Lcdui; autoload :Canvas, "javax/microedition/lcdui/Canvas" unless const_defined?(:Canvas, false); end; end; end
module ::Org; module Allbinary; module Game; module Configuration; module Feature; autoload :Features, "org/allbinary/game/configuration/feature/Features" unless const_defined?(:Features, false); end; end; end; end; end
module ::Org; module Allbinary; module Game; module Configuration; module Feature; autoload :MainFeatureFactory, "org/allbinary/game/configuration/feature/MainFeatureFactory" unless const_defined?(:MainFeatureFactory, false); end; end; end; end; end
module ::Javax; module Microedition; module Lcdui; autoload :CommandListener, "javax/microedition/lcdui/CommandListener" unless const_defined?(:CommandListener, false); end; end; end
autoload :RunnableCanvas, "org/allbinary/canvas/RunnableCanvas" unless const_defined?(:RunnableCanvas, false)

begin
    FullScreenUtil.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end

