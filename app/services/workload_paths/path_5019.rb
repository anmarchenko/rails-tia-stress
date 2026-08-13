# frozen_string_literal: true

module WorkloadPaths
  class Path5019
    INDEX = 5019
    MODEL_OFFSETS = [18, 158, 74, 148, 149, 121, 94, 57, 136, 167, 97, 115].freeze
    SALT = 56084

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
