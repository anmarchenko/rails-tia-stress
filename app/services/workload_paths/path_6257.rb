# frozen_string_literal: true

module WorkloadPaths
  class Path6257
    INDEX = 6257
    MODEL_OFFSETS = [5, 10, 44, 59, 53, 161, 85, 22, 181, 128, 56].freeze
    SALT = 93423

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
