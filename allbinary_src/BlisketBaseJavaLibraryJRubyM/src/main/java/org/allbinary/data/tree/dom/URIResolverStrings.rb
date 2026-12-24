# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.data.tree.dom

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module DataPackage; module Tree; module Dom

class URIResolverStrings
    attr_accessor :IMPORT_URL, :ATTEMPT, :BASE, :NEW_PATH, :NOTE, :URL_GLOBAL, :REQUIRED_EXTENSION, :RESOLVE

    def jfields_org_allbinary_data_tree_dom_URIResolverStrings
        @IMPORT_URL = "/{import url}"
        @ATTEMPT = "attempt to use xsl:import: href="
        @BASE = "\nBase= "
        @NEW_PATH = "\nNew path= "
        @NOTE = "\nNote: "
        @URL_GLOBAL = " is a urlglobal"
        @REQUIRED_EXTENSION = "\nRequired Extension: "
        @RESOLVE = "resolve"
    end

    def initialize
        jfields_org_allbinary_data_tree_dom_URIResolverStrings
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_data_tree_dom_URIResolverStrings_instance
    end

    def self.instance()
        URIResolverStrings.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_data_tree_dom_URIResolverStrings_instance) ? @@jfields_org_allbinary_data_tree_dom_URIResolverStrings_instance : nil
    end

    def self.instance=(value)
        URIResolverStrings.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_data_tree_dom_URIResolverStrings_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_data_tree_dom_URIResolverStrings_instance = URIResolverStrings.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            URIResolverStrings.java_static_fields
            return URIResolverStrings.const_get(name, false) if URIResolverStrings.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    URIResolverStrings.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

