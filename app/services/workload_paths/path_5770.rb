# frozen_string_literal: true

module WorkloadPaths
  class Path5770
    INDEX = 5770
    MODEL_OFFSETS = [27, 85, 73, 143, 98, 134, 23, 93, 169, 155].freeze
    SALT = 54313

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
