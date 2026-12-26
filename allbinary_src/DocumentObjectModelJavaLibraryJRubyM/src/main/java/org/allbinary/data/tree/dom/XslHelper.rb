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
# package org.allbinary.data.tree.dom

require "java/lang/Object"
require "java/lang/JavaLambda"
require "java/lang/JavaOverload"
require "java/lang/JavaClass"
require "java/lang/JavaArithmetic"
# require "java/io/StringBufferInputStream"
# require "java/util/Objects"
# require "java/util/concurrent/Callable"
# require "java/util/function/Supplier"
# require "javax/xml/transform/Source"
# require "javax/xml/transform/Templates"
# require "javax/xml/transform/Transformer"
# require "javax/xml/transform/TransformerFactory"
# require "javax/xml/transform/TransformerFactoryConfigurationError"
# require "javax/xml/transform/URIResolver"
# require "javax/xml/transform/stream/StreamResult"
# require "javax/xml/transform/stream/StreamSource"

module ::Org; module Allbinary; module DataPackage; module Tree; module Dom

#import org.allbinary.data.tree.dom.document.DomDocumentHelper;
class XslHelper
    attr_accessor :processor
    class Processor
        attr_accessor :name, :factory

        def jfields_org_allbinary_data_tree_dom_XslHelper_Processor
            @name = nil unless instance_variable_defined?(:@name)
            @factory = nil unless instance_variable_defined?(:@factory)
        end
        

        def initialize(name, factory)
            jfields_org_allbinary_data_tree_dom_XslHelper_Processor
            @name = name
            @factory = factory
        end
        

        def self.named(name, factoryClass)
            return Processor.new(name, ::JavaRuntime::Lang::JavaLambda.new(lambda do ||
                Processor.loadFactory(factoryClass)
            end))
        end
        

        def self.loadFactory(factoryClass)
            return TransformerFactory.newInstance(factoryClass, ::JavaRuntime::Lang::JavaThread.currentThread().getContextClassLoader())
        end
        

        def self.newQuiXsltFactory()
            factoryClass = ::JavaRuntime::Lang::System.getProperty(QUIXSLT_FACTORY_PROPERTY, "").trim()
            if factoryClass.empty?
                raise TransformerFactoryConfigurationError.new("QuiXSLT requires a JAXP adapter on the classpath. Set " + (QUIXSLT_FACTORY_PROPERTY).java_text + " to its TransformerFactory class name.")
            end
            return Processor.loadFactory(factoryClass)
        end
        

        def newTransformerFactory()
            return @factory.get()
        end
        

        def toString()
            return @name
        end
        alias_method :to_s, :toString

        def self.java_static_fields
            return if @java_static_fields_started
            @java_static_fields_started = true
            const_set(:QUIXSLT_FACTORY_PROPERTY, "allbinary.xslt.quixslt.factory")
            begin
                const_set(:GAE, Processor.named("GAE", "org.apache.xalan.processor.TransformerFactoryImpl"))
                const_set(:JAXP, Processor.new("JAXP", ::JavaRuntime::Lang::JavaLambda.reference(TransformerFactory, :newInstance)))
                const_set(:JDK_XSLTC, Processor.named("JDK_XSLTC", "com.sun.org.apache.xalan.internal.xsltc.trax.TransformerFactoryImpl"))
                const_set(:SAXON, Processor.named("SAXON", "net.sf.saxon.TransformerFactoryImpl"))
                const_set(:XALAN, Processor.named("XALAN", "org.apache.xalan.xsltc.trax.TransformerFactoryImpl"))
                const_set(:QUIXSLT, Processor.new("QUIXSLT", ::JavaRuntime::Lang::JavaLambda.reference(Processor, :newQuiXsltFactory)))
            rescue StandardError
                @java_static_fields_started = false
                raise
            end
        end

        def self.const_missing(name)
            if [:QUIXSLT_FACTORY_PROPERTY, :GAE, :JAXP, :JDK_XSLTC, :SAXON, :XALAN, :QUIXSLT].include?(name)
                Processor.java_static_fields
                return Processor.const_get(name, false) if Processor.const_defined?(name, false)
                return nil
            end
            super
        end
    end
    # Caches a single stylesheet and recompiles it when the selected processor changes. 
    class TemplatesCache
        attr_accessor :resolver, :processor, :templates

        def jfields_org_allbinary_data_tree_dom_XslHelper_TemplatesCache
            @resolver = nil unless instance_variable_defined?(:@resolver)
            @processor = nil unless instance_variable_defined?(:@processor)
            @templates = nil unless instance_variable_defined?(:@templates)
        end
        

        def initialize(resolver)
            jfields_org_allbinary_data_tree_dom_XslHelper_TemplatesCache
            @resolver = resolver
        end
        

        # throws Exception
        def get(stylesheet)
            java_monitor.synchronize do
            selected = XslHelper.getInstance().getProcessor()
            if @templates == nil || @processor != selected
                factory = selected.newTransformerFactory()
                factory.setURIResolver(@resolver)
                @templates = factory.newTemplates(stylesheet.call())
                @processor = selected
            end
            return @templates
            end
        end
    end

    def jfields_org_allbinary_data_tree_dom_XslHelper
        @processor = Processor::JAXP
    end
    

    def getProcessor()
        return @processor
    end
    

    def setProcessor(processor)
        @processor = Objects.requireNonNull(processor)
    end
    

    def newTransformerFactory()
        return @processor.newTransformerFactory()
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_data_tree_dom_XslHelper_instance
    end
    

    def initialize()
        jfields_org_allbinary_data_tree_dom_XslHelper
    end
    

    # throws Exception
    def translate_j3_1(xsltStreamSource, xmlStreamSource, streamResult)
        begin
            transformerFactory = self.newTransformerFactory()
            transformer = transformerFactory.newTransformer(xsltStreamSource)
            transformer.transform(xmlStreamSource, streamResult)
            return streamResult.getOutputStream()
        rescue StandardError => e
            raise e
        end
    end
    java_overload_classes(:translate_j3_1) { [nil, nil, nil] }
    

    # throws Exception
    def translate_j4(resolver, xsltStreamSource, xmlStreamSource, streamResult)
        begin
            tFactory = self.newTransformerFactory()
            tFactory.setURIResolver(resolver)
            transformer = tFactory.newTransformer(xsltStreamSource)
            transformer.transform(xmlStreamSource, streamResult)
            return streamResult.getOutputStream()
        rescue StandardError => e
            raise e
        end
    end
    java_overload_classes(:translate_j4) { [nil, nil, nil, nil] }
    

    # throws Exception
    def translateTemplate(templates, xmlStreamSource)
        begin
            outputStream = ::JavaRuntime::Io::ByteArrayOutputStream.new()
            streamResult = StreamResult.new(outputStream)
            templates.newTransformer().transform(xmlStreamSource, streamResult)
            return streamResult.getOutputStream().to_s
        rescue StandardError => e
            raise e
        end
    end
    

    # throws Exception
    def translate_j2_1(xsltStreamSource, xmlDocument)
        begin
            outputStream = ::JavaRuntime::Io::ByteArrayOutputStream.new()
            return self.translate(xsltStreamSource, StreamSource.new(StringBufferInputStream.new(::Org::Allbinary::DataPackage::Tree::Dom::Document::XmlDocumentHelper.toString(xmlDocument))), StreamResult.new(outputStream)).to_s
        rescue StandardError => e
            raise e
        end
    end
    java_overload_classes(:translate_j2_1) { [nil, ::Org::W3c::Dom::Document] }
    

    # throws Exception
    def translate_j2_2(xsltStreamSource, xmlStreamSource)
        begin
            outputStream = ::JavaRuntime::Io::ByteArrayOutputStream.new()
            return self.translate(xsltStreamSource, xmlStreamSource, StreamResult.new(outputStream)).to_s
        rescue StandardError => e
            raise e
        end
    end
    java_overload_classes(:translate_j2_2) { [nil, nil] }
    

    # throws Exception
    def translate_j3_2(resolver, xsltStreamSource, xmlStreamSource)
        begin
            outputStream = ::JavaRuntime::Io::ByteArrayOutputStream.new()
            return self.translate(resolver, xsltStreamSource, xmlStreamSource, StreamResult.new(outputStream)).to_s
        rescue StandardError => e
            raise e
        end
    end
    java_overload_classes(:translate_j3_2) { [nil, nil, nil] }

    def translate(*java_overload_args)
        return translate_j3(*java_overload_args) if java_overload_args.length == 3
        return translate_j4(*java_overload_args) if java_overload_args.length == 4
        return translate_j2(*java_overload_args) if java_overload_args.length == 2
        raise ArgumentError, "No method translate takes #{java_overload_args.length} arguments"
    end

    def translate_j3(*java_overload_args)
        java_m = 0
        java_n = 0
        (java_n += 1; java_m = 1) if true && !(java_overload_args[0].is_a?(::Numeric) || java_overload_args[0] == true || java_overload_args[0] == false || java_overload_args[0].is_a?(::Array)) && !(java_overload_args[1].is_a?(::Numeric) || java_overload_args[1] == true || java_overload_args[1] == false || java_overload_args[1].is_a?(::Array)) && !(java_overload_args[2].is_a?(::Numeric) || java_overload_args[2] == true || java_overload_args[2] == false || java_overload_args[2].is_a?(::Array))
        (java_n += 1; java_m = 2) if true && !(java_overload_args[0].is_a?(::Numeric) || java_overload_args[0] == true || java_overload_args[0] == false || java_overload_args[0].is_a?(::Array)) && !(java_overload_args[1].is_a?(::Numeric) || java_overload_args[1] == true || java_overload_args[1] == false || java_overload_args[1].is_a?(::Array)) && !(java_overload_args[2].is_a?(::Numeric) || java_overload_args[2] == true || java_overload_args[2] == false || java_overload_args[2].is_a?(::Array))
        if java_n > 1
            java_m = JavaOverloadPick.cached((::Module === self ? self : self.class), :translate_j3, java_overload_args) do
                java_p = nil
                java_p = JavaOverloadPick.better(java_p, 1, [nil, nil, nil]) if true && !(java_overload_args[0].is_a?(::Numeric) || java_overload_args[0] == true || java_overload_args[0] == false || java_overload_args[0].is_a?(::Array)) && !(java_overload_args[1].is_a?(::Numeric) || java_overload_args[1] == true || java_overload_args[1] == false || java_overload_args[1].is_a?(::Array)) && !(java_overload_args[2].is_a?(::Numeric) || java_overload_args[2] == true || java_overload_args[2] == false || java_overload_args[2].is_a?(::Array))
                java_p = JavaOverloadPick.better(java_p, 2, [nil, nil, nil]) if true && !(java_overload_args[0].is_a?(::Numeric) || java_overload_args[0] == true || java_overload_args[0] == false || java_overload_args[0].is_a?(::Array)) && !(java_overload_args[1].is_a?(::Numeric) || java_overload_args[1] == true || java_overload_args[1] == false || java_overload_args[1].is_a?(::Array)) && !(java_overload_args[2].is_a?(::Numeric) || java_overload_args[2] == true || java_overload_args[2] == false || java_overload_args[2].is_a?(::Array))
                java_p[0]
            end
        end
        return translate_j3_1(*java_overload_args) if java_m == 1
        return translate_j3_2(*java_overload_args) if java_m == 2
        return translate_j3_2(*java_overload_args)
    end

    def translate_j2(*java_overload_args)
        java_m = 0
        java_n = 0
        (java_n += 1; java_m = 1) if true && !(java_overload_args[0].is_a?(::Numeric) || java_overload_args[0] == true || java_overload_args[0] == false || java_overload_args[0].is_a?(::Array)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::W3c::Dom::Document))
        (java_n += 1; java_m = 2) if true && !(java_overload_args[0].is_a?(::Numeric) || java_overload_args[0] == true || java_overload_args[0] == false || java_overload_args[0].is_a?(::Array)) && !(java_overload_args[1].is_a?(::Numeric) || java_overload_args[1] == true || java_overload_args[1] == false || java_overload_args[1].is_a?(::Array))
        if java_n > 1
            java_m = JavaOverloadPick.cached((::Module === self ? self : self.class), :translate_j2, java_overload_args) do
                java_p = nil
                java_p = JavaOverloadPick.better(java_p, 1, [nil, ::Org::W3c::Dom::Document]) if true && !(java_overload_args[0].is_a?(::Numeric) || java_overload_args[0] == true || java_overload_args[0] == false || java_overload_args[0].is_a?(::Array)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::W3c::Dom::Document))
                java_p = JavaOverloadPick.better(java_p, 2, [nil, nil]) if true && !(java_overload_args[0].is_a?(::Numeric) || java_overload_args[0] == true || java_overload_args[0] == false || java_overload_args[0].is_a?(::Array)) && !(java_overload_args[1].is_a?(::Numeric) || java_overload_args[1] == true || java_overload_args[1] == false || java_overload_args[1].is_a?(::Array))
                java_p[0]
            end
        end
        return translate_j2_1(*java_overload_args) if java_m == 1
        return translate_j2_2(*java_overload_args) if java_m == 2
        return translate_j2_2(*java_overload_args)
    end
    

    # throws Exception
    def export(outputFile, xsltFilePath, xmlDocument)
        begin
            outputFile.createNewFile()
            self.translate(StreamSource.new(xsltFilePath), StreamSource.new(StringBufferInputStream.new(::Org::Allbinary::DataPackage::Tree::Dom::Document::XmlDocumentHelper.toString(xmlDocument))), StreamResult.new(outputFile))
        rescue StandardError => e
            raise e
        end
    end

    def self.instance()
        XslHelper.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_data_tree_dom_XslHelper_instance) ? @@jfields_org_allbinary_data_tree_dom_XslHelper_instance : nil
    end

    def self.instance=(value)
        XslHelper.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_data_tree_dom_XslHelper_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_data_tree_dom_XslHelper_instance = XslHelper.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            XslHelper.java_static_fields
            return XslHelper.const_get(name, false) if XslHelper.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::JavaRuntime; module Io; autoload :ByteArrayOutputStream, "java/io/ByteArrayOutputStream" unless const_defined?(:ByteArrayOutputStream, false); end; end
module ::JavaRuntime; module Io; autoload :File, "java/io/File" unless const_defined?(:File, false); end; end
module ::JavaRuntime; module Io; autoload :OutputStream, "java/io/OutputStream" unless const_defined?(:OutputStream, false); end; end
module ::Org; module Allbinary; module DataPackage; module Tree; module Dom; module Document; autoload :XmlDocumentHelper, "org/allbinary/data/tree/dom/document/XmlDocumentHelper" unless const_defined?(:XmlDocumentHelper, false); end; end; end; end; end; end
module ::Org; module W3c; module Dom; autoload :Document, "org/w3c/dom/Document" unless const_defined?(:Document, false); end; end; end
require "java/lang/Thread"
require "java/lang/System"

begin
    XslHelper.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

begin
    XslHelper::Processor.java_static_fields
rescue StandardError
end

end; end; end; end; end

