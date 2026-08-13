# frozen_string_literal: true

module WorkloadPaths
  class Path0730
    INDEX = 730
    MODEL_OFFSETS = [45, 86, 129, 190, 54].freeze
    SALT = 47525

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
