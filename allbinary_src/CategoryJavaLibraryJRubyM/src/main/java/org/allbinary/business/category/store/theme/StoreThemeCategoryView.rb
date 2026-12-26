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
# package org.allbinary.business.category.store.theme

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
# require "java/util/Arrays"
require "org/allbinary/business/category/CategoryView"
require "org/allbinary/data/tree/dom/DomNodeInterface"

module ::Org; module Allbinary; module Business; module Category; module Store; module Theme

class StoreThemeCategoryView < ::Org::Allbinary::Business::Category::CategoryView
    include ::Org::Allbinary::DataPackage::Tree::Dom::DomNodeInterface
    

    def initialize(categoryInterface)
        super(categoryInterface)
    end
    

    # throws Exception
    def toXmlNode(document)
        node = StoreThemeCategoryView.superclass.java_super_method(:toXmlNode, 1).bind(self).call(document)
        storeThemeCategoryInterface = self.getCategoryInterface()
        themeValidationArray = storeThemeCategoryInterface.getThemes().toArray()
        Arrays.sort(themeValidationArray, ThemeComparator.new())
        size = themeValidationArray.length
        index = 0
        while index < size
            themeValidation = themeValidationArray[index]
            node.appendChild(themeValidation.toXmlNode(document))
            index += 1
        end
        return node
    end
    java_overload :toXmlNode, 1, -> { [::Org::W3c::Dom::Document] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::W3c::Dom::Document)) end
end

module ::Org; module Allbinary; module Logic; module Visual; module Theme; autoload :ThemeValidation, "org/allbinary/logic/visual/theme/ThemeValidation" unless const_defined?(:ThemeValidation, false); end; end; end; end; end
module ::Org; module W3c; module Dom; autoload :Document, "org/w3c/dom/Document" unless const_defined?(:Document, false); end; end; end
module ::Org; module W3c; module Dom; autoload :Node, "org/w3c/dom/Node" unless const_defined?(:Node, false); end; end; end
autoload :StoreThemeCategoryInterface, "org/allbinary/business/category/store/theme/StoreThemeCategoryInterface" unless const_defined?(:StoreThemeCategoryInterface, false)
autoload :ThemeComparator, "org/allbinary/business/category/store/theme/ThemeComparator" unless const_defined?(:ThemeComparator, false)

end; end; end; end; end; end

