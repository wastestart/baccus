class ApplicationRecord < ActiveRecord::Base
  primary_abstract_class

  def self.exportable_attributes
    belongs_to_columns = reflect_on_all_associations(:belongs_to).map(&:foreign_key)
    column_names.reject { |column_name| belongs_to_columns.include?(column_name) }.reject { |column_name| column_name == "created_at" || column_name == "updated_at" }
  end

  def self.exportable_key_attributes
    []
  end

  def self.exportable_associations
    reflect_on_all_associations(:belongs_to).map(&:name)
  end

  def self.exportable_includes
    exportable_associations.map(&:to_s)
  end

  def self.exportable_includes_key_attributes
    exportable_includes.map { |include| include.classify.constantize.exportable_key_attributes }.flatten
  end

  def self.exportable
    exportable_attributes + exportable_includes + exportable_includes_key_attributes
  end

  def self.exportable_headers
    exportable.map { |attribute| attribute.to_s.humanize } + ["created_at", "updated_at"].map { |attribute| attribute.to_s.humanize }
  end

  def self.exportable_attribute_for(association)
    association_class = reflect_on_association(association).klass
    ["name", "description"].intersection(association_class.exportable_attributes).first
  end

  def self.exportable_attributes_for(association)
    association_class = reflect_on_association(association).klass
    association_class.exportable_attributes
  end

  def self.exportable_key_attributes_for(association)
    association_class = reflect_on_association(association).klass
    association_class.exportable_key_attributes
  end
end
