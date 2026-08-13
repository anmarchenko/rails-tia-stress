# frozen_string_literal: true

module WorkloadPaths
  class Path3291
    INDEX = 3291
    MODEL_OFFSETS = [18, 44, 114, 46, 99, 177, 62, 96, 90, 185, 167, 181].freeze
    SALT = 89560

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
