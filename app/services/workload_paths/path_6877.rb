# frozen_string_literal: true

module WorkloadPaths
  class Path6877
    INDEX = 6877
    MODEL_OFFSETS = [73, 76, 60, 38, 39, 181, 93].freeze
    SALT = 78336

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
