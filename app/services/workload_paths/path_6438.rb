# frozen_string_literal: true

module WorkloadPaths
  class Path6438
    INDEX = 6438
    MODEL_OFFSETS = [172, 144, 123, 149, 146, 69, 79, 101, 37].freeze
    SALT = 98613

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
