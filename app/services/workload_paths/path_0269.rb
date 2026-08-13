# frozen_string_literal: true

module WorkloadPaths
  class Path0269
    INDEX = 269
    MODEL_OFFSETS = [64, 119, 127, 22, 190, 68, 197, 8, 126, 123, 82].freeze
    SALT = 22091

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
