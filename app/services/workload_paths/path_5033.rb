# frozen_string_literal: true

module WorkloadPaths
  class Path5033
    INDEX = 5033
    MODEL_OFFSETS = [49, 141, 178, 117, 32, 198, 43, 146].freeze
    SALT = 99917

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
