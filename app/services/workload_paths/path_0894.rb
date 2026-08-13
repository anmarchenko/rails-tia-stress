# frozen_string_literal: true

module WorkloadPaths
  class Path0894
    INDEX = 894
    MODEL_OFFSETS = [28, 14, 9, 93, 196, 40, 123, 86, 82].freeze
    SALT = 22977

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
