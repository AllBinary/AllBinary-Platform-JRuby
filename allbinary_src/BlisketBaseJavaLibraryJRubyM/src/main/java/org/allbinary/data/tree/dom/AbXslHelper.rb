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
# package org.allbinary.data.tree.dom

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
# require "javax/xml/transform/stream/StreamResult"
# require "javax/xml/transform/stream/StreamSource"

module ::Org; module Allbinary; module DataPackage; module Tree; module Dom

class AbXslHelper
    

    def self.getInstance()
        return @@jfields_org_allbinary_data_tree_dom_AbXslHelper_instance
    end
    

    # throws Exception
    def translate_j2_1(xslFile, xmlFile)
        return self.translate(xslFile.getAbsolutePath(), xmlFile.getAbsolutePath())
    end
    java_overload_classes(:translate_j2_1) { [::Org::Allbinary::Logic::Io::FilePackage::AbFile, ::Org::Allbinary::Logic::Io::FilePackage::AbFile] }
    

    # throws Exception
    def translate_j2_2(xslPath, xmlPath)
        return self.translate(xslPath.getPath(), xmlPath.getPath())
    end
    java_overload_classes(:translate_j2_2) { [::Org::Allbinary::Logic::Io::Path::AbPath, ::Org::Allbinary::Logic::Io::Path::AbPath] }
    

    # throws Exception
    def translate_j2_3(xsltFilePath, xmlFilePath)
        begin
            outputStream = ::JavaRuntime::Io::ByteArrayOutputStream.new()
            return XslHelper.getInstance().translate(StreamSource.new(xsltFilePath), StreamSource.new(xmlFilePath), StreamResult.new(outputStream)).to_s
        rescue StandardError => e
            raise e
        end
    end

    def translate(*java_overload_args)
        return translate_j2(*java_overload_args) if java_overload_args.length == 2
        raise ArgumentError, "No method translate takes #{java_overload_args.length} arguments"
    end

    def translate_j2(*java_overload_args)
        java_m = 0
        java_n = 0
        (java_n += 1; java_m = 1) if true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Logic::Io::FilePackage::AbFile)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Logic::Io::FilePackage::AbFile))
        (java_n += 1; java_m = 2) if true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Logic::Io::Path::AbPath)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Logic::Io::Path::AbPath))
        (java_n += 1; java_m = 3) if true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::String))
        if java_n > 1
            java_m = JavaOverloadPick.cached((::Module === self ? self : self.class), :translate_j2, java_overload_args) do
                java_p = nil
                java_p = JavaOverloadPick.better(java_p, 1, [::Org::Allbinary::Logic::Io::FilePackage::AbFile, ::Org::Allbinary::Logic::Io::FilePackage::AbFile]) if true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Logic::Io::FilePackage::AbFile)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Logic::Io::FilePackage::AbFile))
                java_p = JavaOverloadPick.better(java_p, 2, [::Org::Allbinary::Logic::Io::Path::AbPath, ::Org::Allbinary::Logic::Io::Path::AbPath]) if true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Logic::Io::Path::AbPath)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Logic::Io::Path::AbPath))
                java_p = JavaOverloadPick.better(java_p, 3, [nil, nil]) if true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::String))
                java_p[0]
            end
        end
        return translate_j2_1(*java_overload_args) if java_m == 1
        return translate_j2_2(*java_overload_args) if java_m == 2
        return translate_j2_3(*java_overload_args) if java_m == 3
        return translate_j2_3(*java_overload_args)
    end

    def self.instance()
        AbXslHelper.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_data_tree_dom_AbXslHelper_instance) ? @@jfields_org_allbinary_data_tree_dom_AbXslHelper_instance : nil
    end

    def self.instance=(value)
        AbXslHelper.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_data_tree_dom_AbXslHelper_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_data_tree_dom_AbXslHelper_instance = AbXslHelper.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            AbXslHelper.java_static_fields
            return AbXslHelper.const_get(name, false) if AbXslHelper.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::JavaRuntime; module Io; autoload :ByteArrayOutputStream, "java/io/ByteArrayOutputStream" unless const_defined?(:ByteArrayOutputStream, false); end; end
module ::Org; module Allbinary; module Logic; module Io; module FilePackage; autoload :AbFile, "org/allbinary/logic/io/file/AbFile" unless const_defined?(:AbFile, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module Io; module Path; autoload :AbPath, "org/allbinary/logic/io/path/AbPath" unless const_defined?(:AbPath, false); end; end; end; end; end
autoload :XslHelper, "org/allbinary/data/tree/dom/XslHelper" unless const_defined?(:XslHelper, false)

begin
    AbXslHelper.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

