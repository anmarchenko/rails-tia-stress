# frozen_string_literal: true

module WorkloadPaths
  class Path3669
    INDEX = 3669
    MODEL_OFFSETS = [115, 104, 149, 137, 177, 42, 73, 155, 69, 68].freeze
    SALT = 34378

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
