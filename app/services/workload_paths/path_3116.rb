# frozen_string_literal: true

module WorkloadPaths
  class Path3116
    INDEX = 3116
    MODEL_OFFSETS = [8, 194, 18, 6, 115, 102, 54, 11, 53, 71, 55].freeze
    SALT = 64403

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
