# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary

class DisposalUtil
    

    def self.getInstance()
        return @@jfields_org_allbinary_DisposalUtil_instance
    end
    

    def disposeImage(image)
    end
    

    def disposeResource(resource)
        if !(resource.isDisposed())
            resource.dispose()
        end
    end

    def self.instance()
        DisposalUtil.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_DisposalUtil_instance) ? @@jfields_org_allbinary_DisposalUtil_instance : nil
    end

    def self.instance=(value)
        DisposalUtil.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_DisposalUtil_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_DisposalUtil_instance = DisposalUtil.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            DisposalUtil.java_static_fields
            return DisposalUtil.const_get(name, false) if DisposalUtil.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Lcdui; autoload :Image, "javax/microedition/lcdui/Image" unless const_defined?(:Image, false); end; end; end
module ::Org; module Eclipse; module Swt; module Graphics; autoload :Resource, "org/eclipse/swt/graphics/Resource" unless const_defined?(:Resource, false); end; end; end; end

begin
    DisposalUtil.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end

