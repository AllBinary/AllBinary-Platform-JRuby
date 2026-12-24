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
# package org.allbinary.logic.visual.transform.info.objectConfig

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Logic; module Visual; module Transform; module Info; module ObjectConfig

class TransformInfoObjectConfigData
    attr_accessor :NAME, :VARKEY, :UNCRYPTED_EXTENSION, :ENCRYPTED_EXTENSION

    def jfields_org_allbinary_logic_visual_transform_info_objectConfig_TransformInfoObjectConfigData
        @NAME = "OBJECTCONFIG_NAME"
        @VARKEY = "$"
        @UNCRYPTED_EXTENSION = ::Org::Allbinary::Logic::Io::FilePackage::CommonDataFileStrings.getInstance().UNCRYPTED_EXTENSION
        @ENCRYPTED_EXTENSION = ::Org::Allbinary::Logic::Io::FilePackage::CommonDataFileStrings.getInstance().ENCRYPTED_EXTENSION
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_logic_visual_transform_info_objectConfig_TransformInfoObjectConfigData_instance
    end
    

    def initialize()
        jfields_org_allbinary_logic_visual_transform_info_objectConfig_TransformInfoObjectConfigData
    end

    def self.instance()
        TransformInfoObjectConfigData.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_logic_visual_transform_info_objectConfig_TransformInfoObjectConfigData_instance) ? @@jfields_org_allbinary_logic_visual_transform_info_objectConfig_TransformInfoObjectConfigData_instance : nil
    end

    def self.instance=(value)
        TransformInfoObjectConfigData.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_logic_visual_transform_info_objectConfig_TransformInfoObjectConfigData_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_logic_visual_transform_info_objectConfig_TransformInfoObjectConfigData_instance = TransformInfoObjectConfigData.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            TransformInfoObjectConfigData.java_static_fields
            return TransformInfoObjectConfigData.const_get(name, false) if TransformInfoObjectConfigData.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Logic; module Io; module FilePackage; autoload :CommonDataFileStrings, "org/allbinary/logic/io/file/CommonDataFileStrings" unless const_defined?(:CommonDataFileStrings, false); end; end; end; end; end

begin
    TransformInfoObjectConfigData.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end; end; end

