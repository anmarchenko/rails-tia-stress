# frozen_string_literal: true

module WorkloadPaths
  class Path4380
    INDEX = 4380
    MODEL_OFFSETS = [197, 179, 181, 72, 134, 6, 85, 37, 124].freeze
    SALT = 52574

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
