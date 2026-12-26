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
# package org.allbinary.input.automation.module.generic.configuration.profile

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaClass"
require "java/lang/JavaArithmetic"
require "org/allbinary/input/automation/module/generic/configuration/profile/GenericProfileDataWorkerType"

module ::Org; module Allbinary; module Input; module Automation; module ModulePackage; module Generic; module Configuration; module Profile

class SavedCaptureGenericProfileDataWorkerType < GenericProfileDataWorkerType
    attr_accessor :path, :lastFrame

    def jfields_org_allbinary_input_automation_module_generic_configuration_profile_SavedCaptureGenericProfileDataWorkerType
        @path = nil unless instance_variable_defined?(:@path)
        @lastFrame = 0 unless instance_variable_defined?(:@lastFrame)
    end
    

    def initialize(name, path, lastFrame)
        super(name)
        jfields_org_allbinary_input_automation_module_generic_configuration_profile_SavedCaptureGenericProfileDataWorkerType
        self.setPath(path)
        self.setLastFrame(lastFrame)
    end
    

    def getPath()
        return @path
    end
    java_overload :getPath, 0
    

    def setPath(path)
        @path = path
    end
    java_overload :setPath, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    def getLastFrame()
        return @lastFrame
    end
    java_overload :getLastFrame, 0
    

    def setLastFrame(lastFrame)
        @lastFrame = lastFrame
    end
    java_overload :setLastFrame, 1, -> { [nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            const_set(:SAVED_CAPTURE, SavedCaptureGenericProfileDataWorkerType.new("Saved " + (::Org::Allbinary::Input::Media::Image::InputImageType::CAPTURE.getName()).java_text, "c:\\share\\captures\\2\\", 100))
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:SAVED_CAPTURE].include?(name)
            SavedCaptureGenericProfileDataWorkerType.java_static_fields
            return SavedCaptureGenericProfileDataWorkerType.const_get(name, false) if SavedCaptureGenericProfileDataWorkerType.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Input; module Media; module Image; autoload :InputImageType, "org/allbinary/input/media/image/InputImageType" unless const_defined?(:InputImageType, false); end; end; end; end; end

begin
    SavedCaptureGenericProfileDataWorkerType.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end; end; end; end

