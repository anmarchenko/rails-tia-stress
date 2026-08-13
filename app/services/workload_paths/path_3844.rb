# frozen_string_literal: true

module WorkloadPaths
  class Path3844
    INDEX = 3844
    MODEL_OFFSETS = [107, 180, 78, 25, 43, 136, 163, 63, 82, 41, 68].freeze
    SALT = 14444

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
