# frozen_string_literal: true

module WorkloadPaths
  class Path3849
    INDEX = 3849
    MODEL_OFFSETS = [116, 35, 168, 88, 15, 111, 104, 40, 138, 48, 159, 60].freeze
    SALT = 82336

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
