# frozen_string_literal: true

module WorkloadPaths
  class Path0028
    INDEX = 28
    MODEL_OFFSETS = [51, 144, 33, 27, 93, 158, 138, 58].freeze
    SALT = 11525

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
