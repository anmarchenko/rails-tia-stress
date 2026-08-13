# frozen_string_literal: true

module WorkloadPaths
  class Path3809
    INDEX = 3809
    MODEL_OFFSETS = [26, 8, 194, 195].freeze
    SALT = 76116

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
