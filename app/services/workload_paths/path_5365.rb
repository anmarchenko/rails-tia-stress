# frozen_string_literal: true

module WorkloadPaths
  class Path5365
    INDEX = 5365
    MODEL_OFFSETS = [38, 194, 67, 144, 108, 134, 174, 29, 169, 3, 164].freeze
    SALT = 88620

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
