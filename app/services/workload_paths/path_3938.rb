# frozen_string_literal: true

module WorkloadPaths
  class Path3938
    INDEX = 3938
    MODEL_OFFSETS = [21, 102, 137, 171, 159, 66, 103, 99, 122, 31].freeze
    SALT = 48626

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
