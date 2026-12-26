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
# package org.allbinary.business.init

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Business; module Init

class InitInfo2
    attr_accessor :directory

    def jfields_org_allbinary_business_init_InitInfo2
        @directory = ::Org::Allbinary::Logic::Io::FilePackage::Directory::Directory.getInstance()
    end

    def initialize
        jfields_org_allbinary_business_init_InitInfo2
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_business_init_InitInfo2_instance
    end
    

    def isTestHtmlPathValid(value)
        return @directory.create(value)
    end
    

    def isMainPathValid(value)
        return @directory.create(value)
    end

    def self.instance()
        InitInfo2.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_business_init_InitInfo2_instance) ? @@jfields_org_allbinary_business_init_InitInfo2_instance : nil
    end

    def self.instance=(value)
        InitInfo2.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_business_init_InitInfo2_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_business_init_InitInfo2_instance = InitInfo2.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            InitInfo2.java_static_fields
            return InitInfo2.const_get(name, false) if InitInfo2.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Logic; module Io; module FilePackage; module Directory; autoload :Directory, "org/allbinary/logic/io/file/directory/Directory" unless const_defined?(:Directory, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Logic; module Io; module Path; autoload :AbPath, "org/allbinary/logic/io/path/AbPath" unless const_defined?(:AbPath, false); end; end; end; end; end

begin
    InitInfo2.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

