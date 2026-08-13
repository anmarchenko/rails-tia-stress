# frozen_string_literal: true

module WorkloadPaths
  class Path5659
    INDEX = 5659
    MODEL_OFFSETS = [72, 104, 31, 96, 7, 58, 3, 116, 182].freeze
    SALT = 60712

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
