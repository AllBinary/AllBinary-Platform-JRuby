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
# package org.allbinary.dom

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaClass"
require "java/lang/JavaArithmetic"
# require "javax/xml/parsers/DocumentBuilder"
# require "javax/xml/parsers/DocumentBuilderFactory"
# require "javax/xml/transform/Transformer"
# require "javax/xml/transform/TransformerFactory"
# require "javax/xml/transform/dom/DOMSource"
# require "javax/xml/transform/stream/StreamResult"

module ::Org; module Allbinary; module Dom

class DomHelper
    attr_accessor :logUtil

    def jfields_org_allbinary_dom_DomHelper
        @logUtil = ::Org::Allbinary::Logic::Communication::Log::LogUtil.getInstance()
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_dom_DomHelper_instance
    end
    

    def initialize()
        jfields_org_allbinary_dom_DomHelper
    end
    

    def createDocument_j0()
        begin
            factory = DocumentBuilderFactory.newInstance()
            builder = factory.newDocumentBuilder()
            document = builder.newDocument()
            return document
        rescue StandardError => e
            return nil
        end
    end
    

    # throws Exception
    def createDocument_j1(xmlFile)
        begin
            factory = DocumentBuilderFactory.newInstance()
            builder = factory.newDocumentBuilder()
            document = builder.parse(xmlFile)
            return document
        rescue StandardError => e
            raise e
        end
    end
    java_overload_classes(:createDocument_j1) { [::JavaRuntime::Io::File] }

    def createDocument(*java_overload_args)
        return createDocument_j0(*java_overload_args) if java_overload_args.length == 0
        return createDocument_j1(*java_overload_args) if java_overload_args.length == 1
        raise ArgumentError, "No method createDocument takes #{java_overload_args.length} arguments"
    end
    

    # throws Exception
    def toString(document)
        begin
            domSource = DOMSource.new(document)
            byteArrayOutputStream = ::JavaRuntime::Io::ByteArrayOutputStream.new()
            streamResult = StreamResult.new(byteArrayOutputStream)
            copyTransformerFactory = TransformerFactory.newInstance()
            copyTransformer = copyTransformerFactory.newTransformer()
            copyTransformer.transform(domSource, streamResult)
            return byteArrayOutputStream.to_s
        rescue StandardError => e
            raise e
        end
    end
    

    # throws Exception
    def save(file, document)
        begin
            copyTransformerFactory = TransformerFactory.newInstance()
            copyTransformer = copyTransformerFactory.newTransformer()
            domSource = DOMSource.new(document)
            file.createNewFile()
            streamResult = StreamResult.new(file)
            copyTransformer.transform(domSource, streamResult)
        rescue StandardError => e
            raise e
        end
    end
    

    # throws Exception
    def getChildNodeList(nodeName, nodeList)
        numberOfNodes = nodeList.getLength()
        index = 0
        while index < numberOfNodes
            node = nodeList.item(index)
            if node.getNodeName().compareTo(nodeName) == 0
                return node.getChildNodes()
            end
            index += 1
        end
        raise StandardError.new((nodeName).java_text + " Node Not Found")
    end
    

    # throws Exception
    def getChildrenWithoutTextNodes(nodeName, nodeList)
        list = ::Org::Allbinary::Util::BasicArrayListD.new()
        childNodeList = self.getChildNodeList(nodeName, nodeList)
        numberOfChildren = childNodeList.getLength()
        index = 0
        while index < numberOfChildren
            node = childNodeList.item(index)
            if node.getNodeType() != ::Org::W3c::Dom::Node::TEXT_NODE
                list.add(node)
            end
            index += 1
        end
        return list
    end
    

    # throws Exception
    def getWithoutTextNodes(nodeList)
        list = ::Org::Allbinary::Util::BasicArrayListD.new()
        numberOfChildren = nodeList.getLength()
        index = 0
        while index < numberOfChildren
            node = nodeList.item(index)
            if node.getNodeType() != ::Org::W3c::Dom::Node::TEXT_NODE
                list.add(node)
            end
            index += 1
        end
        return list
    end
    

    # throws Exception
    def searchNodeList_j2_1(nodeName, nodeList)
        numberOfNodes = nodeList.getLength()
        index = 0
        while index < numberOfNodes
            node = nodeList.item(index)
            @logUtil.putF("NodeName: " + (node.getNodeName()).java_text, self, "searchNodeList")
            if node.getNodeName().compareTo(nodeName) == 0
                return node
            end
            index += 1
        end
        raise StandardError.new((nodeName).java_text + " Node Not Found in search")
    end
    java_overload_classes(:searchNodeList_j2_1) { [nil, ::Org::W3c::Dom::NodeList] }
    

    # throws Exception
    def searchNodeList_j2_2(nodeName, nodeList)
        numberOfNodes = nodeList.size()
        index = 0
        while index < numberOfNodes
            node = nodeList.get(index)
            @logUtil.putF("NodeName: " + (node.getNodeName()).java_text, self, "searchNodeList")
            if node.getNodeName().compareTo(nodeName) == 0
                return node
            end
            index += 1
        end
        raise StandardError.new((nodeName).java_text + " Node Not Found in search")
    end
    java_overload_classes(:searchNodeList_j2_2) { [nil, ::Org::Allbinary::Util::BasicArrayList] }

    def searchNodeList(*java_overload_args)
        return searchNodeList_j2(*java_overload_args) if java_overload_args.length == 2
        raise ArgumentError, "No method searchNodeList takes #{java_overload_args.length} arguments"
    end

    def searchNodeList_j2(*java_overload_args)
        java_m = 0
        java_n = 0
        (java_n += 1; java_m = 1) if true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::W3c::Dom::NodeList))
        (java_n += 1; java_m = 2) if true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Util::BasicArrayList))
        if java_n > 1
            java_m = JavaOverloadPick.cached((::Module === self ? self : self.class), :searchNodeList_j2, java_overload_args) do
                java_p = nil
                java_p = JavaOverloadPick.better(java_p, 1, [nil, ::Org::W3c::Dom::NodeList]) if true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::W3c::Dom::NodeList))
                java_p = JavaOverloadPick.better(java_p, 2, [nil, ::Org::Allbinary::Util::BasicArrayList]) if true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Util::BasicArrayList))
                java_p[0]
            end
        end
        return searchNodeList_j2_1(*java_overload_args) if java_m == 1
        return searchNodeList_j2_2(*java_overload_args) if java_m == 2
        return searchNodeList_j2_2(*java_overload_args)
    end

    def self.instance()
        DomHelper.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_dom_DomHelper_instance) ? @@jfields_org_allbinary_dom_DomHelper_instance : nil
    end

    def self.instance=(value)
        DomHelper.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_dom_DomHelper_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_dom_DomHelper_instance = DomHelper.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            DomHelper.java_static_fields
            return DomHelper.const_get(name, false) if DomHelper.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::JavaRuntime; module Io; autoload :ByteArrayOutputStream, "java/io/ByteArrayOutputStream" unless const_defined?(:ByteArrayOutputStream, false); end; end
module ::JavaRuntime; module Io; autoload :File, "java/io/File" unless const_defined?(:File, false); end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
module ::Org; module W3c; module Dom; autoload :Document, "org/w3c/dom/Document" unless const_defined?(:Document, false); end; end; end
module ::Org; module W3c; module Dom; autoload :Node, "org/w3c/dom/Node" unless const_defined?(:Node, false); end; end; end
module ::Org; module W3c; module Dom; autoload :NodeList, "org/w3c/dom/NodeList" unless const_defined?(:NodeList, false); end; end; end

begin
    DomHelper.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end

