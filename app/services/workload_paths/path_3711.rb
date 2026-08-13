# frozen_string_literal: true

module WorkloadPaths
  class Path3711
    INDEX = 3711
    MODEL_OFFSETS = [110, 195, 162, 31, 180, 171, 104, 86, 7, 190, 88, 98].freeze
    SALT = 45681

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
