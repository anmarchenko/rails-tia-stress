# frozen_string_literal: true

module WorkloadPaths
  class Path0246
    INDEX = 246
    MODEL_OFFSETS = [28, 44, 15, 26, 167, 34, 144, 92, 10, 30, 100, 45].freeze
    SALT = 29234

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
