# frozen_string_literal: true

module WorkloadPaths
  class Path0362
    INDEX = 362
    MODEL_OFFSETS = [69, 161, 91, 2, 82].freeze
    SALT = 45509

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
