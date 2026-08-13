# frozen_string_literal: true

module WorkloadPaths
  class Path4785
    INDEX = 4785
    MODEL_OFFSETS = [184, 22, 88, 186, 10, 144, 73, 97, 123, 59].freeze
    SALT = 70739

    def self.call(records_by_model, seed)
      score = MODEL_OFFSETS.sum do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.sequence + record.name.length + record.category.length
      end
      score + (seed * INDEX + SALT) % 997
    end

  end
end
