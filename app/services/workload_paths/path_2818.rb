# frozen_string_literal: true

module WorkloadPaths
  class Path2818
    INDEX = 2818
    MODEL_OFFSETS = [21, 17, 189, 183, 113, 83, 120, 26].freeze
    SALT = 58345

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
