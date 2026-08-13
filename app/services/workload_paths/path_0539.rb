# frozen_string_literal: true

module WorkloadPaths
  class Path0539
    INDEX = 539
    MODEL_OFFSETS = [138, 65, 164, 135].freeze
    SALT = 57226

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
