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
# package org.allbinary.logic.visual.transform.info.viewObject

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Logic; module Visual; module Transform; module Info; module ViewObject

class TransformInfoObjectData
    attr_accessor :UNCRYPTED_EXTENSION, :ENCRYPTED_EXTENSION

    def jfields_org_allbinary_logic_visual_transform_info_viewObject_TransformInfoObjectData
        @UNCRYPTED_EXTENSION = "class"
        @ENCRYPTED_EXTENSION = "abw"
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_logic_visual_transform_info_viewObject_TransformInfoObjectData_instance
    end
    

    def initialize()
        jfields_org_allbinary_logic_visual_transform_info_viewObject_TransformInfoObjectData
    end

    def self.instance()
        TransformInfoObjectData.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_logic_visual_transform_info_viewObject_TransformInfoObjectData_instance) ? @@jfields_org_allbinary_logic_visual_transform_info_viewObject_TransformInfoObjectData_instance : nil
    end

    def self.instance=(value)
        TransformInfoObjectData.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_logic_visual_transform_info_viewObject_TransformInfoObjectData_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_logic_visual_transform_info_viewObject_TransformInfoObjectData_instance = TransformInfoObjectData.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            TransformInfoObjectData.java_static_fields
            return TransformInfoObjectData.const_get(name, false) if TransformInfoObjectData.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    TransformInfoObjectData.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end; end; end

