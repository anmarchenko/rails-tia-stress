# frozen_string_literal: true

module WorkloadPaths
  class Path0304
    INDEX = 304
    MODEL_OFFSETS = [93, 136, 103].freeze
    SALT = 12391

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
