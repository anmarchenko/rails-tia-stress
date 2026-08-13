# frozen_string_literal: true

module WorkloadPaths
  class Path1866
    INDEX = 1866
    MODEL_OFFSETS = [23, 65, 97, 49, 93, 198, 178, 181, 175, 9, 82].freeze
    SALT = 20946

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
