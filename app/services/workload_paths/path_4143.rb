# frozen_string_literal: true

module WorkloadPaths
  class Path4143
    INDEX = 4143
    MODEL_OFFSETS = [197, 145, 58, 135, 142, 167, 131, 138, 31, 187, 133].freeze
    SALT = 24126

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
