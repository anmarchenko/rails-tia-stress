# frozen_string_literal: true

module WorkloadPaths
  class Path5781
    INDEX = 5781
    MODEL_OFFSETS = [146, 28, 89, 180, 145, 133, 104, 151, 20, 85, 114].freeze
    SALT = 80923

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
