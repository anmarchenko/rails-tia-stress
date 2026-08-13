# frozen_string_literal: true

module WorkloadPaths
  class Path5318
    INDEX = 5318
    MODEL_OFFSETS = [18, 117, 43].freeze
    SALT = 18237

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
