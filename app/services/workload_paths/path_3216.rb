# frozen_string_literal: true

module WorkloadPaths
  class Path3216
    INDEX = 3216
    MODEL_OFFSETS = [146, 113, 101, 173, 59, 61, 136, 15, 45, 191, 170].freeze
    SALT = 16521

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
