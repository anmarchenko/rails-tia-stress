# frozen_string_literal: true

module WorkloadPaths
  class Path6421
    INDEX = 6421
    MODEL_OFFSETS = [143, 86, 102, 177, 60, 114, 39, 20, 174, 90, 163].freeze
    SALT = 87298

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
