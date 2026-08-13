# frozen_string_literal: true

module WorkloadPaths
  class Path4775
    INDEX = 4775
    MODEL_OFFSETS = [106, 38, 127, 174, 27, 185, 113, 82].freeze
    SALT = 67633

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
